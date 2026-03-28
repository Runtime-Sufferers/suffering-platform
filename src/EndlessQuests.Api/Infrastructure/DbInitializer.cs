using Dapper;

namespace EndlessQuests.Api.Infrastructure;

public sealed class DbInitializer(ISqlConnectionFactory connectionFactory)
{
    public async Task InitializeAsync()
    {
        await using var connection = await connectionFactory.OpenConnectionAsync();
        var schemaPath = Path.Combine(AppContext.BaseDirectory, "db", "schema.sql");
        var seedPath = Path.Combine(AppContext.BaseDirectory, "db", "seed.sql");
        var schemaSql = await File.ReadAllTextAsync(schemaPath);
        var seedSql = await File.ReadAllTextAsync(seedPath);
        await connection.ExecuteAsync(schemaSql);
        await connection.ExecuteAsync(seedSql);
    }
}
