using EndlessQuests.Api.Extensions;
using EndlessQuests.Api.Infrastructure;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddEndlessQuests(builder.Configuration);
DapperConfiguration.Configure();

var app = builder.Build();
await app.InitializeDatabaseAsync();
app.UseEndlessQuestsPipeline();
app.MapEndlessQuestsEndpoints();
app.Run();
