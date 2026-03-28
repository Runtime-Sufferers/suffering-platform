using System.Data;
using System.Text.Json;
using Dapper;
using EndlessQuests.Api.Models;

namespace EndlessQuests.Api.Domain;

public static class GameProgress
{
    public static async Task<IResult> GetCharacterResult(IDbConnection connection, Guid userId)
    {
        var character = await connection.QuerySingleAsync<CharacterDto>(@"
select c.id,
       c.name,
       c.title,
       c.avatar_url as avatarUrl,
       c.xp_current as current,
       c.xp_required as required,
       c.level,
       c.stat_strength as strength,
       c.stat_intelligence as intelligence,
       c.stat_endurance as endurance,
       c.stat_charisma as charisma,
       c.stat_focus as focus,
       c.total_skills,
       c.completed_quests
from characters c
where c.user_id = @UserId;
", new { UserId = userId });

        return Results.Ok(new
        {
            character.Id,
            character.Name,
            character.Title,
            character.AvatarUrl,
            xp = new { current = character.Current, required = character.Required, level = character.Level },
            stats = new { strength = character.Strength, intelligence = character.Intelligence, endurance = character.Endurance, charisma = character.Charisma, focus = character.Focus },
            totalSkills = character.TotalSkills,
            completedQuests = character.CompletedQuests
        });
    }

    public static async Task<LevelUpInfo?> GrantXpAsync(IDbConnection connection, IDbTransaction transaction, Guid userId, int xpAmount)
    {
        if (xpAmount <= 0)
            return null;

        var character = await connection.QuerySingleAsync<CharacterXpState>(@"
select level, xp_current as xpCurrent, xp_required as xpRequired
from characters where user_id = @UserId;
", new { UserId = userId }, transaction);

        var oldLevel = character.Level;
        var current = character.XpCurrent + xpAmount;
        var required = character.XpRequired;
        var level = character.Level;

        while (current >= required)
        {
            current -= required;
            level += 1;
            required = CalculateNextLevelXp(level);
        }

        await connection.ExecuteAsync(@"
update characters
set level = @Level,
    xp_current = @XpCurrent,
    xp_required = @XpRequired
where user_id = @UserId;
", new { UserId = userId, Level = level, XpCurrent = current, XpRequired = required }, transaction);

        return level > oldLevel ? new LevelUpInfo(oldLevel, level) : null;
    }

    public static int CalculateNextLevelXp(int level) => (int)Math.Floor(100 * Math.Pow(level, 1.4));

    public static async Task<List<string>> UnlockChildrenAsync(IDbConnection connection, IDbTransaction transaction, Guid userId, string masteredNodeId)
    {
        var childIds = (await connection.QueryAsync<string>(@"
select child_id
from skill_node_parents
where parent_id = @NodeId and is_primary = true;
", new { NodeId = masteredNodeId }, transaction)).ToList();

        var unlocked = new List<string>();
        foreach (var childId in childIds)
        {
            var primaryParents = (await connection.QueryAsync<string>(@"
select parent_id from skill_node_parents where child_id = @ChildId and is_primary = true;
", new { ChildId = childId }, transaction)).ToList();

            var masteredCount = await connection.ExecuteScalarAsync<int>(@"
select count(*)
from user_skills
where user_id = @UserId and node_id = any(@NodeIds) and status = 'mastered';
", new { UserId = userId, NodeIds = primaryParents.ToArray() }, transaction);

            if (primaryParents.Count > 0 && masteredCount == primaryParents.Count)
            {
                var changed = await connection.ExecuteAsync(@"
update user_skills
set status = 'active',
    unlocked_at = coalesce(unlocked_at, now() at time zone 'utc')
where user_id = @UserId and node_id = @NodeId and status = 'locked';
", new { UserId = userId, NodeId = childId }, transaction);
                if (changed > 0) unlocked.Add(childId);
            }
        }
        return unlocked;
    }

    public static async Task<List<object>> CheckAchievementsAsync(IDbConnection connection, IDbTransaction transaction, Guid userId)
    {
        var result = new List<object>();
        var pending = (await connection.QueryAsync<AchievementDefinition>(@"
select a.id, a.title, a.description, a.icon, a.rarity, a.xp_reward as xpReward, a.condition_type as conditionType, a.condition_value as conditionValue
from achievements a
where not exists (
    select 1 from user_achievements ua where ua.user_id = @UserId and ua.achievement_id = a.id
);
", new { UserId = userId }, transaction)).ToList();

        foreach (var achievement in pending)
        {
            if (await EvaluateAchievementAsync(connection, transaction, userId, achievement))
            {
                await connection.ExecuteAsync(@"
insert into user_achievements(user_id, achievement_id, unlocked_at)
values (@UserId, @AchievementId, now() at time zone 'utc');
", new { UserId = userId, AchievementId = achievement.Id }, transaction);
                await GrantXpAsync(connection, transaction, userId, achievement.XpReward);
                result.Add(new { achievement.Id, achievement.Title, achievement.Rarity, achievement.XpReward });
            }
        }

        return result;
    }

    public static async Task<bool> EvaluateAchievementAsync(IDbConnection connection, IDbTransaction transaction, Guid userId, AchievementDefinition achievement)
    {
        var json = achievement.ConditionValue.RootElement;
        switch (achievement.ConditionType)
        {
            case "skill_mastered":
                return await connection.ExecuteScalarAsync<bool>(@"
select exists(
    select 1 from user_skills
    where user_id = @UserId and node_id = @NodeId and status = 'mastered'
);
", new { UserId = userId, NodeId = json.GetProperty("node_id").GetString()! }, transaction);

            case "skills_count":
                return await connection.ExecuteScalarAsync<int>("select count(*) from user_skills where user_id = @UserId and status = 'mastered';", new { UserId = userId }, transaction) >= json.GetProperty("count").GetInt32();

            case "level_reached":
                return await connection.ExecuteScalarAsync<int>("select level from characters where user_id = @UserId;", new { UserId = userId }, transaction) >= json.GetProperty("level").GetInt32();

            case "streak_days":
                return await connection.ExecuteScalarAsync<int>("select coalesce(max(streak), 0) from habits where user_id = @UserId;", new { UserId = userId }, transaction) >= json.GetProperty("days").GetInt32();

            case "quests_done":
                return await connection.ExecuteScalarAsync<int>("select count(*) from quests where user_id = @UserId and status = 'completed';", new { UserId = userId }, transaction) >= json.GetProperty("count").GetInt32();

            default:
                return false;
        }
    }

    public static async Task ApplyStatBonusAsync(IDbConnection connection, IDbTransaction transaction, Guid userId, string bonus)
    {
        var parts = bonus.Split('+', StringSplitOptions.TrimEntries | StringSplitOptions.RemoveEmptyEntries);
        if (parts.Length != 2 || !int.TryParse(parts[1], out var delta))
            return;

        var column = parts[0].ToLowerInvariant() switch
        {
            "strength" => "stat_strength",
            "intelligence" => "stat_intelligence",
            "endurance" => "stat_endurance",
            "charisma" => "stat_charisma",
            "focus" => "stat_focus",
            _ => string.Empty
        };

        if (string.IsNullOrWhiteSpace(column))
            return;

        await connection.ExecuteAsync($"update characters set {column} = {column} + @Delta where user_id = @UserId;", new { UserId = userId, Delta = delta }, transaction);
    }

    public static async Task<int> RecalculateStreakAsync(IDbConnection connection, Guid habitId, DateOnly today)
    {
        var dates = (await connection.QueryAsync<DateOnly>(@"
select completed_date
from habit_completions
where habit_id = @HabitId and completed_date <= @Today
order by completed_date desc;
", new { HabitId = habitId, Today = today })).ToList();

        var streak = 0;
        var cursor = today;
        foreach (var date in dates)
        {
            if (date == cursor)
            {
                streak++;
                cursor = cursor.AddDays(-1);
            }
            else if (date < cursor)
            {
                break;
            }
        }

        await connection.ExecuteAsync("update habits set streak = @Streak where id = @HabitId;", new { Streak = streak, HabitId = habitId });
        return streak;
    }
}
