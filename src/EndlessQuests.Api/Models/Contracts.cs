using System.Text.Json;

namespace EndlessQuests.Api.Models;

public record RegisterRequest(string Email, string Password, string Name);
public record LoginRequest(string Email, string Password);
public record RefreshRequest(string RefreshToken);
public record PatchCharacterRequest(string? Name, string? AvatarUrl);
public record SaveMaterialProgressRequest(decimal? AudioPosition);
public record CompleteMaterialRequest(decimal? AudioPosition);
public record CreateQuestRequest(string Title, string? Description, string Difficulty, int RewardXp, int Total, DateOnly? DueDate, string? LinkedNodeId, string? RewardStatBonus);
public record UpdateQuestProgressRequest(int Progress);
public record CreateHabitRequest(string Name, string Icon, string Category);

public record AuthResponse(string AccessToken, string RefreshToken, AuthUser User);
public record AuthUser(Guid Id, string Email);
public record TokenPairResponse(string AccessToken, string RefreshToken);
public record AccessTokenResponse(string AccessToken);
public record ApiError(string Code, string Message);
public record LevelUpInfo(int OldLevel, int NewLevel);
