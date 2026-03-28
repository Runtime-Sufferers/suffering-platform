using Dapper;
using EndlessQuests.Api.Infrastructure;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class HealthEndpoints
{
    public static void MapHealthEndpoints(this WebApplication app)
    {
        app.MapGet("/health", async ([FromServices] ISqlConnectionFactory factory) =>
        {
            await using var connection = await factory.OpenConnectionAsync();
            var now = await connection.ExecuteScalarAsync<DateTime>("select now() at time zone 'utc';");
            return Results.Ok(new { status = "ok", utc = now });
        });
    }
}
