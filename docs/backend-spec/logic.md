# Business Logic

Правила домена: машины состояний, потоки событий, алгоритмы. Всё что должен реализовать бэкенд.

---

## Машины состояний

### user_skills.status

```
┌──────────┐   prerequisites met    ┌──────────┐   all materials done   ┌──────────┐
│  locked  │ ──────────────────────▶│  active  │──────────────────────▶ │ mastered │
└──────────┘                        └──────────┘                        └──────────┘
```

**Переход `locked → active`:**
Все `is_primary = true` родители ноды имеют `status = mastered`.
Триггер: завершение материала → mastered нода → проверить дочерние.

**Переход `active → mastered`:**
`skill_level = max_level` (все материалы ноды пройдены).
Триггер: `POST /materials/:id/complete` — последний материал ноды.

---

### quests.status

```
┌──────────┐    вручную / система    ┌──────────┐   progress >= total   ┌───────────┐
│  locked  │ ──────────────────────▶│  active  │──────────────────────▶│ completed │
└──────────┘                        └──────┬───┘                        └───────────┘
                                           │ due_date прошла и не done
                                           ▼
                                       ┌────────┐
                                       │ failed │
                                       └────────┘
```

---

## Основной поток: изучение материала

```
POST /materials/:id/complete
        │
        ├─ 1. Найти материал и его ноду
        │
        ├─ 2. Создать / обновить user_material_progress
        │      is_completed = true, completed_at = now()
        │
        ├─ 3. Обновить skill_level ноды
        │      skill_level = COUNT(completed materials for this node)
        │      max_level   = COUNT(total materials for this node)
        │
        ├─ 4. Если skill_level = max_level → МАСТЕРИНГ
        │      │
        │      ├─ user_skills: status = mastered, mastered_at = now()
        │      ├─ characters: total_skills += 1
        │      ├─ XpEngine.grant(user, node.rewards_xp)         [→ блок ниже]
        │      ├─ UnlockResolver.check(node)                    [→ блок ниже]
        │      └─ AchievementChecker.check(user)                [→ блок ниже]
        │
        └─ 5. Вернуть агрегированный ответ
```

Шаги 4.* — **одна транзакция**.

---

## XpEngine

```
function grant(user_id, xp_amount):
  character.xp_current += xp_amount

  while character.xp_current >= character.xp_required:
    character.xp_current  -= character.xp_required
    character.level       += 1
    character.xp_required  = calcNextLevelXp(character.level)
    emit LevelUp(old_level, new_level)

function calcNextLevelXp(level):
  return floor(100 * level^1.4)
  // level 1 → 100, level 5 → 365, level 10 → 881, level 20 → 2639
```

---

## UnlockResolver

```
function check(mastered_node_id):
  children = skill_node_parents
    WHERE parent_id = mastered_node_id AND is_primary = true
    → child_id[]

  for each child_id:
    primary_parents = skill_node_parents
      WHERE child_id = child AND is_primary = true
      → parent_id[]

    all_mastered = user_skills
      WHERE node_id IN (primary_parents) AND status = mastered
      → count = len(primary_parents)?

    if all_mastered:
      user_skills: status = active, unlocked_at = now()
      emit NodeUnlocked(child_id)
```

---

## AchievementChecker

Вызывается после любого значимого события. Проверяет только незаработанные достижения.

```
function check(user_id, event_type):
  pending = achievements NOT IN user_achievements WHERE user_id = user_id

  for each achievement in pending:
    if evaluate(achievement, user_id):
      INSERT user_achievements
      XpEngine.grant(user_id, achievement.xp_reward)
      emit AchievementUnlocked(achievement)

function evaluate(achievement, user_id):
  match achievement.condition_type:

    'skill_mastered':
      return user_skills.status = mastered
        WHERE user_id = user_id AND node_id = condition.node_id

    'skills_count':
      return COUNT(user_skills WHERE status = mastered) >= condition.count

    'pillar_complete':
      pillar_nodes = skill_nodes in subtree of condition.pillar_id
      return all pillar_nodes have status = mastered for user

    'streak_days':
      return habits.streak >= condition.days (any habit of user)

    'quests_done':
      filter = { status: completed }
      if condition.difficulty: filter.difficulty = condition.difficulty
      return COUNT(quests WHERE ...) >= condition.count

    'level_reached':
      return characters.level >= condition.level
```

---

## Регистрация пользователя

```
POST /auth/register
  │
  ├─ Создать users (email + bcrypt hash)
  ├─ Создать characters (defaults: level=1, xp=0, stats=1)
  └─ Bulk INSERT user_skills для ВСЕХ skill_nodes:
       - node_id = 'core'  → status = active, unlocked_at = now()
       - всё остальное     → status = locked
```

Bulk insert при регистрации важен: `GET /user-skills` должен возвращать записи для всех нод, иначе фронтенд не может отобразить граф.

---

## Пересчёт streak привычки

```
POST /habits/:id/complete
  │
  ├─ INSERT habit_completions (habit_id, completed_date = today)
  │    если запись уже есть → 409 Conflict (идемпотентность)
  │
  └─ Пересчитать streak:
       yesterday = today - 1 day
       if habit_completions EXISTS WHERE habit_id AND completed_date = yesterday:
         streak += 1
       else:
         streak = 1
       UPDATE habits SET streak = calculated
```

---

## Начисление награды квеста

```
PATCH /quests/:id/progress  (progress = total)
  │
  ├─ quests: status = completed
  ├─ characters: completed_quests += 1
  ├─ XpEngine.grant(user, quest.reward_xp)
  ├─ if quest.reward_stat_bonus:
  │    parse "intelligence+2" → stat="intelligence", delta=2
  │    characters.stat_intelligence += 2
  └─ AchievementChecker.check(user_id, 'quest_completed')
```

---

## Формулы и константы

```
XP за материал:    не начисляется (XP идёт за освоение ноды целиком)
XP за ноду:        skill_nodes.rewards_xp (задаётся в seed)
XP за квест:       quests.reward_xp (задаётся при создании квеста)
XP за достижение:  achievements.xp_reward

XP до следующего уровня: floor(100 * level^1.4)
  LVL 1  → 100 XP
  LVL 5  → 365 XP
  LVL 10 → 881 XP
  LVL 20 → 2639 XP
  LVL 50 → 9906 XP

max_level ноды: COUNT(node_materials WHERE node_id = ?)
  Пересчитывается при добавлении нового материала администратором.
  В user_skills хранится snapshot на момент unlocked_at.
```

---

## Инварианты (никогда не должны нарушаться)

- У каждого пользователя ровно один `character`
- Для каждого `skill_node` существует ровно одна запись в `user_skills` per user
- Нода `core` всегда `active` или `mastered`, никогда `locked`
- `skill_level` ∈ [0, max_level]
- `characters.xp_current` ∈ [0, xp_required)
- `habit_completions` содержит не более одной записи на (habit_id, date)

## Регистрация

При создании пользователя автоматически:

1. Создаётся запись `characters` с дефолтными значениями
2. Создаётся запись `user_skills` для ноды `core` со статусом `active`
3. Все остальные ноды графа создаются в `user_skills` со статусом `locked`

> Можно создавать записи `user_skills` лениво (только при первом обращении к ноде), но тогда при запросе `GET /user-skills` нужно объединять с полным списком нод и возвращать `locked` для тех, у кого нет записи.

---

## Разблокировка навыка

**Условие перехода `locked → active`:**

Нода становится доступной, когда **все её первичные родители** (`is_primary = true`) имеют статус `mastered`.

```
node.parents
  .filter(parent => is_primary = true)
  .every(parent => user_skills[parent].status === 'mastered')
→ unlock node
```

**Когда проверять:**
- После того как любая нода переходит в `mastered` — проверить всех её прямых потомков.

---

## Прогресс внутри ноды

Каждая нода имеет `skill_level` и `max_level`. `max_level` определяется количеством материалов типа `text` у данной ноды (или задаётся вручную в seed-данных).

**Логика:**
- Пользователь просматривает материал → `POST /materials/:id/complete`
- Бэкенд считает сколько материалов ноды пройдено
- `skill_level = count(completed materials for this node)`
- Если `skill_level >= max_level` → нода переходит в `mastered`

---

## Освоение ноды (mastered)

Когда нода переходит в `mastered`:

1. `user_skills.status = 'mastered'`, записать `mastered_at`
2. Начислить `skill_nodes.rewards_xp` в `characters.xp_current`
3. Пересчитать уровень персонажа (см. ниже)
4. Увеличить `characters.total_skills` на 1
5. Проверить разблокировку дочерних нод (см. выше)
6. Проверить достижения (см. ниже)
7. Обновить прогресс связанных квестов, если есть

---

## Уровень персонажа

Формула уровня и XP до следующего — на твоё усмотрение. Пример простой прогрессии:

```
xp_required(level) = level * 100 + (level - 1) * 50
```

| Уровень | XP до след. |
|---|---|
| 1 | 100 |
| 2 | 200 |
| 3 | 300 |

**При начислении XP:**
1. `xp_current += xpGained`
2. Пока `xp_current >= xp_required`:
   - `xp_current -= xp_required`
   - `level += 1`
   - `xp_required = рассчитать для нового уровня`
3. Проверить достижение `level_reached`

---

## Завершение квеста

Когда `progress >= total`:

1. `quests.status = 'completed'`
2. Начислить `reward_xp` персонажу
3. Если есть `reward_stat_bonus`:
   - Парсить строку `'intelligence+2'`
   - Увеличить `characters.stat_{name}` на значение
4. Увеличить `characters.completed_quests` на 1
5. Проверить достижения (`quests_done`)

---

## Привычки и streak

**При отметке `POST /habits/:id/complete` на сегодня:**

1. Вставить запись в `habit_completions` (если уже есть на сегодня — игнорировать)
2. Пересчитать `streak`:
   - Проверить есть ли запись на вчера
   - Если да: `streak += 1`
   - Если нет: `streak = 1`
3. Обновить `habits.streak`
4. Проверить достижения (`streak_days`)

**Сброс streak:**
- Если пользователь не отметил привычку вчера — при следующей отметке `streak` сбрасывается в 1
- Либо: cron-задача каждую ночь проверяет активные привычки и сбрасывает streak, если вчера не было отметки

---

## Достижения

Проверка достижений запускается после каждого значимого события:

| Событие | Какие типы проверять |
|---|---|
| Нода → mastered | `skill_mastered`, `pillar_complete` |
| Уровень персонажа вырос | `level_reached` |
| Квест выполнен | `quests_done` |
| Привычка отмечена | `streak_days` |

**Алгоритм проверки:**

```
1. Получить все достижения с нужным condition_type
2. Для каждого — проверить condition_value против текущего состояния
3. Если условие выполнено и достижение ещё не разблокировано:
   a. Вставить в user_achievements
   b. Начислить xp_reward персонажу
   c. Вернуть в ответе API список новых достижений
```

**Пример проверки `pillar_complete`:**
```
condition_value = { "pillar_id": "math" }

→ найти все ноды, у которых прямой родитель = math (или сам math)
→ проверить что все они mastered у данного пользователя
→ если да — разблокировать достижение
```

---

## Seed-данные

Граф нод, материалы и достижения — это seed-данные, которые должны быть загружены при старте системы.

**Источник:** фронтенд хранит их в `src/widgets/skill-tree/model/graphData.ts` и `nodeMaterials.ts` — используй их как референс для начального наполнения БД.

**Правило:** пользователи не могут создавать, редактировать или удалять seed-данные через API.

---

## Разграничение доступа

- Пользователь видит только свои данные (`user_id = currentUser.id`)
- Квесты с `user_id = null` (системные) доступны всем на чтение
- Seed-данные (nodes, materials, achievements) — публичные на чтение, без авторизации можно отдавать граф (опционально, для SEO и шаринга)

---

## Инвалидация кэша / денормализованные поля

Поля `total_skills` и `completed_quests` в `characters` — денормализованы для быстрого отображения на странице персонажа.

Обновлять их только по событию, не пересчитывать SELECT COUNT на каждый запрос:
- `total_skills` — инкремент при переходе ноды в `mastered`
- `completed_quests` — инкремент при завершении квеста
