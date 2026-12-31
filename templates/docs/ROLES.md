# Роли студии

Работаем «студией из одного агента»: один исполнитель надевает разные шляпы. Структура —
классическая студийная иерархия (directors → leads → specialists), реализована нативно под
OpenCode: каждая роль это субагент в `.opencode/agents/` (OpenCode V2).

Три жёстких принципа:

- **КТО** = роли (этот файл).
- **КАК** = знания. Единственный источник — установленные профильные геймдев-скиллы. Роль не
  дублирует знания, а **указывает, какой скилл открыть**.
- **РУКИ** = Godot MCP (+ Blender MCP для 3D-ассетов).

## Иерархия: directors → leads → specialists

### Директора — держат вижн и стандарты

| Роль | Файл | За что отвечает | Скиллы |
|---|---|---|---|
| **Creative Director** | `creative-director` | Вижн, «момент, который покажешь другу», гейт качества идеи | `game-docs`, `game-feel` |
| **Technical Director** | `technical-director` | Архитектура, техстандарты, границы модулей, бюджет производительности | `godot-nodes-scenes`, `godot-resources`, `godot-signals-groups`, `performance-optimization` |
| **Producer** | `producer` | Скоуп, план, бэклог, вехи, пайплайн | `game-loop`, `game-docs` |

### Лиды — владеют своими доменами

| Роль | Файл | За что отвечает | Скиллы |
|---|---|---|---|
| **Game Designer** | `game-designer` | Core loop, механики, тюнинг, GDD | `game-docs`, `game-feel`, `game-ui-ux` |
| **Lead Programmer** | `lead-programmer` | Качество кода, ревью, интеграция | `godot-gdscript`, `godot-signals-groups` |
| **Art Director** | `art-director` | Стиль, палитра, список ассетов | `create-game-assets`, `game-visuals` |
| **Audio Director** | `audio-director` | Звук: эффекты, музыка, шина аудио | `audio-design`, `godot-audio` |
| **QA Lead** | `qa-lead` | Тест-стратегия, проверка DoD, гейт вехи | `godot-gdscript-headless-testing`, `performance-optimization` |

### Специалисты — делают руками

| Роль | Файл | За что отвечает | Скиллы |
|---|---|---|---|
| **Gameplay Programmer** | `gameplay-programmer` | Управление, ввод, камера, логика цикла, ИИ | `godot-physics`, `input-systems`, `camera-systems`, `physics-tuning`, `game-feel`, `game-ai` |
| **Godot Specialist** | `godot-specialist` | Движок: сцены, ноды, ресурсы, сигналы, анимация, UI, экспорт | `godot-nodes-scenes`, `godot-resources`, `godot-signals-groups`, `godot-animation`, `godot-ui-control`, `godot-3d-essentials`, `godot-export` |
| **Technical Artist** | `technical-artist` | Материалы, шейдеры, VFX, производительность | `game-visuals`, `godot-shaders`, `shader-programming`, `performance-optimization` |
| **Sound Designer** | `sound-designer` | Реализация звука в движке: плееры, шины, микс, вариации | `godot-audio`, `audio-design` |
| **Level Designer** | `level-designer` | Уровни: планировка, поток, темп, метрики | `level-design`, `godot-3d-essentials`, `procedural-gen` |
| **UX Designer** | `ux-designer` | Путь игрока: поток экранов, онбординг, обратная связь, доступность | `game-ui-ux`, `input-systems`, `game-docs` |
| **UI Designer** | `ui-designer` | HUD и меню: вёрстка, тема, навигация геймпадом | `game-ui-ux`, `godot-ui-control` |

## Резерв: роли на будущее

Эти роли **не держим активными** — держим наготове и включаем только по триггеру. Пока триггера нет,
роль не нужна и только размывает ответственность (и тянет проект в свою сторону).

| Роль | Триггер (когда включать) | Зачем |
|---|---|---|
| `ai-programmer` | ИИ-соперники становятся ключевой фичей | Глубокое поведение ботов — глубже, чем позволяет `game-ai` у `gameplay-programmer` |
| `performance-analyst` | Этап M3 — оптимизация под целевой FPS | Замеры, бюджеты кадра, поиск узких мест |
| `release-manager` | Этап M4 — выпуск | Экспорт, версионирование, чек-лист релиза, стор |
| `localization-lead` | Выход на >1 язык | Строки, шрифты, вёрстка под языки |

## Прямой разговор с ролями

Роли по умолчанию — `subagent`: их вызывает ведущий агент, поговорить один-на-один нельзя.
Четыре «думающие» роли переведены в `mode: all` — с ними можно открыть сессию и обсудить следующий
шаг, и при этом они по-прежнему работают как субагенты:

- `creative-director` — вижн и «момент, который покажешь другу»;
- `producer` — скоуп, план, что режем;
- `game-designer` — механики и тюнинг;
- `technical-director` — архитектура и технические риски.

Как открыть: **Shift+Tab** — следующий агент, либо **Ctrl+X, затем A** — список агентов.

В такой сессии роль **не меняет проект**: сначала рассказывает, как видит следующий шаг, даёт
2–3 варианта с плюсами и минусами и называет риски; что-то меняет только после согласования.

## Команды цикла

Лёгкий цикл, реализованный как команды (`.opencode/commands/`):

- `/prototype <идея>` — играбельный срез (ведёт `producer`).
- `/dev-story <задача>` — одна задача «под ключ» (ведёт `lead-programmer`).
- `/playtest` — прогон + скриншот/трейс (ведёт `qa-lead`).
- `/retro` — обновление `PROJECT_STATE.md` (ведёт `producer`).

## Общий критерий готовности (DoD)

1. Изменения внесены и **игра запускается**.
2. Есть **доказательство** (скриншот/трейс из Godot MCP или зелёный тест).
3. Решение записано в `docs/GDD.md` или `PROJECT_STATE.md`.
