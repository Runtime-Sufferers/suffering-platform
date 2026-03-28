using EndlessQuests.Api.Endpoints;
using EndlessQuests.Api.Infrastructure;

namespace EndlessQuests.Api.Extensions;

public static class WebApplicationExtensions
{
    public static async Task InitializeDatabaseAsync(this WebApplication app)
    {
        await app.Services.GetRequiredService<DbInitializer>().InitializeAsync();
    }

    public static WebApplication UseEndlessQuestsPipeline(this WebApplication app)
    {
        app.UseSwagger();
        app.UseSwaggerUI();
        app.UseAuthentication();
        app.UseAuthorization();
        return app;
    }

    public static WebApplication MapEndlessQuestsEndpoints(this WebApplication app)
    {
        app.MapHealthEndpoints();
        app.MapGroup("/auth").MapAuthEndpoints();
        var authorized = app.MapGroup("").RequireAuthorization();
        authorized.MapCharacterEndpoints();
        authorized.MapSkillNodesEndpoints();
        authorized.MapMaterialsEndpoints();
        authorized.MapQuestsEndpoints();
        authorized.MapHabitsEndpoints();
        authorized.MapAchievementsEndpoints();
        return app;
    }
}
