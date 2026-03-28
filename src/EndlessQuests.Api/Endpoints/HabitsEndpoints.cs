using System.Security.Claims;
using Dapper;
using EndlessQuests.Api.Domain;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Npgsql;

namespace EndlessQuests.Api.Endpoints;

public static class HabitsEndpoints
{
    public static void MapHabitsEndpoints(this RouteGroupBuilder authorized)
    {
        authorized.MapGet("/habits", ListHabitsAsync);
        authorized.MapPost("/habits", CreateHabitAsync);
        authorized.MapPost("/habits/{habitId:guid}/complete", CompleteHabitAsync);
    }

    private static async Task<IResult> ListHabitsAsync(ClaimsPrincipal principal, [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        var monday = DateOnly.FromDateTime(DateTime.UtcNow.Date).AddDays(-(int)(DateTime.UtcNow.DayOfWeek == DayOfWeek.Sunday ? 6 : DateTime.UtcNow.DayOfWeek - DayOfWeek.Monday));
        await using var connection = await factory.OpenConnectionAsync();
        var habits = (await connection.QueryAsync<HabitRow>("select id, name, icon, category, streak from habits where user_id = @UserId order by created_at desc;", new { UserId = userId })).ToList();
        var completions = (await connection.QueryAsync<HabitCompletionRow>(@"
select h.id as habitId, hc.completed_date as completedDate
from habits h
left join habit_completions hc on hc.habit_id = h.id and hc.completed_date between @Start and @End
where h.user_id = @UserId;
", new { UserId = userId, Start = monday, End = monday.AddDays(6) })).ToList();

        var response = habits.Select(h => new
        {
            h.Id,
            h.Name,
            h.Icon,
            h.Category,
            h.Streak,
            week = Enumerable.Range(0, 7)
                .Select(offset => completions.Any(c => c.HabitId == h.Id && c.CompletedDate == monday.AddDays(offset)))
                .ToArray()
        });

        return Results.Ok(new { habits = response });
    }

    private static async Task<IResult> CreateHabitAsync(
        ClaimsPrincipal principal,
        [FromBody] CreateHabitRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        var id = Guid.NewGuid();
        await using var connection = await factory.OpenConnectionAsync();
        await connection.ExecuteAsync(@"
insert into habits(id, user_id, name, icon, category, streak)
values (@Id, @UserId, @Name, @Icon, @Category, 0);
", new { Id = id, UserId = userId, request.Name, request.Icon, request.Category });
        return Results.Created($"/habits/{id}", new { id, request.Name, request.Icon, request.Category, streak = 0 });
    }

    private static async Task<IResult> CompleteHabitAsync(
        ClaimsPrincipal principal,
        Guid habitId,
        [FromServices] ISqlConnectionFactory factory)
    {
        var userId = principal.GetUserId();
        var today = DateOnly.FromDateTime(DateTime.UtcNow.Date);
        await using var connection = await factory.OpenConnectionAsync();
        var owned = await connection.ExecuteScalarAsync<bool>("select exists(select 1 from habits where id = @HabitId and user_id = @UserId);", new { HabitId = habitId, UserId = userId });
        if (!owned)
            return Results.NotFound();

        try
        {
            await connection.ExecuteAsync("insert into habit_completions(id, habit_id, completed_date) values (@Id, @HabitId, @CompletedDate);", new { Id = Guid.NewGuid(), HabitId = habitId, CompletedDate = today });
        }
        catch (PostgresException ex) when (ex.SqlState == PostgresErrorCodes.UniqueViolation)
        {
            return Results.Conflict(new ApiError("habit_already_completed_today", "Привычка уже отмечена за сегодня."));
        }

        var streak = await GameProgress.RecalculateStreakAsync(connection, habitId, today);
        return Results.Ok(new { habitId, completedDate = today, streak });
    }
}
