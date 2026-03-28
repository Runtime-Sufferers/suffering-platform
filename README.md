# suffering-platform

Основной backend UpHuman. Отвечает за пользователей, персонажа, навыки, квесты, прогрессию и базовую игровую логику.

Стек: ASP.NET Minimal API без EF, PostgreSQL, доступ к данным — `Dapper + Npgsql`, авторизация — JWT + refresh token.

## Что внутри

- `src/EndlessQuests.Api` — минимальный API
- `db/schema.sql` — схема БД
- `db/seed.sql` — сиды skill graph + demo data
- `docker-compose.yml` — локальный запуск API + PostgreSQL

## Реализованные маршруты

- `POST /auth/register`
- `POST /auth/login`
- `POST /auth/refresh`
- `POST /auth/logout`
- `GET /character`
- `PATCH /character`
- `GET /skill-nodes`
- `GET /skill-nodes/{nodeId}`
- `GET /user-skills`
- `GET /materials/{materialId}`
- `PATCH /materials/{materialId}/progress`
- `POST /materials/{materialId}/complete`
- `GET /quests`
- `POST /quests`
- `PATCH /quests/{questId}/progress`
- `GET /habits`
- `POST /habits`
- `POST /habits/{habitId}/complete`
- `GET /achievements`
- `GET /health`

## Локальный запуск

### Docker

```bash
docker compose up --build
```

```powershell
docker compose up --build
```

API будет доступен на `http://localhost:8080`, Swagger — `http://localhost:8080/swagger`.

### Без Docker

Нужны .NET 9 SDK и PostgreSQL 16+.

1. Создай БД `endless_quests`
2. Обнови `ConnectionStrings:Postgres` в `src/EndlessQuests.Api/appsettings.json`
3. Запусти:

```bash
cd src/EndlessQuests.Api
dotnet run
```

```powershell
Set-Location src/EndlessQuests.Api
dotnet run
```

## Замечания

- Миграции выполнены простым SQL на старте приложения — без EF и без отдельного migration framework.
- Сид графа навыков собран на основе `graphData.ts`.
- Для каждой ноды создан базовый текстовый материал, чтобы фронт сразу мог получать контент.
- В проде обязательно замени `Jwt__Key`, пароли БД и режим автоматического seed.
