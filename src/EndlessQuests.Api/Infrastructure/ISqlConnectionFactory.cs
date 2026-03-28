using Npgsql;

namespace EndlessQuests.Api.Infrastructure;

public interface ISqlConnectionFactory
{
    Task<NpgsqlConnection> OpenConnectionAsync();
}
