using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Domain;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class CharacterEndpoints
{
    public static void MapCharacterEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/character", GetCharacterAsync);
        authorized.MapPatch("/character", PatchCharacterAsync);
    }

    private static async Task<IResult> GetCharacterAsync(ClaimsPrincipal principal, [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();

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

    private static async Task<IResult> PatchCharacterAsync(
        ClaimsPrincipal principal,
        [FromBody] PatchCharacterRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        await using var connection = await factory.OpenConnectionAsync();
        await connection.ExecuteAsync(@"
update characters
set name = coalesce(@Name, name),
    avatar_url = coalesce(@AvatarUrl, avatar_url)
where user_id = @UserId;
", new { UserId = userId, request.Name, request.AvatarUrl });

        return await GameProgress.GetCharacterResult(connection, userId);
    }
}
