# DESIGN.md Integration Skill

Автоматически применяет дизайн-системы из DESIGN.md к проектам.

## Возможности

- Загрузка DESIGN.md с VoltAgent/awesome-design-md
- Автоматическое применение при старте проекта
- Передача билдеру как контекста для UI

## Использование

```bash
# Применить дизайн-систему к проекту
./apply-design.sh <site-name> [project-path]

# Примеры:
./apply-design.sh voltagent ./my-project    # terminal style
./apply-design.sh vercel ./my-project       # black/white
./apply-design.sh linear ./my-project       # minimal purple
./apply-design.sh stripe ./my-project       # gradients
```

## Интеграция с team-workflow

При старте проекта через `/project` автоматически:
1. Спрашивает про дизайн-стиль
2. Скачивает DESIGN.md
3. Передаёт билдеру как контекст

## Список доступных стилей

| Стиль | Описание | Цвета |
|-------|----------|-------|
| voltagent | Terminal-native | void-black + emerald |
| vercel | Frontend platform | black/white precision |
| linear | Project management | ultra-minimal purple |
| stripe | Payment infra | purple gradients |
| notion | Workspace | warm minimalism |
| cursor | AI code editor | dark + gradients |
| supabase | Firebase alt | dark emerald |
| replicate | ML models API | clean white canvas |
| ollama | Local LLMs | terminal monochrome |

## Структура DESIGN.md

```markdown
# 1. Visual Theme & Atmosphere
# 2. Color Palette & Roles  
# 3. Typography Rules
# 4. Component Stylings
# 5. Layout Principles
# 6. Depth & Elevation
# 7. Do's and Don'ts
# 8. Responsive Behavior
# 9. Agent Prompt Guide
```
