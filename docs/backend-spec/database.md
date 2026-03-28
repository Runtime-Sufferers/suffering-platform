# Database Schema

Полная схема базы данных. Типы обобщены — маппи под свою СУБД.
DBML-нотация для визуализации на [dbdiagram.io](https://dbdiagram.io).

---

## DBML

```dbml
Table users {
  id            uuid      [pk]
  email         varchar   [unique, not null]
  password_hash varchar   [not null]
  created_at    timestamp [not null, default: `now()`]
  updated_at    timestamp [not null, default: `now()`]
}

Table characters {
  id                uuid    [pk]
  user_id           uuid    [ref: > users.id, unique, not null]
  name              varchar [not null]
  title             varchar [not null, default: 'Новичок']
  avatar_url        varchar

  xp_current        int     [not null, default: 0]
  xp_required       int     [not null, default: 100]
  level             int     [not null, default: 1]

  stat_strength     int     [not null, default: 1]
  stat_intelligence int     [not null, default: 1]
  stat_endurance    int     [not null, default: 1]
  stat_charisma     int     [not null, default: 1]
  stat_focus        int     [not null, default: 1]

  // Денормализованные счётчики для быстрого чтения дашборда
  total_skills      int     [not null, default: 0]
  completed_quests  int     [not null, default: 0]
}

// ─── ГРАФ НАВЫКОВ (seed, редко меняется) ─────────────────────────

Table skill_nodes {
  id          varchar  [pk]         // 'math', 'think', 'circuits' — human-readable
  title       varchar  [not null]
  icon        varchar  [not null]   // emoji: '🧮', '🧠'
  description text
  type        varchar  [not null]   // enum ниже
  level       smallint [not null]   // 0–5, определяет кольцо на графе
  sort_order  int      [not null, default: 0] // порядок внутри кольца
  rewards_xp  int      [not null, default: 50] // XP за освоение ноды

  Note: '''
  type values:
    core        — центральная нода (одна)
    fundamental — 6 столпов L1
    practical   — домены L2
    system      — специализации L3
    advanced    — кросс-доменный синтез L4
    endgame     — мастер-ноды L5
    chapter     — подглавы (видны только на detail-странице)
  '''
}

Table skill_node_parents {
  child_id   varchar [ref: > skill_nodes.id, not null]
  parent_id  varchar [ref: > skill_nodes.id, not null]
  is_primary boolean [not null, default: true]

  indexes {
    (child_id, parent_id) [pk]
    child_id
    parent_id
  }

  Note: '''
  is_primary = true  → основная ветка дерева (spanning tree).
                       Определяет положение ноды на графе.
  is_primary = false → кросс-секторная связь (дополнительный prerequisite).
                       Отображается пунктирной дугой.

  Разблокировка: нода переходит в active,
  когда ВСЕ родители с is_primary = true имеют статус mastered.
  '''
}

// ─── УЧЕБНЫЙ КОНТЕНТ (seed) ───────────────────────────────────────

Table node_materials {
  id           uuid     [pk]
  node_id      varchar  [ref: > skill_nodes.id, not null]
  type         varchar  [not null]   // 'text' | 'image' | 'audio' | 'video'
  title        varchar  [not null]
  content_url  varchar               // S3/CDN URL (для image, audio, video и больших text)
  content_text text                  // Markdown (только для type='text', небольшие статьи)
  position     smallint [not null, default: 0] // порядок внутри группы (node_id, type)
  created_at   timestamp [not null, default: `now()`]

  indexes {
    (node_id, type, position) [unique]
    node_id
  }

  Note: '''
  Правило: хотя бы одно из (content_url, content_text) не null.
  Для type='text': статьи < 50KB хранить в content_text.
                   Большие → S3 + content_url.
  Для image/audio/video: всегда content_url.

  Пример строк для node_id='math':
    type=text,  title='Теория чисел',  content_text='# ...',  position=0
    type=image, title='Инфографика',   content_url='https://cdn/.../math.png', position=0
    type=audio, title='Лекция #1',     content_url='https://cdn/.../math-1.m4a', position=0
    type=audio, title='Лекция #2',     content_url='https://cdn/.../math-2.m4a', position=1
  '''
}

// ─── ПРОГРЕСС ПОЛЬЗОВАТЕЛЯ ────────────────────────────────────────

Table user_skills {
  id          uuid      [pk]
  user_id     uuid      [ref: > users.id, not null]
  node_id     varchar   [ref: > skill_nodes.id, not null]
  status      varchar   [not null, default: 'locked']
  // 'locked' → 'active' → 'mastered'

  skill_level smallint  [not null, default: 0]  // текущий уровень прокачки ноды
  max_level   smallint  [not null, default: 5]  // максимум для данной ноды

  unlocked_at timestamp               // когда перешла в active
  mastered_at timestamp               // когда перешла в mastered

  indexes {
    (user_id, node_id) [unique]
    user_id
    node_id
  }

  Note: '''
  skill_level — прогресс изучения материалов ноды.
  Переход active → mastered: skill_level = max_level.
  max_level зависит от количества материалов ноды.

  При регистрации:
    - 'core' нода → status='active'
    - Все остальные → status='locked'
    Записи создаются для всех нод сразу (bulk insert из seed).
  '''
}

Table user_material_progress {
  id             uuid      [pk]
  user_id        uuid      [ref: > users.id, not null]
  material_id    uuid      [ref: > node_materials.id, not null]
  is_completed   boolean   [not null, default: false]
  audio_position float                  // секунды, для resume аудио
  completed_at   timestamp

  indexes {
    (user_id, material_id) [unique]
    user_id
  }
}

// ─── КВЕСТЫ ───────────────────────────────────────────────────────

Table quests {
  id                uuid      [pk]
  user_id           uuid      [ref: > users.id]   // null = системный квест
  linked_node_id    varchar   [ref: > skill_nodes.id] // optional привязка к навыку
  title             varchar   [not null]
  description       text
  status            varchar   [not null, default: 'active']
  // 'locked' | 'active' | 'completed' | 'failed'
  difficulty        varchar   [not null, default: 'medium']
  // 'easy' | 'medium' | 'hard' | 'legendary'
  reward_xp         int       [not null, default: 0]
  reward_stat_bonus varchar   // 'intelligence+2' — парсится при начислении
  progress          int       [not null, default: 0]
  total             int       [not null, default: 1]
  due_date          date
  created_at        timestamp [not null, default: `now()`]

  indexes {
    user_id
    status
  }

  Note: '''
  progress/total — для прогресс-бара: "3 из 5 задач".
  Системные квесты (user_id = null) видны всем пользователям.
  При выполнении (progress = total): status → completed,
  начислить reward_xp персонажу, применить reward_stat_bonus.
  '''
}

// ─── ПРИВЫЧКИ ─────────────────────────────────────────────────────

Table habits {
  id         uuid      [pk]
  user_id    uuid      [ref: > users.id, not null]
  name       varchar   [not null]
  icon       varchar   [not null]
  category   varchar   [not null]
  // 'health' | 'mind' | 'skill' | 'social'
  streak     int       [not null, default: 0]  // денормализован, пересчитывается
  created_at timestamp [not null, default: `now()`]
}

Table habit_completions {
  id             uuid [pk]
  habit_id       uuid [ref: > habits.id, not null]
  completed_date date [not null]

  indexes {
    (habit_id, completed_date) [unique]
  }

  Note: '''
  При INSERT: пересчитать habits.streak.
  Streak = количество дней подряд до сегодня включительно.
  Если вчера не было записи — streak = 1 (обнуляется).
  '''
}

// ─── ДОСТИЖЕНИЯ ───────────────────────────────────────────────────

Table achievements {
  id              uuid    [pk]
  title           varchar [not null]
  description     text    [not null]
  icon            varchar [not null]
  rarity          varchar [not null]
  // 'common' | 'rare' | 'epic' | 'legendary'
  xp_reward       int     [not null, default: 0]
  condition_type  varchar [not null]
  condition_value json    [not null]

  Note: '''
  condition_type / condition_value примеры:
    skill_mastered  → {"node_id": "math"}
    skills_count    → {"count": 10}
    streak_days     → {"days": 30}
    quests_done     → {"count": 5, "difficulty": "legendary"}
    pillar_complete → {"pillar_id": "math"}
    level_reached   → {"level": 10}
  '''
}

Table user_achievements {
  user_id        uuid [ref: > users.id, not null]
  achievement_id uuid [ref: > achievements.id, not null]
  unlocked_at    timestamp [not null, default: `now()`]

  indexes {
    (user_id, achievement_id) [pk]
    user_id
  }
}
```

---

## Индексы (дополнительно к DBML)

```sql
-- Горячие запросы на дашборде
CREATE INDEX idx_user_skills_user_status   ON user_skills(user_id, status);
CREATE INDEX idx_quests_user_status        ON quests(user_id, status);
CREATE INDEX idx_habit_completions_date    ON habit_completions(habit_id, completed_date DESC);
CREATE INDEX idx_user_achievements_user    ON user_achievements(user_id);

-- Граф (редко меняется, зато читается часто)
CREATE INDEX idx_snp_child    ON skill_node_parents(child_id);
CREATE INDEX idx_snp_parent   ON skill_node_parents(parent_id);
CREATE INDEX idx_materials_node ON node_materials(node_id, type, position);
```

---

## Enum-значения (справочник)

```
skill_nodes.type:
  core | fundamental | practical | system | advanced | endgame | chapter

user_skills.status:
  locked → active → mastered

quests.status:
  locked → active → completed | failed

quests.difficulty:
  easy | medium | hard | legendary

habits.category:
  health | mind | skill | social

achievements.rarity:
  common | rare | epic | legendary

node_materials.type:
  text | image | audio | video
```

---

## Seed-данные

### skill_nodes
78 нод + их рёбра. Загружаются из файла миграции/фикстур при старте. Источник — `src/widgets/skill-tree/model/graphData.ts` на фронтенде (временно). В продакшне бэкенд становится единственным источником правды.

### achievements
Минимальный стартовый набор:

| title | condition_type | condition_value |
|---|---|---|
| Первый шаг | skill_mastered | `{"node_id": "core"}` |
| Математик | pillar_complete | `{"pillar_id": "math"}` |
| Мыслитель | pillar_complete | `{"pillar_id": "think"}` |
| Универсал | skill_mastered | `{"node_id": "universal_eng"}` |
| Серийный | streak_days | `{"days": 7}` |
| Легендарный | streak_days | `{"days": 30}` |
| Квестовик | quests_done | `{"count": 10}` |
| Уровень 10 | level_reached | `{"level": 10}` |
