using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Infrastructure;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class AchievementsEndpoints
{
    public static void MapAchievementsEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/achievements", ListAchievementsAsync);
    }

    private static async Task<IResult> ListAchievementsAsync(
        ClaimsPrincipal principal,
        int? limit,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        var achievements = await connection.QueryAsync(@"
select a.id, a.title, a.description, a.icon, a.rarity, a.xp_reward as xpReward, ua.unlocked_at as unlockedAt
from user_achievements ua
join achievements a on a.id = ua.achievement_id
where ua.user_id = @UserId
order by ua.unlocked_at desc
limit @Limit;
", new { UserId = userId, Limit = limit ?? 20 });

        return Results.Ok(new { achievements });
    }
}
