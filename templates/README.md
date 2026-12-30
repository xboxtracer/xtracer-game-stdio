# {{GAME_NAME}}

Игра на **Godot 4.x**, которую собирает «студия ИИ-агентов» в OpenCode.

- **Движок:** Godot 4.x (Forward+), GDScript.
- **Инструменты:** Godot MCP, профильные геймдев-скиллы, Blender MCP.
- **Статус и бэклог:** `PROJECT_STATE.md`.
- **Дизайн:** `docs/GDD.md` · **Роли:** `docs/ROLES.md` · **План:** `docs/ROADMAP.md`.

## Запуск

Открыть папку проекта в Godot 4.x (файл `project.godot`) или из консоли:

```powershell
& "<путь-к-Godot>\Godot_v4.x-stable_win64.exe" --path "."
```

## Структура

```
project.godot        конфигурация проекта
scenes/              сцены и скрипты (main.* — boot-сцена)
assets/              арт, звук, данные (создаётся по мере надобности)
docs/                GDD, роли, план, арт-стиль
.opencode/agents/    субагенты-роли студии
.opencode/commands/  команды цикла
PROJECT_STATE.md     статус + бэклог + журнал решений
AGENTS.md            правила работы для агентов
```
