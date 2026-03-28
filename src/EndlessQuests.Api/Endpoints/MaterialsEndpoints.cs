using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Domain;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class MaterialsEndpoints
{
    public static void MapMaterialsEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/materials/{materialId:guid}", GetMaterialAsync);
        authorized.MapPatch("/materials/{materialId:guid}/progress", PatchMaterialProgressAsync);
        authorized.MapPost("/materials/{materialId:guid}/complete", CompleteMaterialAsync);
    }

    private static async Task<IResult> GetMaterialAsync(Guid materialId, [FromServices] ISqlConnectionFactory factory)
    {
        await using var connection = await factory.OpenConnectionAsync();
        var material = await connection.QuerySingleOrDefaultAsync(@"
select id, node_id as nodeId, type, title, content_text as contentText, content_url as contentUrl, position
from node_materials
where id = @MaterialId;
", new { MaterialId = materialId });

        return material is null ? Results.NotFound() : Results.Ok(material);
    }

    private static async Task<IResult> PatchMaterialProgressAsync(
        ClaimsPrincipal principal,
        Guid materialId,
        [FromBody] SaveMaterialProgressRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        await connection.ExecuteAsync(@"
insert into user_material_progress(user_id, material_id, audio_position, is_completed)
values (@UserId, @MaterialId, @AudioPosition, false)
on conflict (user_id, material_id)
do update set audio_position = excluded.audio_position, updated_at = now() at time zone 'utc';
", new { UserId = userId, MaterialId = materialId, request.AudioPosition });

        return Results.Ok(new { audioPosition = request.AudioPosition });
    }

    private static async Task<IResult> CompleteMaterialAsync(
        ClaimsPrincipal principal,
        Guid materialId,
        [FromBody] CompleteMaterialRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        await using var transaction = await connection.BeginTransactionAsync();

        var material = await connection.QuerySingleOrDefaultAsync<MaterialRow>(@"
select id, node_id, type, title, content_text, content_url, position
from node_materials
where id = @MaterialId;
", new { MaterialId = materialId }, transaction);

        if (material is null)
            return Results.NotFound();

        await connection.ExecuteAsync(@"
insert into user_material_progress(user_id, material_id, audio_position, is_completed, completed_at)
values (@UserId, @MaterialId, @AudioPosition, true, now() at time zone 'utc')
on conflict (user_id, material_id)
do update set is_completed = true,
              completed_at = coalesce(user_material_progress.completed_at, now() at time zone 'utc'),
              audio_position = coalesce(excluded.audio_position, user_material_progress.audio_position),
              updated_at = now() at time zone 'utc';
", new { UserId = userId, MaterialId = materialId, request.AudioPosition }, transaction);

        var skill = await connection.QuerySingleAsync<UserSkillState>(@"
select user_id, node_id, status, skill_level, max_level, unlocked_at, mastered_at
from user_skills
where user_id = @UserId and node_id = @NodeId;
", new { UserId = userId, NodeId = material.NodeId }, transaction);

        var progressCount = await connection.ExecuteScalarAsync<int>(@"
select count(*)
from user_material_progress ump
join node_materials nm on nm.id = ump.material_id
where ump.user_id = @UserId and nm.node_id = @NodeId and ump.is_completed = true;
", new { UserId = userId, NodeId = material.NodeId }, transaction);

        var totalMaterials = await connection.ExecuteScalarAsync<int>("select count(*) from node_materials where node_id = @NodeId;", new { NodeId = material.NodeId }, transaction);
        totalMaterials = Math.Max(totalMaterials, 1);

        var newStatus = progressCount >= totalMaterials ? "mastered" : (skill.Status == "locked" ? "active" : skill.Status);

        await connection.ExecuteAsync(@"
update user_skills
set skill_level = @SkillLevel,
    max_level = @MaxLevel,
    status = @Status,
    unlocked_at = case when @Status <> 'locked' then coalesce(unlocked_at, now() at time zone 'utc') else unlocked_at end,
    mastered_at = case when @Status = 'mastered' then coalesce(mastered_at, now() at time zone 'utc') else mastered_at end
where user_id = @UserId and node_id = @NodeId;
", new { UserId = userId, NodeId = material.NodeId, SkillLevel = progressCount, MaxLevel = totalMaterials, Status = newStatus }, transaction);

        var xpGained = 0;
        LevelUpInfo? levelUp = null;
        var unlockedNodes = new List<string>();
        var unlockedAchievements = new List<object>();

        if (newStatus == "mastered" && skill.Status != "mastered")
        {
            var rewardXp = await connection.ExecuteScalarAsync<int>("select rewards_xp from skill_nodes where id = @NodeId;", new { NodeId = material.NodeId }, transaction);
            xpGained += rewardXp;

            await connection.ExecuteAsync(@"
update characters
set total_skills = total_skills + 1
where user_id = @UserId;
", new { UserId = userId }, transaction);

            levelUp = await GameProgress.GrantXpAsync(connection, transaction, userId, rewardXp);
            unlockedNodes.AddRange(await GameProgress.UnlockChildrenAsync(connection, transaction, userId, material.NodeId));
            unlockedAchievements.AddRange(await GameProgress.CheckAchievementsAsync(connection, transaction, userId));
        }

        await transaction.CommitAsync();

        var completedAt = await connection.ExecuteScalarAsync<DateTime>(@"
select completed_at from user_material_progress where user_id = @UserId and material_id = @MaterialId;
", new { UserId = userId, MaterialId = materialId });

        return Results.Ok(new
        {
            progress = new { materialId, isCompleted = true, completedAt },
            skillUpdated = new { nodeId = material.NodeId, skillLevel = progressCount, maxLevel = totalMaterials, status = newStatus },
            xpGained,
            levelUp,
            unlockedNodes,
            unlockedAchievements
        });
    }
}
