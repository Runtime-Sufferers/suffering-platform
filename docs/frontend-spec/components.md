# Components

Ключевые компоненты проекта: где живут, за что отвечают, как использовать.

---

## Layout

### `AppLayout` — `widgets/layout/ui/AppLayout.vue`
Корневой layout. Оборачивает все страницы через `<RouterView>`.

```
┌──────────────────────────────────────────┐
│  TopBar                                  │
├──────────┬───────────────────────────────┤
│          │                               │
│ Sidebar  │   <RouterView />              │
│   Nav    │   (содержимое страницы)       │
│          │                               │
└──────────┴───────────────────────────────┘
```

Размеры задаются CSS-переменными: `--sidebar-width: 220px`, `--topbar-height: 64px`.

---

### `SidebarNav` — `widgets/layout/ui/SidebarNav.vue`
Вертикальная навигация. Ссылки через `<RouterLink>` с `ROUTE_NAMES`.

**Как добавить пункт меню:** добавить объект в массив навигации внутри компонента с `{ name: ROUTE_NAMES.MY_PAGE, label: '...', icon: '...' }`.

---

### `TopBar` — `widgets/layout/ui/TopBar.vue`
Верхняя панель. Содержит `ThemeSwitcher` и информацию о пользователе.

---

## SkillTree

### `SkillTree` — `widgets/skill-tree/ui/SkillTree.vue`
Главный компонент. Самодостаточный — не принимает пропсов, управляет собственным состоянием.

**Внутреннее состояние:**
| Переменная | Тип | Описание |
|---|---|---|
| `vpX`, `vpY` | `ref<number>` | Позиция viewport |
| `vpScale` | `ref<number>` | Масштаб (0.1 – 4.0) |
| `nodes` | `ref<GraphNode[]>` | Все ноды с координатами |
| `selectedId` | `ref<string\|null>` | Выбранная нода |
| `hoveredId` | `ref<string\|null>` | Нода под курсором |
| `modal` | `ref<GraphNode\|null>` | Нода в модалке |

**Алгоритм layout (spanning-tree + wedge):**
1. Строится spanning tree (каждая нода берёт первого родителя)
2. Считается `leafCount` для каждого поддерева
3. Рекурсивный обход: каждой ноде выделяется угловой сектор пропорционально `leafCount`
4. Нода размещается в середине своего сектора на радиусе кольца своего уровня
5. Ноды с несколькими родителями слегка сдвигаются в сторону центроида всех родителей

**Уровни и радиусы (константа `RING`):**
```
level 0 → r=0     (ядро)
level 1 → r=240   (столпы)
level 2 → r=490   (домены)
level 3 → r=740   (специализации)
level 4 → r=970   (синтез)
level 5 → r=1160  (мастер)
```

**Рёбра:**
- Первичные (is_primary): квадратичный Безье с перпендикулярным изгибом 7% длины
- Вторичные (cross-sector): кубический Безье с контрольными точками в 40% от центра

**Подсветка при hover/select:**
- `activeNodeId = selectedId ?? hoveredId`
- `adjacencyMap` — `Map<nodeId, Set<nodeId>>` — O(1) проверка соседства
- Непричастные ноды и рёбра: opacity → 0.12/0.04

**Анимация "углубиться":**
```
vpScale × 22 за 620ms (cubic ease-in, экспоненциальная интерполяция)
→ router.push('/skills/:nodeId')
```

---

### `SkillModal` — `widgets/skill-tree/ui/SkillModal.vue`
Модалка ноды. Самодостаточна по позиции и размеру.

**Пропсы:**
| Проп | Тип | Описание |
|---|---|---|
| `node` | `GraphNode` | Данные выбранной ноды |
| `hasChildren` | `boolean` | Показывать кнопку "Углубиться" |

**Эмиты:**
| Событие | Аргумент | Когда |
|---|---|---|
| `close` | — | Крестик или ESC |
| `dive` | `nodeId: string` | Кнопка "Углубиться" |
| `panTo` | `nodeId: string` | Клик по чипу связи |

**Вьюхи:**
- `info` — описание ноды, связи, кнопки материалов (дефолт)
- `reader` — Markdown-читалка
- `gallery` — просмотр изображений

**Drag:** хэндл сверху — `mousedown` запускает захват позиции и отслеживание `mousemove` на `window`.

**Resize:** 5 хэндлов (left, right, bottom, bottom-left, bottom-right). При смене вьюхи на `info` — размер сбрасывается.

**Позиция:** сначала CSS (`top: 50%, left: 24px, transform: translateY(-50%)`). После первого drag/resize — захватывается в `explicitPos` как абсолютные px. Клэмп по границам родительского контейнера.

**Навигация по материалам:**
- `textIdx`, `imageIdx`, `audioIdx` — индексы текущего элемента
- `navText(±1)`, `navImage(±1)`, `navAudio(±1)` — переключение
- При смене ноды все индексы сбрасываются в 0

---

## Shared UI

Простые переиспользуемые примитивы без доменной логики.

### `AppButton`
```vue
<AppButton variant="primary" size="md" :disabled="false">
  Нажми меня
</AppButton>
```
`variant`: `primary | secondary | ghost`
`size`: `sm | md | lg`

---

### `AppCard`
Контейнер с фоном панели, рамкой и glow-тенью.
```vue
<AppCard>
  <template #header>Заголовок</template>
  Содержимое
</AppCard>
```

---

### `AppProgressBar`
```vue
<AppProgressBar :value="65" :max="100" variant="xp" />
```
`variant`: `xp | skill | quest`

---

### `AppBadge`
```vue
<AppBadge variant="legendary">LEGENDARY</AppBadge>
```

---

### `GlowDivider`
Горизонтальный разделитель с неоновым свечением.
```vue
<GlowDivider />
```

---

### `ThemeSwitcher`
Кнопка переключения между темами. Использует `useTheme()` из `shared/lib`.
```vue
<ThemeSwitcher />
```

---

## Entity-хуки

Каждый домен имеет хук, который возвращает данные и действия. Сейчас все хуки возвращают моки — при подключении бэкенда меняется только внутренность хука, интерфейс для компонентов остаётся.

### `useCharacter()` — `entities/character`
```ts
const { character, isLoading } = useCharacter()
// character: Ref<Character | null>
```

### `useSkills()` — `entities/skill`
```ts
const { skills, isLoading } = useSkills()
// skills: Ref<Skill[]>
```

### `useQuests()` — `entities/quest`
```ts
const { quests, isLoading, updateProgress } = useQuests()
// quests: Ref<Quest[]>
// updateProgress(id, progress): void
```

### `useHabits()` — `entities/habit`
```ts
const { habits, complete } = useHabits()
// complete(habitId): void
```

### `useAchievements()` — `entities/achievement`
```ts
const { achievements } = useAchievements()
// achievements: Ref<Achievement[]>
```

---

## Данные графа

### `graphData.ts` — `widgets/skill-tree/model/`
Экспортирует:
- `SKILL_NODES: SkillNodeDef[]` — массив всех нод
- `SKILL_EDGES: SkillEdge[]` — массив всех рёбер
- `TYPE_RADIUS: Record<SkillNodeType, number>` — радиус круга для каждого типа ноды
- `SkillNodeType` — union-тип: `'core' | 'fundamental' | 'practical' | 'system' | 'advanced' | 'endgame' | 'chapter'`

Сейчас это seed-файл. После подключения бэкенда заменить на `GET /skill-nodes` и убрать хардкод.

### `nodeMaterials.ts` — `widgets/skill-tree/model/`
Экспортирует:
- `NODE_MATERIALS: Record<string, NodeMaterials>` — материалы по `nodeId`
- `NodeMaterials` — `{ texts?: TextMaterial[], images?: ImageMaterial[], audios?: AudioMaterial[] }`

Аналогично — после бэкенда заменить на `GET /skill-nodes/:id/materials`.
