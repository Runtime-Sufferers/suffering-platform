# Architecture

Проект построен по методологии **Feature-Sliced Design (FSD)**. Каждый слой имеет чёткую зону ответственности и может импортировать только из слоёв ниже.

---

## Иерархия слоёв

```
app        ← только глобальное (стили, провайдеры, точка входа)
pages      ← маршруты, компоновка виджетов
widgets    ← крупные самодостаточные блоки интерфейса
entities   ← доменные типы, хуки, модели данных
shared     ← утилиты, UI-примитивы, конфиги — без доменной логики
```

**Правило импортов:** слой может импортировать только из слоёв ниже себя.
- `pages` → `widgets`, `entities`, `shared` ✅
- `widgets` → `entities`, `shared` ✅
- `widgets` → `pages` ❌
- `entities` → `entities` ❌ (кроме shared-типов)

---

## Слои подробно

### `app/`
```
app/
├── App.vue          # корневой компонент: <RouterView> + <AppLayout>
├── main.ts          # createApp, mount, подключение плагинов
└── styles/
    ├── index.css        # импортирует все остальные
    ├── base/
    │   ├── reset.css        # сброс браузерных стилей
    │   ├── typography.css   # базовая типографика
    │   └── animations.css   # общие keyframe-анимации
    └── themes/
        ├── dark-neon.css    # тема Cyberpunk (data-theme="cyberpunk")
        └── matrix.css       # тема Matrix  (data-theme="matrix")
```

Темы переключаются через `data-theme` на `<html>`. Активная тема хранится в `shared/lib/useTheme.ts`.

---

### `pages/`
```
pages/
├── dashboard/ui/DashboardPage.vue   # /dashboard
├── skills/ui/SkillsPage.vue         # /skills
├── skills/ui/SkillDetailPage.vue    # /skills/:nodeId
├── character/ui/CharacterPage.vue   # /character (редирект на dashboard)
└── quests/ui/QuestsPage.vue         # /quests
```

Страницы — тонкие. Их задача: скомпоновать виджеты и передать данные. Бизнес-логика и UI — в виджетах и entities.

---

### `widgets/`
```
widgets/
├── layout/               # AppLayout, SidebarNav, TopBar
├── skill-tree/           # главный граф навыков
│   ├── model/
│   │   ├── graphData.ts        # данные нод и рёбер (сейчас seed, потом → API)
│   │   └── nodeMaterials.ts    # обучающие материалы (сейчас seed, потом → API)
│   └── ui/
│       ├── SkillTree.vue       # SVG-граф, взаимодействие, анимации
│       └── SkillModal.vue      # модалка при клике на ноду
├── stat-radar/           # SVG радар характеристик персонажа
├── achievement-board/    # список достижений
├── activity-heatmap/     # тепловая карта активности
├── daily-challenges/     # ежедневные задания
├── focus-timer/          # таймер фокуса
└── habit-tracker/        # трекер привычек
```

---

### `entities/`
```
entities/
├── character/model/
│   ├── types.ts           # CharacterStats, XpData, Character
│   └── useCharacter.ts    # хук: данные персонажа (сейчас мок)
├── skill/model/
│   ├── types.ts           # Skill, SkillCategory, SkillStatus
│   └── useSkills.ts       # хук: список навыков
├── quest/model/
│   ├── types.ts           # Quest, QuestStatus, QuestDifficulty
│   └── useQuests.ts       # хук: квесты
├── habit/model/
│   ├── types.ts           # Habit, HabitCategory
│   └── useHabits.ts       # хук: привычки
└── achievement/model/
    ├── types.ts           # Achievement, AchievementRarity
    └── useAchievements.ts # хук: достижения
```

Каждый entity-хук сейчас возвращает статичные данные. При подключении бэкенда — заменяется на `fetch`/axios внутри хука, интерфейс для потребителей не меняется.

---

### `shared/`
```
shared/
├── config/
│   ├── routes.ts     # ROUTE_NAMES и ROUTE_PATHS — единый источник маршрутов
│   └── index.ts      # реэкспорт
├── lib/
│   ├── useTheme.ts          # переключение dark-neon / matrix
│   ├── usePortalTransition.ts # хранилище origin-точки для zoom-анимации
│   ├── formatters.ts        # форматирование дат, чисел, времени
│   └── index.ts
├── types/
│   ├── common.ts    # ID, WithId, WithTimestamps
│   └── index.ts
└── ui/              # переиспользуемые UI-компоненты без доменной логики
    ├── AppButton.vue
    ├── AppCard.vue
    ├── AppBadge.vue
    ├── AppProgressBar.vue
    ├── GlowDivider.vue
    ├── ThemeSwitcher.vue
    └── index.ts
```

---

## Роутинг

Маршруты определены в двух местах:

**`src/shared/config/routes.ts`** — единственный источник имён и путей:
```ts
ROUTE_NAMES = { DASHBOARD, SKILLS, SKILL_DETAIL, CHARACTER, QUESTS }
ROUTE_PATHS = { DASHBOARD: '/dashboard', SKILL_DETAIL: '/skills/:nodeId', ... }
```

**`src/router/routes.ts`** — регистрация маршрутов Vue Router с lazy-import страниц.

Правило: никогда не пиши строки-пути (`'/skills'`) напрямую в компонентах — только через `ROUTE_PATHS` и `ROUTE_NAMES`.

---

## Как добавить новую страницу

1. Добавить имя и путь в `src/shared/config/routes.ts`
2. Создать `src/pages/my-page/ui/MyPage.vue` и `src/pages/my-page/index.ts`
3. Зарегистрировать в `src/router/routes.ts`
4. Добавить ссылку в `src/widgets/layout/ui/SidebarNav.vue`

---

## Как добавить новый виджет

1. Создать `src/widgets/my-widget/ui/MyWidget.vue`
2. Если нужны данные — создать `src/entities/domain/model/useMyDomain.ts`
3. Использовать только CSS-переменные из дизайн-системы (никаких хардкод цветов)

---

## Соглашения

| Что | Как |
|---|---|
| Компоненты | PascalCase: `SkillTree.vue` |
| Хуки | camelCase с префиксом `use`: `useCharacter.ts` |
| Типы | PascalCase в `types.ts` каждого слоя |
| CSS | scoped стили в SFC, имена по БЭМ: `.skill-modal__body` |
| Импорты | Алиас `@/` = `src/`, использовать везде вместо относительных путей |
| Цвета | Только CSS-переменные темы, никаких `#ff0000` в компонентах |
| Маршруты | Только через `ROUTE_NAMES` / `ROUTE_PATHS` из shared/config |
