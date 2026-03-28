using System.Data;
using System.Text.Json;
using Dapper;

namespace EndlessQuests.Api.Infrastructure;

public static class DapperConfiguration
{
    public static void Configure()
    {
        SqlMapper.AddTypeHandler(new JsonDocumentTypeHandler());
        SqlMapper.AddTypeHandler(new DateOnlyTypeHandler());
        DefaultTypeMap.MatchNamesWithUnderscores = true;
    }
}

public sealed class JsonDocumentTypeHandler : SqlMapper.TypeHandler<JsonDocument>
{
    public override void SetValue(IDbDataParameter parameter, JsonDocument? value) =>
        parameter.Value = value?.RootElement.GetRawText() ?? (object)DBNull.Value;

    public override JsonDocument Parse(object? value) =>
        JsonDocument.Parse(value?.ToString() ?? throw new ArgumentNullException(nameof(value)));
}

public sealed class DateOnlyTypeHandler : SqlMapper.TypeHandler<DateOnly>
{
    public override void SetValue(IDbDataParameter parameter, DateOnly value) =>
        parameter.Value = value.ToDateTime(TimeOnly.MinValue);

    public override DateOnly Parse(object? value) => value switch
    {
        null => throw new ArgumentNullException(nameof(value)),
        DateTime dt => DateOnly.FromDateTime(dt),
        DateOnly d => d,
        _ => DateOnly.Parse(value.ToString()!)
    };
}
