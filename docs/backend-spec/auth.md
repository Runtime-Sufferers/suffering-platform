# Authentication & Authorization

---

## Схема

JWT с двумя токенами:

```
┌──────────┐  POST /auth/login  ┌─────────────┐
│  Client  │ ─────────────────▶ │   Server    │
│          │ ◀─────────────────  │             │
│          │  accessToken (15m)  │  bcrypt     │
│          │  refreshToken (7d)  │  verify     │
└────┬─────┘                     └─────────────┘
     │
     │  Каждый защищённый запрос:
     │  Authorization: Bearer <accessToken>
     │
     │  accessToken истёк:
     ▼
┌──────────┐  POST /auth/refresh  ┌─────────────┐
│  Client  │ ──────────────────▶  │   Server    │
│          │ ◀──────────────────   │             │
│          │  новый accessToken    │             │
└──────────┘                      └─────────────┘
```

---

## Токены

### Access Token
- **Тип:** JWT (HS256 или RS256)
- **TTL:** 15 минут
- **Payload:**
```json
{
  "sub": "user-uuid",
  "email": "user@example.com",
  "iat": 1711368000,
  "exp": 1711368900
}
```
- **Хранение на клиенте:** `localStorage` или `sessionStorage`
- Не хранится в БД — валидируется только по подписи

### Refresh Token
- **Тип:** opaque UUID v4 или JWT
- **TTL:** 7 дней
- **Хранение:** в БД (таблица `refresh_tokens`) — нужна для инвалидации при logout
- **Хранение на клиенте:** `httpOnly` cookie (предпочтительно) или secure storage

---

## Таблица refresh_tokens

Нужна для инвалидации при logout и rotation.

```sql
CREATE TABLE refresh_tokens (
  id         uuid PRIMARY KEY,
  user_id    uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash varchar NOT NULL,   -- хранить hash, не plaintext
  expires_at timestamp NOT NULL,
  created_at timestamp NOT NULL DEFAULT now(),
  revoked_at timestamp           -- null = активен
);

CREATE INDEX idx_rt_user ON refresh_tokens(user_id);
CREATE INDEX idx_rt_token ON refresh_tokens(token_hash);
```

---

## Middleware (псевдокод)

```
function authMiddleware(request):
  header = request.headers["Authorization"]
  if not header or not header.startswith("Bearer "):
    return 401 UNAUTHORIZED

  token = header.removePrefix("Bearer ")

  try:
    payload = jwt.verify(token, SECRET_KEY)
    request.userId = payload.sub
    next()
  catch TokenExpiredError:
    return 401 UNAUTHORIZED { code: "TOKEN_EXPIRED" }
  catch JWTError:
    return 401 UNAUTHORIZED { code: "INVALID_TOKEN" }
```

Фронтенд перехватывает `TOKEN_EXPIRED` и автоматически делает `POST /auth/refresh`.

---

## Роли

MVP: одна роль — `user`. Администратор управляет seed-данными напрямую через БД или отдельный приватный эндпоинт (не описан в этой документации).

В будущем: добавить `role` в JWT payload и таблицу `users`:
```
role: 'user' | 'admin'
```

---

## Защита

### Пароли
- Хешировать bcrypt (cost factor 12) или Argon2id
- Никогда не хранить и не логировать plaintext

### Rate Limiting
- `/auth/register`: 5 req / 10 min per IP
- `/auth/login`: 10 req / min per IP
- `/auth/refresh`: 20 req / min per IP
- Остальные: 100 req / min per user

### CORS
Разрешить только домен фронтенда:
```
Access-Control-Allow-Origin: https://uphuman.io
Access-Control-Allow-Credentials: true
```

### Token Rotation (опционально для MVP)
При каждом `POST /auth/refresh`:
1. Старый refresh token → `revoked_at = now()`
2. Выдать новый refresh token
3. Если пришёл уже revoked токен → инвалидировать ВСЕ сессии пользователя (возможная кража)

---

## Изоляция данных

Каждый контроллер после auth middleware проверяет что ресурс принадлежит `request.userId`:

```
# Неверно — можно получить чужой character
GET /characters/:characterId

# Верно — character всегда текущего пользователя
GET /character
→ SELECT * FROM characters WHERE user_id = request.userId
```

Все запросы к `user_skills`, `quests`, `habits`, `user_achievements` фильтруются по `user_id = request.userId`.
