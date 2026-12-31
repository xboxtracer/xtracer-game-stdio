# Game Studio

Переиспользуемая **игровая студия для OpenCode**: набор ролей-агентов, команд и шаблонов,
из которых за минуту разворачивается новый проект игры на **Godot 4.x**.

Роли описывают студию, а не конкретную игру: набор подходит под любой жанр.

## Идея в трёх строках

- **КТО** = роли (иерархия directors → leads → specialists, 15 субагентов).
- **КАК** = знания. Единственный источник — установленные профильные геймдев-скиллы (Godot,
  дисциплины, жанры, воркфлоу). Роли не дублируют знания, а указывают, какой скилл открыть.
- **РУКИ** = Godot MCP (плюс Blender MCP для 3D-ассетов).

## Роли студии (15)

Роли не держат знания в себе — каждая **открывает нужный скилл** под задачу. «Скилл» здесь —
установленный профильный модуль знаний (движок, дисциплина, жанр, воркфлоу). Ниже: чем
занимается роль и какие скиллы использует в работе.

### Директора — держат вижн и стандарты

| Роль | Что делает | Скиллы |
|---|---|---|
| **Creative Director** (`creative-director`) | Держит вижн и «момент, который хочется повторить»; финальное слово по ощущениям и объёму идеи | `game-docs`, `game-feel` |
| **Technical Director** (`technical-director`) | Архитектура, техстандарты, границы модулей, бюджет производительности | `godot-nodes-scenes`, `godot-resources`, `godot-signals-groups`, `performance-optimization` |
| **Producer** (`producer`) | Скоуп, план, бэклог, вехи и пайплайн; режет лишнее ради среза | `game-loop`, `game-docs` |

### Лиды — владеют своими доменами

| Роль | Что делает | Скиллы |
|---|---|---|
| **Game Designer** (`game-designer`) | Core loop, механики, тюнинг; держит `docs/GDD.md` в актуальном виде | `game-docs`, `game-feel`, `game-ui-ux` |
| **Lead Programmer** (`lead-programmer`) | Качество кода, ревью, интеграция, конвенции | `godot-gdscript`, `godot-signals-groups` |
| **Art Director** (`art-director`) | Стиль, палитра, список ассетов; единый визуал проекта | `create-game-assets`, `game-visuals` |
| **Audio Director** (`audio-director`) | Звуковое направление, шина, эффекты, музыка | `audio-design`, `godot-audio` |
| **QA Lead** (`qa-lead`) | Тест-стратегия, проверка Definition of Done, гейт вехи; доказательства, не мнения | `godot-gdscript-headless-testing`, `performance-optimization` |

### Специалисты — делают руками

| Роль | Что делает | Скиллы |
|---|---|---|
| **Gameplay Programmer** (`gameplay-programmer`) | Управление, ввод, камера, логика цикла, ИИ-сущности; GDScript | `godot-physics`, `input-systems`, `camera-systems`, `physics-tuning`, `game-feel`, `game-ai` |
| **Godot Specialist** (`godot-specialist`) | Движок: сцены, ноды, ресурсы, сигналы, анимация, UI, экспорт | `godot-nodes-scenes`, `godot-resources`, `godot-signals-groups`, `godot-animation`, `godot-ui-control`, `godot-3d-essentials`, `godot-export` |
| **Technical Artist** (`technical-artist`) | Материалы, шейдеры, VFX, производительность; мост между артом и кодом | `game-visuals`, `godot-shaders`, `shader-programming`, `performance-optimization` |
| **Sound Designer** (`sound-designer`) | Реализация звука в движке: плееры, шины, микс, вариации | `godot-audio`, `audio-design` |
| **Level Designer** (`level-designer`) | Уровни: планировка, поток, темп, метрики | `level-design`, `godot-3d-essentials` (`godot-tilemap` для 2D), `procedural-gen` |
| **UX Designer** (`ux-designer`) | Путь игрока: поток экранов, онбординг, обратная связь, читаемость, доступность | `game-ui-ux`, `input-systems`, `game-docs` |
| **UI Designer** (`ui-designer`) | HUD и меню: вёрстка, тема, навигация геймпадом | `game-ui-ux`, `godot-ui-control` |

У всех ролей один **Definition of Done:** игра запускается + есть **доказательство**
(скриншот/трейс из Godot MCP или зелёный тест). Короткая версия таблицы и **резерв ролей на будущее**
(включаем по триггеру) — в `templates/docs/ROLES.md`.

## Состав репозитория

```
.opencode/
  agents/     15 ролей студии (directors → leads → specialists)
  commands/   команды цикла: /prototype, /dev-story, /playtest, /retro
templates/
  AGENTS.md           правила проекта для агентов
  README.md           README нового проекта
  PROJECT_STATE.md    статус + бэклог + журнал решений
  docs/               GDD, ROLES, ROADMAP, ART_STYLE, ASSET_LICENSES
  godot/              каркас Godot-проекта (project.godot, boot-сцена, иконка, .gitignore)
bootstrap.ps1         разворачивает новый проект из шаблонов
```

Полный список ролей и привязку к скиллам см. в `templates/docs/ROLES.md`.

## Как создать новую игру

```powershell
# из папки репозитория game-studio
.\bootstrap.ps1 -Path "C:\games\my-new-game"
# или со своим названием
.\bootstrap.ps1 -Path "C:\games\my-new-game" -Name "My New Game"
```

Скрипт:

1. копирует студию (`.opencode/`) и шаблоны в указанную папку;
2. создаёт каркас Godot-проекта, подставляя имя игры в `{{GAME_NAME}}` / `{{GAME_SLUG}}`;
3. делает `git init` и первый коммит.

Дальше — открыть папку в OpenCode и запустить `/prototype <идея>`.

## Как пользоваться самой студией

Можно открыть OpenCode прямо в папке студии — роли и команды подхватятся, и можно ставить
эксперименты, не создавая проект. Но для реальной игры лучше разворачивать через
`bootstrap.ps1`, чтобы не смешивать эксперименты с шаблоном.

## Обсудить идею с ролью

Роли по умолчанию — `subagent`: их вызывает ведущий агент. Но с четырьмя «думающими» ролями можно
**поговорить напрямую** — открыть сессию и обсудить следующий шаг:

- `creative-director` — вижн и «момент, который покажешь другу»;
- `producer` — скоуп, план, что режем;
- `game-designer` — механики и тюнинг;
- `technical-director` — архитектура и технические риски.

Переключение: **Shift+Tab** (следующий агент) или **Ctrl+X, затем A** (список агентов).

Это режим разговора: роль **не меняет проект** сразу — сначала рассказывает, как видит следующий
шаг, даёт 2–3 варианта с плюсами и минусами и называет риски. Правки начинаются только после того,
как вы согласились. Остальные роли остаются `subagent` и вызываются ведущим агентом.

## Требования

- **OpenCode V2** (агенты и команды — нативный формат V2).
- **Godot 4.x** — путь задаётся в конфиге Godot MCP (переменная `GODOT_MCP_GODOT_BIN`).
- **Профильные геймдев-скиллы** (Godot, дисциплины, жанры, воркфлоу) установлены глобально
  в `~/.config/opencode/skills/`.
- **Godot MCP** и (опционально) **Blender MCP** подключены в `opencode.json`.

## Рабочий цикл

```
/prototype <идея>   → играбельный срез (ведёт producer)
/dev-story <задача> → одна задача «под ключ» (ведёт lead-programmer)
/playtest           → прогон + скриншот/трейс (ведёт qa-lead)
/retro              → обновление PROJECT_STATE.md (ведёт producer)
```

**Definition of Done для любой фичи:** игра запускается, и есть доказательство из Godot MCP
(скриншот/трейс) или зелёный тест. «Должно работать» не принимается.

## Лицензия

MIT — бери и переделывай под себя.
