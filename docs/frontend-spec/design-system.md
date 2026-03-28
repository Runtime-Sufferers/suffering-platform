# Design System

Дизайн-система UpHuman. Все стили строятся через CSS-переменные — никаких хардкодных значений в компонентах.

---

## Темы

Две темы, переключаются через `data-theme` на элементе `<html>`.

| Тема | `data-theme` | Характер |
|---|---|---|
| Cyberpunk | `"cyberpunk"` | Тёмно-синий фон, голубой/фиолетовый неон |
| Matrix | `"matrix"` | Чёрный фон, зелёный неон, терминал |

Переключение: `useTheme()` из `shared/lib/useTheme.ts`.

```ts
const { theme, toggleTheme } = useTheme()
// theme: Ref<'cyberpunk' | 'matrix'>
// toggleTheme(): void
```

---

## Цвета

Используй только эти переменные. Никогда не пиши `#00ff41` в компонентах напрямую.

### Фоны
| Переменная | Роль |
|---|---|
| `--color-bg-base` | Самый тёмный фон (body) |
| `--color-bg-surface` | Поверхность страницы |
| `--color-bg-panel` | Панели, карточки |
| `--color-bg-elevated` | Модалки, всплывашки |
| `--color-bg-overlay` | Затемнение за модалками |

### Акцентные (неон)
| Переменная | Роль |
|---|---|
| `--color-neon-primary` | Главный акцент: рамки, иконки, заголовки |
| `--color-neon-primary-border` | Рамка элементов (30% opacity) |
| `--color-neon-primary-ultra-dim` | Фон при hover (5% opacity) |
| `--color-neon-primary-dim` | Слабый фон активных элементов |
| `--color-neon-secondary` | Второстепенный акцент |
| `--color-neon-success` | Успех, завершение |
| `--color-neon-warning` | Предупреждение |
| `--color-neon-danger` | Ошибка |

### Текст
| Переменная | Роль |
|---|---|
| `--color-text-primary` | Основной текст |
| `--color-text-secondary` | Вторичный (описания) |
| `--color-text-muted` | Приглушённый (лейблы, подсказки) |
| `--color-text-accent` | Акцентный (= neon-primary) |

### Рамки
| Переменная | Роль |
|---|---|
| `--color-border-subtle` | Еле заметные разделители |
| `--color-border-default` | Стандартные рамки |
| `--color-border-active` | Рамка активного/выбранного элемента |

---

## Тени и свечение (glow)

| Переменная | Использование |
|---|---|
| `--glow-xs` | Минимальное свечение (иконки) |
| `--glow-sm` | Свечение при hover |
| `--glow-md` | Активные элементы |
| `--glow-lg` | Заголовки, hero-элементы |
| `--shadow-panel` | Тень карточек |
| `--shadow-panel-hover` | Тень при hover |
| `--shadow-elevated` | Тень модалок |

---

## Градиенты

| Переменная | Использование |
|---|---|
| `--gradient-panel` | Фон карточек |
| `--gradient-neon-line` | Горизонтальный неоновый разделитель |
| `--gradient-xp` | XP прогресс-бар |
| `--gradient-btn-primary` | Фон primary-кнопок |
| `--gradient-sidebar` | Фон сайдбара |
| `--gradient-topbar` | Фон топбара |

---

## Типографика

Две темы используют разные шрифтовые семейства:

**Cyberpunk:**
| Переменная | Шрифт | Применение |
|---|---|---|
| `--font-family-display` | Orbitron | Заголовки, badges, важные лейблы |
| `--font-family-base` | Chakra Petch | Основной текст интерфейса |
| `--font-family-mono` | JetBrains Mono | Цифры, XP, коды, монотекст |

**Matrix:**
| Переменная | Шрифт | Применение |
|---|---|---|
| `--font-family-display` | Space Mono | Заголовки |
| `--font-family-base` | Share Tech Mono | Весь интерфейс (всё моно) |
| `--font-family-mono` | Share Tech Mono | Цифры, коды |

### Размеры
| Переменная | Значение | Применение |
|---|---|---|
| `--font-size-xs` | 11px | Лейблы, badges |
| `--font-size-sm` | 13px | Вторичный текст |
| `--font-size-md` | 15px | Основной текст |
| `--font-size-lg` | 18px | Подзаголовки |
| `--font-size-xl` | 22px | Заголовки секций |
| `--font-size-2xl` | 28px | Hero-заголовки |

---

## Отступы (сетка 4px)

| Переменная | Значение |
|---|---|
| `--space-1` | 4px |
| `--space-2` | 8px |
| `--space-3` | 12px |
| `--space-4` | 16px |
| `--space-5` | 20px |
| `--space-6` | 24px |
| `--space-8` | 32px |
| `--space-10` | 40px |
| `--space-12` | 48px |

---

## Скругления

Cyberpunk — более мягкие. Matrix — острее, квадратнее.

| Переменная | Cyberpunk | Matrix |
|---|---|---|
| `--radius-sm` | 4px | 2px |
| `--radius-md` | 8px | 4px |
| `--radius-lg` | 12px | 6px |
| `--radius-panel` | 12px | 6px |

---

## Z-index

| Переменная | Значение | Слой |
|---|---|---|
| `--z-base` | 0 | Обычный контент |
| `--z-panel` | 10 | Панели, модалка навыка |
| `--z-sidebar` | 20 | Сайдбар |
| `--z-topbar` | 30 | Топбар |
| `--z-modal` | 100 | Системные модалки |
| `--z-tooltip` | 200 | Тултипы |

---

## Переходы

| Переменная | Значение | Применение |
|---|---|---|
| `--transition-fast` | 120ms ease | Hover-эффекты |
| `--transition-base` | 200ms ease | Смена состояний |
| `--transition-slow` | 350ms ease | Анимации открытия |

---

## Правила написания стилей

1. **Только scoped** — используй `<style scoped>` в SFC. Глобальные стили только в `app/styles/`.

2. **Только переменные темы** — никаких `color: #00ff41`. Пиши `color: var(--color-neon-primary)`.

3. **БЭМ-именование** — блок, элемент, модификатор:
   ```css
   .skill-modal { }
   .skill-modal__body { }
   .skill-modal__btn { }
   .skill-modal__btn--active { }
   ```

4. **Без пикселей для цветов** — border, box-shadow, background — только через переменные.

5. **Анимации** — только через `--transition-*` или `requestAnimationFrame` в JS. Не используй `animation: X 300ms` с захардкоженными значениями.

6. **Glow-эффекты** — `box-shadow: var(--glow-sm)` для hover, `var(--glow-md)` для активных состояний.

---

## Пример компонента в стиле проекта

```vue
<template>
  <div class="my-card" :class="{ 'my-card--active': isActive }">
    <span class="my-card__label">УРОВЕНЬ</span>
    <span class="my-card__value">{{ level }}</span>
  </div>
</template>

<style scoped>
.my-card {
  background: var(--gradient-panel);
  border: 1px solid var(--color-border-default);
  border-radius: var(--radius-panel);
  padding: var(--space-4);
  transition: all var(--transition-base);
}
.my-card:hover {
  border-color: var(--color-neon-primary-border);
  box-shadow: var(--shadow-panel-hover);
}
.my-card--active {
  border-color: var(--color-border-active);
  box-shadow: var(--glow-md);
}
.my-card__label {
  font-family: var(--font-family-display);
  font-size: var(--font-size-xs);
  color: var(--color-text-muted);
  letter-spacing: 0.1em;
}
.my-card__value {
  font-family: var(--font-family-mono);
  font-size: var(--font-size-xl);
  color: var(--color-neon-primary);
}
</style>
```
