using Dapper;
using EndlessQuests.Api.Infrastructure;
using EndlessQuests.Api.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace EndlessQuests.Api.Endpoints;

public static class AuthEndpoints
{
    public static void MapAuthEndpoints(this RouteGroupBuilder auth)
    {
        auth.MapPost("/register", RegisterAsync);
        auth.MapPost("/login", LoginAsync);
        auth.MapPost("/refresh", RefreshAsync);
        auth.MapPost("/logout", LogoutAsync).RequireAuthorization();
    }

    private static async Task<IResult> RegisterAsync(
        [FromBody] RegisterRequest request,
        [FromServices] ISqlConnectionFactory factory,
        [FromServices] PasswordService passwordService,
        [FromServices] JwtTokenService tokenService)
    {
        var errors = ValidateRegister(request);
        if (errors.Count > 0)
            return ValidationProblem(errors);

        await using var connection = await factory.OpenConnectionAsync();
        var exists = await connection.ExecuteScalarAsync<bool>("select exists(select 1 from users where email = @Email);", new { request.Email });
        if (exists)
            return Results.Conflict(new ApiError("email_already_exists", "Пользователь с таким email уже существует."));

        await using var transaction = await connection.BeginTransactionAsync();

        var userId = Guid.NewGuid();
        var characterId = Guid.NewGuid();
        var passwordHash = passwordService.Hash(request.Password);

        await connection.ExecuteAsync(@"
insert into users(id, email, password_hash, name)
values (@Id, @Email, @PasswordHash, @Name);
", new { Id = userId, request.Email, PasswordHash = passwordHash, request.Name }, transaction);

        await connection.ExecuteAsync(@"
insert into characters(id, user_id, name, title, avatar_url, level, xp_current, xp_required,
                       stat_strength, stat_intelligence, stat_endurance, stat_charisma, stat_focus,
                       total_skills, completed_quests)
values (@Id, @UserId, @Name, 'Начинающий инженер', null, 1, 0, 100, 1, 1, 1, 1, 1, 0, 0);
", new { Id = characterId, UserId = userId, request.Name }, transaction);

        await connection.ExecuteAsync(@"
insert into user_skills(user_id, node_id, status, skill_level, max_level, unlocked_at)
select @UserId,
       sn.id,
       case when sn.id = 'core' then 'active' else 'locked' end,
       0,
       greatest((select count(*) from node_materials nm where nm.node_id = sn.id), 1),
       case when sn.id = 'core' then now() at time zone 'utc' else null end
from skill_nodes sn;
", new { UserId = userId }, transaction);

        var refreshToken = tokenService.GenerateRefreshToken();
        var refreshExpiresAt = DateTime.UtcNow.AddDays(30);
        await connection.ExecuteAsync(@"
insert into refresh_tokens(id, user_id, token, expires_at)
values (@Id, @UserId, @Token, @ExpiresAt);
", new { Id = Guid.NewGuid(), UserId = userId, Token = refreshToken, ExpiresAt = refreshExpiresAt }, transaction);

        await transaction.CommitAsync();

        var accessToken = tokenService.GenerateAccessToken(userId, request.Email);
        return Results.Created("/auth/register", new AuthResponse(accessToken, refreshToken, new AuthUser(userId, request.Email)));
    }

    private static async Task<IResult> LoginAsync(
        [FromBody] LoginRequest request,
        [FromServices] ISqlConnectionFactory factory,
        [FromServices] PasswordService passwordService,
        [FromServices] JwtTokenService tokenService)
    {
        await using var connection = await factory.OpenConnectionAsync();
        var user = await connection.QuerySingleOrDefaultAsync<UserRow>(@"
select id, email, password_hash, name
from users
where email = @Email;
", new { request.Email });

        if (user is null || !passwordService.Verify(request.Password, user.PasswordHash))
            return Results.Unauthorized();

        var refreshToken = tokenService.GenerateRefreshToken();
        await connection.ExecuteAsync(@"
insert into refresh_tokens(id, user_id, token, expires_at)
values (@Id, @UserId, @Token, @ExpiresAt);
", new { Id = Guid.NewGuid(), UserId = user.Id, Token = refreshToken, ExpiresAt = DateTime.UtcNow.AddDays(30) });

        var accessToken = tokenService.GenerateAccessToken(user.Id, user.Email);
        return Results.Ok(new TokenPairResponse(accessToken, refreshToken));
    }

    private static async Task<IResult> RefreshAsync(
        [FromBody] RefreshRequest request,
        [FromServices] ISqlConnectionFactory factory,
        [FromServices] JwtTokenService tokenService)
    {
        await using var connection = await factory.OpenConnectionAsync();
        var refresh = await connection.QuerySingleOrDefaultAsync<RefreshTokenRow>(@"
select id, user_id, token, expires_at, revoked_at
from refresh_tokens
where token = @Token;
", new { Token = request.RefreshToken });

        if (refresh is null || refresh.RevokedAt is not null || refresh.ExpiresAt <= DateTime.UtcNow)
            return Results.Unauthorized();

        var user = await connection.QuerySingleAsync<UserInfo>("select id, email from users where id = @Id;", new { Id = refresh.UserId });
        var accessToken = tokenService.GenerateAccessToken(user.Id, user.Email);
        return Results.Ok(new AccessTokenResponse(accessToken));
    }

    private static async Task<IResult> LogoutAsync(
        [FromBody] RefreshRequest request,
        [FromServices] ISqlConnectionFactory factory)
    {
        await using var connection = await factory.OpenConnectionAsync();
        await connection.ExecuteAsync(@"
update refresh_tokens
set revoked_at = now() at time zone 'utc'
where token = @Token and revoked_at is null;
", new { Token = request.RefreshToken });
        return Results.NoContent();
    }

    private static IResult ValidationProblem(Dictionary<string, string[]> errors) =>
        Results.ValidationProblem(errors, statusCode: StatusCodes.Status422UnprocessableEntity);

    private static Dictionary<string, string[]> ValidateRegister(RegisterRequest request)
    {
        var errors = new Dictionary<string, string[]>();
        if (string.IsNullOrWhiteSpace(request.Email)) errors["email"] = ["Email обязателен."];
        if (string.IsNullOrWhiteSpace(request.Password) || request.Password.Length < 8) errors["password"] = ["Пароль должен содержать минимум 8 символов."];
        if (string.IsNullOrWhiteSpace(request.Name)) errors["name"] = ["Имя обязательно."];
        return errors;
    }
}
