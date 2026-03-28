using System.Text.Json;

namespace EndlessQuests.Api.Models;

public record UserRow(Guid Id, string Email, string PasswordHash, string Name);
public record RefreshTokenRow(Guid Id, Guid UserId, string Token, DateTime ExpiresAt, DateTime? RevokedAt);
public record UserInfo(Guid Id, string Email);
public record CharacterDto(Guid Id, string Name, string Title, string? AvatarUrl, int Current, int Required, int Level, int Strength, int Intelligence, int Endurance, int Charisma, int Focus, int TotalSkills, int CompletedQuests);
public record MaterialSummaryRow(Guid Id, string Type, string Title, int Position);
public record MaterialRow(Guid Id, string NodeId, string Type, string Title, string? ContentText, string? ContentUrl, int Position);
public record UserSkillState(Guid UserId, string NodeId, string Status, int SkillLevel, int MaxLevel, DateTime? UnlockedAt, DateTime? MasteredAt);
public record CharacterXpState(int Level, int XpCurrent, int XpRequired);
public record AchievementDefinition(Guid Id, string Title, string Description, string Icon, string Rarity, int XpReward, string ConditionType, JsonDocument ConditionValue);
public record QuestRow(Guid Id, Guid? UserId, string Title, string? Description, string Status, string Difficulty, int RewardXp, string? RewardStatBonus, int Progress, int Total, DateOnly? DueDate, string? LinkedNodeId, bool IsSystem);
public record HabitRow(Guid Id, string Name, string Icon, string Category, int Streak);
public record HabitCompletionRow(Guid HabitId, DateOnly CompletedDate);
