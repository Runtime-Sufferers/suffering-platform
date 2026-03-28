# REST API Contract

Все эндпоинты, форматы запросов и ответов. Базовый URL: `VITE_API_BASE_URL` из `.env` фронтенда.

**Соглашения:**
- Все тела запросов и ответов — `Content-Type: application/json`
- Защищённые маршруты (🔒): `Authorization: Bearer <access_token>`
- Даты: ISO 8601 (`2024-03-25T14:30:00Z`)
- Ошибки: см. раздел "Формат ошибок" в конце

---

## AUTH

### `POST /auth/register`
Регистрация. Создаёт `user` + `character` + записи `user_skills` для всех нод (bulk).

**Body:**
```json
{ "email": "user@example.com", "password": "min8chars", "name": "Павел" }
```
**Response `201`:**
```json
{
  "accessToken": "eyJ...",
  "refreshToken": "eyJ...",
  "user": { "id": "uuid", "email": "user@example.com" }
}
```

---

### `POST /auth/login`
**Body:** `{ "email": "...", "password": "..." }`
**Response `200`:** `{ "accessToken": "eyJ...", "refreshToken": "eyJ..." }`

---

### `POST /auth/refresh`
**Body:** `{ "refreshToken": "eyJ..." }`
**Response `200`:** `{ "accessToken": "eyJ..." }`

---

### `POST /auth/logout` 🔒
Инвалидирует refresh token. **Response `204`**

---

## CHARACTER

### `GET /character` 🔒
**Response `200`:**
```json
{
  "id": "uuid",
  "name": "Павел",
  "title": "Начинающий инженер",
  "avatarUrl": null,
  "xp": { "current": 350, "required": 500, "level": 4 },
  "stats": {
    "strength": 2, "intelligence": 5,
    "endurance": 1, "charisma": 1, "focus": 3
  },
  "totalSkills": 7,
  "completedQuests": 2
}
```

---

### `PATCH /character` 🔒
**Body** (все поля опциональны): `{ "name": "...", "avatarUrl": "https://..." }`
**Response `200`:** обновлённый character-объект.

---

## SKILL NODES

### `GET /skill-nodes` 🔒
Весь граф. **Кешировать** — данные статичны (TTL 1ч).

**Response `200`:**
```json
{
  "nodes": [
    {
      "id": "math", "title": "Математика", "icon": "🧮",
      "description": "...", "type": "fundamental",
      "level": 1, "rewardsXp": 100
    }
  ],
  "edges": [
    { "id": "e-core-math", "sourceId": "core", "targetId": "math", "isPrimary": true }
  ]
}
```

---

### `GET /skill-nodes/:nodeId` 🔒
Детали ноды + сгруппированные материалы.

**Response `200`:**
```json
{
  "id": "math",
  "title": "Математика",
  "parents":  [{ "id": "core",    "title": "Старт",   "isPrimary": true }],
  "children": [{ "id": "algebra", "title": "Алгебра", "isPrimary": true }],
  "materials": {
    "text":  [{ "id": "uuid", "title": "Теория чисел", "position": 0 }],
    "image": [{ "id": "uuid", "title": "Инфографика",  "position": 0 }],
    "audio": [
      { "id": "uuid", "title": "Лекция #1", "position": 0 },
      { "id": "uuid", "title": "Лекция #2", "position": 1 }
    ],
    "video": []
  }
}
```

---

## USER SKILLS

### `GET /user-skills` 🔒
Прогресс пользователя по всем нодам.

**Response `200`:**
```json
{
  "skills": [
    { "nodeId": "core",    "status": "mastered", "skillLevel": 1, "maxLevel": 1, "masteredAt": "..." },
    { "nodeId": "math",    "status": "active",   "skillLevel": 2, "maxLevel": 5, "unlockedAt": "..." },
    { "nodeId": "physics", "status": "locked",   "skillLevel": 0, "maxLevel": 5 }
  ]
}
```

---

## MATERIALS

### `GET /materials/:materialId` 🔒
Полные данные материала (включая `contentText` или `contentUrl`).

**Response `200`:**
```json
{
  "id": "uuid", "nodeId": "math", "type": "text",
  "title": "Теория чисел",
  "contentText": "# Теория чисел\n\n...",
  "contentUrl": null, "position": 0
}
```

---

### `POST /materials/:materialId/complete` 🔒
Отметить материал завершённым. Запускает цепочку: XP → level-up → unlock нод → achievements.

**Body:** `{ "audioPosition": 183.5 }` (только для аудио)

**Response `200`** (базовый случай):
```json
{
  "progress":       { "materialId": "uuid", "isCompleted": true, "completedAt": "..." },
  "skillUpdated":   { "nodeId": "math", "skillLevel": 3, "maxLevel": 5, "status": "active" },
  "xpGained":       0,
  "levelUp":        null,
  "unlockedNodes":  [],
  "unlockedAchievements": []
}
```

**Response `200`** (нода освоена — последний материал):
```json
{
  "progress":     { "materialId": "uuid", "isCompleted": true, "completedAt": "..." },
  "skillUpdated": { "nodeId": "math", "skillLevel": 5, "maxLevel": 5, "status": "mastered" },
  "xpGained":     100,
  "levelUp":      { "oldLevel": 4, "newLevel": 5 },
  "unlockedNodes": ["algebra", "geometry"],
  "unlockedAchievements": [
    { "id": "uuid", "title": "Математик", "rarity": "rare", "xpReward": 200 }
  ]
}
```

---

### `PATCH /materials/:materialId/progress` 🔒
Сохранить позицию аудио (resume).

**Body:** `{ "audioPosition": 245.3 }`
**Response `200`:** `{ "audioPosition": 245.3 }`

---

## QUESTS

### `GET /quests` 🔒
**Query:** `?status=active|completed|locked|failed`

**Response `200`:**
```json
{
  "quests": [{
    "id": "uuid", "title": "Освой математику",
    "status": "active", "difficulty": "medium",
    "reward": { "xp": 300, "statBonus": "intelligence+1" },
    "progress": 3, "total": 5,
    "dueDate": "2024-04-01", "linkedNodeId": "math", "isSystem": false
  }]
}
```

---

### `POST /quests` 🔒
**Body:** `{ "title": "...", "difficulty": "hard", "rewardXp": 200, "total": 50, "dueDate": "...", "linkedNodeId": "physics" }`
**Response `201`:** созданный quest-объект.

---

### `PATCH /quests/:questId/progress` 🔒
**Body:** `{ "progress": 4 }`

**Response `200`** (не завершён): `{ "quest": { "progress": 4, "status": "active" }, "xpGained": 0 }`

**Response `200`** (завершён — `progress >= total`):
```json
{
  "quest": { "progress": 5, "total": 5, "status": "completed" },
  "xpGained": 300,
  "levelUp": { "oldLevel": 5, "newLevel": 6 },
  "unlockedAchievements": []
}
```

---

## HABITS

### `GET /habits` 🔒
**Response `200`:**
```json
{
  "habits": [{
    "id": "uuid", "name": "Читать 30 минут", "icon": "📚",
    "category": "mind", "streak": 12,
    "week": [true, true, false, true, true, true, false]
  }]
}
```
`week` — [Пн…Вс] текущей недели.

---

### `POST /habits` 🔒
**Body:** `{ "name": "...", "icon": "📚", "category": "mind" }`
**Response `201`:** созданный habit-объект.

---

### `POST /habits/:habitId/complete` 🔒
Отметить выполненной за сегодня. Пересчитывает streak.

**Response `200`:** `{ "streak": 13, "completedDate": "2024-03-25" }`

---

### `DELETE /habits/:habitId` 🔒
**Response `204`**

---

## ACHIEVEMENTS

### `GET /achievements` 🔒
Все достижения: разблокированные (unlockedAt ≠ null) и нет.

**Response `200`:**
```json
{
  "achievements": [
    { "id": "uuid", "title": "Первый шаг", "icon": "⭐", "rarity": "common",
      "xpReward": 50, "unlockedAt": "2024-03-01T10:00:00Z" },
    { "id": "uuid", "title": "Математик", "icon": "🧮", "rarity": "rare",
      "xpReward": 200, "unlockedAt": null }
  ]
}
```

---

## HEALTH

### `GET /health` (публичный)
**Response `200`:** `{ "status": "ok", "timestamp": "...", "db": "ok" }`

---

## Формат ошибок

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Невалидные данные",
    "details": [
      { "field": "email", "message": "Некорректный email" }
    ]
  }
}
```

| HTTP | code | Когда |
|---|---|---|
| 400 | `BAD_REQUEST` | Невалидный JSON |
| 401 | `UNAUTHORIZED` | Нет или истёкший токен |
| 403 | `FORBIDDEN` | Нет прав на ресурс |
| 404 | `NOT_FOUND` | Ресурс не существует |
| 409 | `CONFLICT` | Дублирование (email занят) |
| 422 | `VALIDATION_ERROR` | Ошибки полей |
| 429 | `RATE_LIMIT` | Превышен лимит (auth-маршруты) |
| 500 | `INTERNAL_ERROR` | Внутренняя ошибка |
```

---

## Соглашения

**Успешный ответ:**
```json
{ "data": { ... } }
```

**Ошибка:**
```json
{ "error": { "code": "NOT_FOUND", "message": "Quest not found" } }
```

**Коды ошибок:**
| HTTP | code | Когда |
|---|---|---|
| 400 | `VALIDATION_ERROR` | Невалидные поля |
| 401 | `UNAUTHORIZED` | Нет / истёк токен |
| 403 | `FORBIDDEN` | Чужой ресурс |
| 404 | `NOT_FOUND` | Ресурс не найден |
| 409 | `CONFLICT` | Дублирование (email уже занят и т.д.) |

---

## Auth

### `POST /auth/register`
Регистрация. Автоматически создаёт персонажа и начальную запись `user_skills` для ноды `core`.

**Body:**
```json
{
  "email": "user@example.com",
  "password": "min8chars"
}
```

**Response `201`:**
```json
{
  "data": {
    "accessToken": "eyJ...",
    "refreshToken": "eyJ...",
    "user": { "id": "uuid", "email": "user@example.com" }
  }
}
```

---

### `POST /auth/login`

**Body:**
```json
{ "email": "user@example.com", "password": "..." }
```

**Response `200`:**
```json
{
  "data": {
    "accessToken": "eyJ...",
    "refreshToken": "eyJ..."
  }
}
```

---

### `POST /auth/refresh`
Обменивает refresh token на новую пару токенов.

**Body:**
```json
{ "refreshToken": "eyJ..." }
```

**Response `200`:** та же структура, что и login.

---

### `POST /auth/logout`
Инвалидирует refresh token.

**Body:**
```json
{ "refreshToken": "eyJ..." }
```

**Response `204`:** no content.

---

## Character

### `GET /character`
Возвращает профиль персонажа текущего пользователя.

**Response `200`:**
```json
{
  "data": {
    "id": "uuid",
    "name": "Павел",
    "title": "Инженер-новичок",
    "avatarUrl": null,
    "level": 3,
    "xpCurrent": 240,
    "xpRequired": 400,
    "stats": {
      "strength": 2,
      "intelligence": 5,
      "endurance": 1,
      "charisma": 1,
      "focus": 3
    },
    "totalSkills": 4,
    "completedQuests": 2
  }
}
```

---

### `PATCH /character`
Обновляет имя или аватар. Другие поля (xp, stats, level) меняются только через игровые события, не напрямую.

**Body (все поля опциональны):**
```json
{
  "name": "Новое имя",
  "avatarUrl": "https://..."
}
```

**Response `200`:** обновлённый объект character.

---

## Skill Graph

### `GET /skill-nodes`
Возвращает весь граф: ноды + рёбра. Используется для построения дерева на фронте.

**Response `200`:**
```json
{
  "data": {
    "nodes": [
      {
        "id": "math",
        "title": "Математика",
        "icon": "📐",
        "description": "...",
        "type": "fundamental",
        "level": 1,
        "rewardsXp": 150
      }
    ],
    "edges": [
      {
        "childId": "algebra",
        "parentId": "math",
        "isPrimary": true
      }
    ]
  }
}
```

---

### `GET /skill-nodes/:nodeId`
Детальная информация по одной ноде.

**Response `200`:**
```json
{
  "data": {
    "id": "math",
    "title": "Математика",
    "icon": "📐",
    "description": "...",
    "type": "fundamental",
    "level": 1,
    "rewardsXp": 150,
    "parents": ["core"],
    "children": ["algebra", "geometry", "calculus"]
  }
}
```

---

### `GET /skill-nodes/:nodeId/materials`
Материалы для ноды, сгруппированные по типу.

**Response `200`:**
```json
{
  "data": {
    "texts": [
      { "id": "uuid", "title": "Введение в математику", "contentUrl": null, "contentText": "# ..." }
    ],
    "images": [
      { "id": "uuid", "title": "Инфографика", "contentUrl": "https://cdn.../math.png" }
    ],
    "audios": [
      { "id": "uuid", "title": "Лекция 1", "contentUrl": "https://cdn.../lecture.m4a" }
    ]
  }
}
```

---

## User Skills

### `GET /user-skills`
Весь прогресс текущего пользователя по нодам.

**Response `200`:**
```json
{
  "data": [
    {
      "nodeId": "core",
      "status": "mastered",
      "skillLevel": 1,
      "maxLevel": 1,
      "unlockedAt": "2024-01-01T00:00:00Z",
      "masteredAt": "2024-01-02T00:00:00Z"
    },
    {
      "nodeId": "math",
      "status": "active",
      "skillLevel": 2,
      "maxLevel": 5,
      "unlockedAt": "2024-01-02T00:00:00Z",
      "masteredAt": null
    }
  ]
}
```

---

### `GET /user-skills/:nodeId`
Прогресс по одной ноде.

**Response `200`:** один объект из массива выше.

---

## Material Progress

### `POST /materials/:materialId/complete`
Отмечает материал как прочитанный/просмотренный. Триггерит пересчёт XP ноды и проверку ачивок.

**Response `200`:**
```json
{
  "data": {
    "materialId": "uuid",
    "isCompleted": true,
    "completedAt": "2024-03-25T12:00:00Z",
    "xpGained": 0,
    "skillProgress": {
      "nodeId": "math",
      "skillLevel": 3,
      "maxLevel": 5,
      "status": "active"
    }
  }
}
```

> Если все материалы ноды пройдены — нода переходит в `mastered`, начисляется `rewards_xp`.

---

### `PATCH /materials/:materialId/progress`
Сохраняет позицию аудио (для resume).

**Body:**
```json
{ "audioPosition": 143.5 }
```

**Response `200`:**
```json
{ "data": { "audioPosition": 143.5 } }
```

---

## Quests

### `GET /quests`
Квесты пользователя + доступные системные квесты.

**Query params:**
- `status` — фильтр: `active / completed / locked / failed`

**Response `200`:**
```json
{
  "data": [
    {
      "id": "uuid",
      "title": "Первый шаг",
      "description": "Освой любую ноду графа",
      "status": "active",
      "difficulty": "easy",
      "rewardXp": 50,
      "rewardStatBonus": null,
      "progress": 0,
      "total": 1,
      "dueDate": null,
      "linkedNodeId": null
    }
  ]
}
```

---

### `POST /quests`
Создаёт личный квест.

**Body:**
```json
{
  "title": "Изучить сопротивление",
  "description": "Прочитать все материалы по Закону Ома",
  "difficulty": "easy",
  "total": 3,
  "dueDate": "2024-04-01",
  "linkedNodeId": "electronics"
}
```

**Response `201`:** созданный квест.

---

### `PATCH /quests/:questId/progress`
Обновляет прогресс квеста. Если `progress >= total` — квест завершается, начисляется награда.

**Body:**
```json
{ "progress": 2 }
```

**Response `200`:**
```json
{
  "data": {
    "quest": { "id": "uuid", "status": "active", "progress": 2, "total": 3 },
    "reward": null
  }
}
```

Если квест завершён:
```json
{
  "data": {
    "quest": { "id": "uuid", "status": "completed", "progress": 3, "total": 3 },
    "reward": {
      "xpGained": 50,
      "statBonus": null,
      "newAchievements": []
    }
  }
}
```

---

## Habits

### `GET /habits`
Привычки пользователя с историей за текущую неделю.

**Response `200`:**
```json
{
  "data": [
    {
      "id": "uuid",
      "name": "Читать 30 минут",
      "icon": "📚",
      "category": "mind",
      "streak": 12,
      "week": [true, true, false, true, true, false, false]
    }
  ]
}
```

> `week` — массив из 7 элементов, индекс 0 = Понедельник текущей недели.

---

### `POST /habits`
Создаёт привычку.

**Body:**
```json
{
  "name": "Читать 30 минут",
  "icon": "📚",
  "category": "mind"
}
```

**Response `201`:** созданная привычка.

---

### `DELETE /habits/:habitId`

**Response `204`:** no content.

---

### `POST /habits/:habitId/complete`
Отмечает привычку выполненной на сегодня. Пересчитывает `streak`. Проверяет ачивки.

**Response `200`:**
```json
{
  "data": {
    "habitId": "uuid",
    "completedDate": "2024-03-25",
    "streak": 13,
    "newAchievements": []
  }
}
```

---

## Achievements

### `GET /achievements`
Все достижения с признаком разблокировки.

**Response `200`:**
```json
{
  "data": [
    {
      "id": "uuid",
      "title": "Первый шаг",
      "description": "Освой первую ноду",
      "icon": "🌱",
      "rarity": "common",
      "xpReward": 25,
      "unlockedAt": "2024-01-02T00:00:00Z"
    },
    {
      "id": "uuid",
      "title": "Математик",
      "description": "Освой весь столп Математики",
      "icon": "📐",
      "rarity": "rare",
      "xpReward": 200,
      "unlockedAt": null
    }
  ]
}
```

> `unlockedAt: null` — достижение ещё не получено.
