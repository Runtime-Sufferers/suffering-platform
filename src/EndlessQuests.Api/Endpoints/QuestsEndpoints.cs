using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Domain;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class QuestsEndpoints
{
    public static void MapQuestsEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/quests", ListQuestsAsync);
        authorized.MapPost("/quests", CreateQuestAsync);
        authorized.MapPatch("/quests/{questId:guid}/progress", PatchQuestProgressAsync);
    }

    private static async Task<IResult> ListQuestsAsync(
        ClaimsPrincipal principal,
        string? status,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        var quests = await connection.QueryAsync(@"
select id,
       title,
       description,
       status,
       difficulty,
       reward_xp as xp,
       reward_stat_bonus as statBonus,
       progress,
       total,
       due_date as dueDate,
       linked_node_id as linkedNodeId,
       is_system as isSystem
from quests
where (user_id = @UserId or (is_system = true and user_id is null))
  and (@Status is null or status = @Status)
order by created_at desc;
", new { UserId = userId, Status = status });

        var mapped = quests.Select(q => new
        {
            q.id,
            q.title,
            q.description,
            q.status,
            q.difficulty,
            reward = new { xp = q.xp, statBonus = q.statBonus },
            q.progress,
            q.total,
            q.dueDate,
            q.linkedNodeId,
            q.isSystem
        });

        return Results.Ok(new { quests = mapped });
    }

    private static async Task<IResult> CreateQuestAsync(
        ClaimsPrincipal principal,
        [FromBody] CreateQuestRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        var questId = Guid.NewGuid();
        await using var connection = await factory.OpenConnectionAsync();
        await connection.ExecuteAsync(@"
insert into quests(id, user_id, title, description, status, difficulty, reward_xp, reward_stat_bonus, progress, total, due_date, linked_node_id, is_system)
values (@Id, @UserId, @Title, @Description, 'active', @Difficulty, @RewardXp, @RewardStatBonus, 0, @Total, @DueDate, @LinkedNodeId, false);
", new
        {
            Id = questId,
            UserId = userId,
            request.Title,
            request.Description,
            request.Difficulty,
            request.RewardXp,
            request.RewardStatBonus,
            request.Total,
            request.DueDate,
            request.LinkedNodeId
        });

        return Results.Created($"/quests/{questId}", new
        {
            id = questId,
            request.Title,
            request.Description,
            status = "active",
            request.Difficulty,
            reward = new { xp = request.RewardXp, statBonus = request.RewardStatBonus },
            progress = 0,
            request.Total,
            request.DueDate,
            request.LinkedNodeId,
            isSystem = false
        });
    }

    private static async Task<IResult> PatchQuestProgressAsync(
        ClaimsPrincipal principal,
        Guid questId,
        [FromBody] UpdateQuestProgressRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        await using var transaction = await connection.BeginTransactionAsync();

        var quest = await connection.QuerySingleOrDefaultAsync<QuestRow>(@"
select *
from quests
where id = @QuestId and (user_id = @UserId or (is_system = true and user_id is null));
", new { QuestId = questId, UserId = userId }, transaction);

        if (quest is null)
            return Results.NotFound();

        var statusValue = request.Progress >= quest.Total ? "completed" : "active";
        await connection.ExecuteAsync(@"
update quests
set progress = @Progress,
    status = @Status
where id = @QuestId;
", new { Progress = request.Progress, Status = statusValue, QuestId = questId }, transaction);

        var xpGained = 0;
        LevelUpInfo? levelUp = null;
        var unlockedAchievements = new List<object>();
        if (statusValue == "completed" && quest.Status != "completed")
        {
            xpGained = quest.RewardXp;
            levelUp = await GameProgress.GrantXpAsync(connection, transaction, userId, xpGained);
            await connection.ExecuteAsync("update characters set completed_quests = completed_quests + 1 where user_id = @UserId;", new { UserId = userId }, transaction);
            if (!string.IsNullOrWhiteSpace(quest.RewardStatBonus))
                await GameProgress.ApplyStatBonusAsync(connection, transaction, userId, quest.RewardStatBonus!);
            unlockedAchievements.AddRange(await GameProgress.CheckAchievementsAsync(connection, transaction, userId));
        }

        await transaction.CommitAsync();

        var payload = new
        {
            quest = new { id = questId, progress = request.Progress, total = quest.Total, status = statusValue },
            xpGained,
            levelUp,
            unlockedAchievements
        };
        return Results.Ok(payload);
    }
}
