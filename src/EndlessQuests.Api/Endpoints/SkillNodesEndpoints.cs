using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class SkillNodesEndpoints
{
    public static void MapSkillNodesEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/skill-nodes", ListSkillNodesAsync);
        authorized.MapGet("/skill-nodes/{nodeId}", GetSkillNodeAsync);
        authorized.MapGet("/user-skills", GetUserSkillsAsync);
    }

    private static async Task<IResult> ListSkillNodesAsync([FromServices] ISqlConnectionFactory factory)
    {
        await using var connection = await factory.OpenConnectionAsync();
        var nodes = await connection.QueryAsync(@"
select id, title, icon, description, type, level, rewards_xp as rewardsXp
from skill_nodes
order by level, sort_order, title;");

        var edges = await connection.QueryAsync(@"
select id, parent_id as sourceId, child_id as targetId, is_primary as isPrimary
from skill_node_parents
order by child_id, is_primary desc, parent_id;");

        return Results.Ok(new { nodes, edges });
    }

    private static async Task<IResult> GetSkillNodeAsync(string nodeId, [FromServices] ISqlConnectionFactory factory)
    {
        await using var connection = await factory.OpenConnectionAsync();
        var node = await connection.QuerySingleOrDefaultAsync(@"
select id, title, description, icon, type, level, rewards_xp as rewardsXp
from skill_nodes where id = @NodeId;
", new { NodeId = nodeId });
        if (node is null)
            return Results.NotFound();

        var parents = await connection.QueryAsync(@"
select p.parent_id as id, sn.title, p.is_primary as isPrimary
from skill_node_parents p
join skill_nodes sn on sn.id = p.parent_id
where p.child_id = @NodeId
order by p.is_primary desc, sn.title;
", new { NodeId = nodeId });

        var children = await connection.QueryAsync(@"
select p.child_id as id, sn.title, p.is_primary as isPrimary
from skill_node_parents p
join skill_nodes sn on sn.id = p.child_id
where p.parent_id = @NodeId
order by p.is_primary desc, sn.title;
", new { NodeId = nodeId });

        var materials = await connection.QueryAsync<MaterialSummaryRow>(@"
select id, type, title, position
from node_materials
where node_id = @NodeId
order by type, position, title;
", new { NodeId = nodeId });

        return Results.Ok(new
        {
            node.id,
            node.title,
            node.description,
            node.icon,
            node.type,
            node.level,
            node.rewardsXp,
            parents,
            children,
            materials = new
            {
                text = materials.Where(x => x.Type == "text"),
                image = materials.Where(x => x.Type == "image"),
                audio = materials.Where(x => x.Type == "audio"),
                video = materials.Where(x => x.Type == "video")
            }
        });
    }

    private static async Task<IResult> GetUserSkillsAsync(ClaimsPrincipal principal, [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        var skills = await connection.QueryAsync(@"
select node_id as nodeId,
       status,
       skill_level as skillLevel,
       max_level as maxLevel,
       unlocked_at as unlockedAt,
       mastered_at as masteredAt
from user_skills
where user_id = @UserId
order by node_id;
", new { UserId = userId });

        return Results.Ok(new { skills });
    }
}
