# AgentTouchFix

**RimWorld 1.7 安卓移植版（Waylith 引擎）的触控修复模组，外加一整套离线验证工具链。**
Runtime touch fixes for the RimWorld 1.7 Android port (Waylith engine), plus the offline harnesses that prove them.
**Патчи сенсорного ввода для андроид-порта RimWorld 1.7 (движок Waylith) и стенды, которые их доказывают.**


---
## English

### What this is

AgentTouchFix repairs the places where the Android port of RimWorld fights its own interface: developer tools that never fire on a tap, a pointer that stays held after a pinch, checkboxes that snap back on their own, IME text that vanishes, keys that stay pressed after the app loses focus, blank build-menu icons.

Nothing in the shipped game is edited. No DLL is recompiled, patched on disk, or redistributed: every fix is a runtime Harmony patch, registered by name, and each one fails soft — a missing target costs one log line, and the remaining patches keep working. On desktop RimWorld the mod is inert.

| Item | Value |
|---|---|
| Mod / folder | `AgentTouchFix` (`Mods/AgentTouchFix`) |
| packageId | `sleepsheep.waylith.agenttouchfix` |
| Target | RimWorld 1.7, Android port `com.ports1de.waylith` (requires PortUI / RwHost) |
| Metadata version | `1.25.0` (`mod/About.xml`) |
| Build | .NET SDK 10, `dotnet build -c Release` |

### Install

Unpack `AgentTouchFix.zip` into `Mods/` so that it reads `AgentTouchFix/About.xml` and `AgentTouchFix/Assemblies/AgentTouchFix.dll`, enable it, restart. No prerequisites: Harmony 3 ships with the game.

### What it fixes

1. **Developer tools respond to touch** — the tapped cell is pinned for the armed tool, long press disarms it (the touch equivalent of the right button), and guards stop double firing and selection sticking.
2. **The pointer no longer sticks after a two-finger gesture** — gesture state and camera accumulators are reset, the remaining finger is re-armed as a pan or pinch, and leftover zoom is cleared.
3. **Silent by default** — nothing reaches the in-game console, so no error dialog; the log goes to `files/game/agenttouchfix.log` (1 MB rotation) and is mirrored to `/sdcard/Download/agenttouchfix.log` for shell access.
4. **Snapping only when the tap really aimed** — inside the footprint, or within 16 dp and never more than half a cell; empty ground stays empty; a single selection is used when nothing is under the finger.
5. **Tooltips release with the finger** — the virtual cursor is parked off screen on release, with suppression as a second line of defence; a deliberate half-second hold still shows the description.
6. **Double-tapping a building selects all of that kind on screen** — the second tap within 400 ms is handled by the mod, exactly as a desktop double click.
7. **IME text is no longer dropped** — when the exact field match fails, a single answer from the same window is accepted; this is what made Chinese input look broken.
8. **Input is released on focus loss, pause and surface recreation** — mouse buttons and keys, so WASD and Shift stop dragging the pawn around.
9. **Lifting one button no longer releases the others** — only the button that actually went up, which also removes phantom clicks.
10. **A tap on empty ground no longer jumps to the nearest entity** — `exact` mode skips the port's 28.8 px radius search.
11. **Read-only texture counters** — decode, down-shift, fallback, eviction and residency moves are counted for evidence, changing no behaviour.
12. **In-use textures are kept out of the eviction sweep** — `grace` spares small textures and anything used in the last 15 seconds; cold large textures are still evicted.
13. **Checkboxes stop snapping back** — the port delivers one tap as press + release + a phantom second press; the phantom one within 90 ms and 24 px is swallowed, a genuine second tap still goes through.

### Switches

All live in `files/game/`, are plain text, and are read once at startup — a change needs a restart.

| File | Values | Default | Effect |
|---|---|---|---|
| `agenttouchfix.snap` | `auto` / `always` / `off` | `auto` | how a tool tap snaps |
| `agenttouchfix.tips` | `park` / `suppress` / `off` | `park` | how tooltips are released |
| `agenttouchfix.pick` | `port` / `exact` | `port` | whether an empty-ground tap searches neighbours |
| `agenttouchfix.texkeep` | `grace` / `on` / `off` | `grace` | how much eviction is held back |
| `agenttouchfix.texsmall` | bytes, `0` disables | `1048576` | "small texture" threshold |
| `agenttouchfix.texgrace` | frames, 60–3600 | `900` | "recently used" window |
| `agenttouchfix.diag` | file present | absent | verbose diagnostics, console mirroring |
| `agenttouchfix.notoggle` | file present | absent | disables fix 13 (also `AGENTTOUCHFIX_NOTOGGLE=1`) |

### Repository layout

```
mod/            the mod itself (About.xml + Source/)
devzh/          second mod: Dev Mode Chinese, 227 labels
docs/           loading-chain facts, unique weapon icons, DDS census
BUILD.md        build notes and version record (v5 -> v41)
dlls/           compile-time game assemblies (never shipped with the mod)
tests/          Harmony binding probes, run before the build
defgraphic/     decompiled assembly and the def -> graphic findings
host/ res/ flow/ flowb/ iconexec/ mat/   assertions over the real binaries and real code
pipe/ pipe_cpu/ vk/                      the icon pipeline at pixel level (software Vulkan / CPU)
atlasfix/ extfb/ ddsfix/ ddsalt/         single-question probes for textures, atlases, DDS
ci/             a headless host that runs the real port on plain Linux
.github/        43 workflows, one per question
```

### Documentation

- `docs/LOADING-FACTS.md` — settled facts about mod loading, so they are not re-derived
- `docs/UNIQUE-WEAPON-ICON.md` — the unique-weapon icon chain and its known exclusions
- `docs/DDS-UNIQUE-WEAPONS.md` — census of all 128 textures; the BC5 mask assumption disproved
- `BUILD.md` — per-version patch list, verification method and known risks

### Limits

With a build or designator tool active, a developer-tool tap does nothing — press Escape first. Taps outside the map are ignored. The mod pins the "mouse cell", not the full map position. Measurement tools, classic touch controls and sequences of three or more fingers are not handled. The native mouse buffer has a single slot and can collapse a press/release pair before managed code sees it.

### License

There is no LICENSE file yet. Until the author states otherwise, treat the repository as all rights reserved.

---
<details>
<summary>中文</summary>

## 中文

### 这是什么

AgentTouchFix 修的是 RimWorld 安卓移植版里"触屏和游戏界面逻辑互相打架"的地方：开发者工具点了没反应、双指手势后指针卡死、复选框自己弹回去、输入法打的字消失、切出游戏后按键一直按着、建造菜单图标空白。

游戏本体一个文件都不改：不重编译、不落盘打补丁、不分发任何 DLL。全部是运行时 Harmony 补丁，按名字注册，失败就软着陆——只往日志写一行，其余补丁继续工作。桌面版上完全惰性。

| 项目 | 值 |
|---|---|
| 模组名 / 目录 | `AgentTouchFix`（`Mods/AgentTouchFix`） |
| packageId | `sleepsheep.waylith.agenttouchfix` |
| 目标 | RimWorld 1.7，安卓移植版 `com.ports1de.waylith`（需 PortUI / RwHost 存在） |
| 元数据版本 | `1.25.0`（`mod/About.xml`） |
| 构建 | .NET SDK 10，`dotnet build -c Release` |

### 安装

把发布包 `AgentTouchFix.zip` 解到 `Mods/`，确认结构为 `AgentTouchFix/About.xml` 与 `AgentTouchFix/Assemblies/AgentTouchFix.dll`，在模组列表里启用，重启游戏。不需要额外前置，Harmony 3 由游戏自带。

### 修复内容

1. **开发者工具可用触控**——把手指点的格钉给已上膛的工具，长按卸下工具（等于鼠标右键），防止重复触发与选中粘住。
2. **双指手势后指针不再卡死**——重置手势状态与相机累积量，剩下的手指重新挂成拖动或捏合，顺手清掉残留缩放。
3. **默认静默**——不写游戏控制台，因此不会弹错误对话框；日志落在 `files/game/agenttouchfix.log`（1 MB 轮转），并额外镜像一份到 `/sdcard/Download/agenttouchfix.log` 方便用 Termux 直接看。
4. **命中才吸附**——必须点进实体轮廓，或屏幕位置 16 dp 内且不超过半格；空地点空；只有一个选中对象时改用它。
5. **提示框随手指离开**——松手后把虚拟光标推出屏幕，必要时再叠加一层抑制；按住半秒仍可看说明。
6. **双击建筑选中全屏同类**——400 ms 内的第二次点在模组内处理，等价于桌面双击。
7. **输入法文本不再丢**——精确匹配失败时接受同窗口的单次回应，中文输入的重灾区就此解决。
8. **失焦 / 暂停 / 重建画面时释放输入**——鼠标键与按键一并释放，WASD、Shift 不会卡住把小人拖走。
9. **抬一个键不再连带释放其它**——只释放真正抬起的那一个，顺带消掉幽灵点击。
10. **点空地不再跳到最近实体**——`exact` 模式跳过移植层那圈 28.8 px 半径搜索。
11. **只读纹理计数器**——数解码、降级、回退、逐出、驻留搬迁，为灰块 / 闪烁 / 错乱纹理取证，不改任何行为。
12. **在用纹理不被自动逐出**——`grace` 模式放过小纹理与近 15 秒内用过的纹理，冷的大纹理照旧逐出。
13. **复选框不再自己弹回**——移植层一次点击会送出"按下 + 抬起 + 又一次按下"，第二次按下把值弹回去；模组吞掉 90 ms / 24 px 内的幽灵那一下，真正的第二次点击照常生效。

### 开关

全部放在 `files/game/`，纯文本，启动时读一次，改了要重启。

| 文件 | 取值 | 默认 | 作用 |
|---|---|---|---|
| `agenttouchfix.snap` | `auto` / `always` / `off` | `auto` | 工具点击如何吸附 |
| `agenttouchfix.tips` | `park` / `suppress` / `off` | `park` | 提示框释放方式 |
| `agenttouchfix.pick` | `port` / `exact` | `port` | 点空地是否搜索周围格子 |
| `agenttouchfix.texkeep` | `grace` / `on` / `off` | `grace` | 自动逐出拦住多少 |
| `agenttouchfix.texsmall` | 字节，`0` 关闭规则 | `1048576` | "小纹理"阈值 |
| `agenttouchfix.texgrace` | 帧，60–3600 | `900` | "最近用过"窗口 |
| `agenttouchfix.diag` | 文件存在 | 不存在 | 详细诊断并镜像到控制台 |
| `agenttouchfix.notoggle` | 文件存在 | 不存在 | 关闭第 13 项（也可用环境变量 `AGENTTOUCHFIX_NOTOGGLE=1`） |

### 仓库结构

```
mod/            AgentTouchFix 本体（About.xml + Source/）
devzh/          第二个模组：开发者模式汉化（227 条标签）
docs/           加载链事实、独特武器图标、DDS 普查
BUILD.md        构建与版本记录（v5 → v41）
dlls/           编译期引用的游戏程序集（不随模组分发）
tests/          Harmony 绑定探针，构建前先跑
defgraphic/     反编译程序集与"定义 → 图形"解析层实测
host/ res/ flow/ flowb/ iconexec/ mat/   针对真实二进制与真实代码的断言
pipe/ pipe_cpu/ vk/                     图标管线的像素级验证（软件 Vulkan / CPU）
atlasfix/ extfb/ ddsfix/ ddsalt/        纹理、图集、DDS 格式的单项验证
ci/             在普通 Linux 上跑真实移植版的无头宿主
.github/        43 条工作流，每个问题一条
```

### 文档

- `docs/LOADING-FACTS.md`——模组加载的既定事实，避免重复推导
- `docs/UNIQUE-WEAPON-ICON.md`——独特武器图标链路与已知排除项
- `docs/DDS-UNIQUE-WEAPONS.md`——128 张纹理全量普查，推翻 BC5 掩码假设
- `BUILD.md`——每一版的补丁清单、验证方式与已知风险

### 边界

有设计器 / 建造工具激活时，开发者工具那一下点不动，先按 Esc。地图外点击无操作。模组钉住"鼠标所在格"，不钉完整地图坐标。测量工具、经典触控模式、三指以上手势不处理。原生鼠标缓冲只有单槽，可能在托管代码之前就把按下与抬起折叠。

### 许可

仓库目前没有 LICENSE 文件。在作者明确授权之前，请视为保留所有权利。

---
</details>

<details>
<summary>Русский</summary>

## Русский

### Что это

AgentTouchFix чинит места, где андроид-порт RimWorld спорит со своим же интерфейсом: инструменты разработчика, которые не срабатывают по тапу; указатель, застревающий после «щепотки»; галочки, которые сами отскакивают назад; текст из клавиатуры, который пропадает; клавиши, остающиеся нажатыми после потери фокуса; пустые иконки в меню строительства.

Ни один файл игры не правится. Ни одна DLL не перекомпилируется, не патчится на диске и не распространяется: все исправления — рантайм-патчи Harmony, зарегистрированные по имени, и каждый падает мягко: отсутствующая цель стоит одной строки в логе, остальные патчи работают. На десктопной версии мод инертен.

| Параметр | Значение |
|---|---|
| Мод / папка | `AgentTouchFix` (`Mods/AgentTouchFix`) |
| packageId | `sleepsheep.waylith.agenttouchfix` |
| Цель | RimWorld 1.7, андроид-порт `com.ports1de.waylith` (нужны PortUI / RwHost) |
| Версия в метаданных | `1.25.0` (`mod/About.xml`) |
| Сборка | .NET SDK 10, `dotnet build -c Release` |

### Установка

Распакуйте `AgentTouchFix.zip` в `Mods/` так, чтобы получилось `AgentTouchFix/About.xml` и `AgentTouchFix/Assemblies/AgentTouchFix.dll`, включите мод и перезапустите игру. Ничего дополнительно не нужно: Harmony 3 идёт вместе с игрой.

### Что исправлено

1. **Инструменты разработчика работают по касанию** — ячейка под пальцем закрепляется за заряженным инструментом, долгое нажатие снимает его (аналог правой кнопки), защита не даёт выстрелить дважды и не даёт выделению залипнуть.
2. **Указатель не застревает после жеста двумя пальцами** — состояние жеста и накопители камеры сбрасываются, оставшийся палец снова включается как панорамирование или «щепотка», остаточный зум убирается.
3. **По умолчанию тишина** — в консоль игры ничего не пишется, окна ошибок нет; лог идёт в `files/game/agenttouchfix.log` (ротация 1 МБ) и дублируется в `/sdcard/Download/agenttouchfix.log` для доступа из оболочки.
4. **Привязка только при реальном попадании** — внутрь контура объекта либо в пределах 16 dp и никогда дальше половины клетки; пустая земля остаётся пустой; при единственном выделении используется оно.
5. **Подсказки отпускают палец** — виртуальный курсор уводится за экран, подавление работает как второй рубеж; удержание в полсекунды по-прежнему показывает описание.
6. **Двойной тап по постройке выделяет все такие на экране** — второй тап в пределах 400 мс обрабатывает мод, как двойной клик на десктопе.
7. **Текст из клавиатуры не теряется** — если точное совпадение поля не найдено, принимается единственный ответ из того же окна; именно из-за этого ломался ввод на китайском.
8. **Ввод освобождается при потере фокуса, паузе и пересоздании поверхности** — кнопки мыши и клавиши, поэтому WASD и Shift больше не уводят пешку.
9. **Отпускание одной кнопки не отпускает остальные** — только та, что действительно поднялась; заодно исчезают фантомные клики.
10. **Тап по пустой земле не прыгает на ближайший объект** — режим `exact` пропускает поиск по радиусу 28,8 px.
11. **Счётчики текстур только для чтения** — декодирование, понижение мипов, откаты, вытеснение и перемещения резидентности считаются как доказательства и ничего не меняют.
12. **Используемые текстуры не попадают под вытеснение** — `grace` щадит мелкие текстуры и всё, что использовалось последние 15 секунд; холодные крупные вытесняются как раньше.
13. **Галочки больше не отскакивают** — порт отдаёт один тап как нажатие, отпускание и фантомное второе нажатие; фантом в пределах 90 мс и 24 px проглатывается, настоящее второе нажатие проходит.
14. **Иконки в меню строительства не пустеют** — поле `uiIcon` восстанавливается в момент отрисовки, а материал `CutoutComplexUI`, который молча выбрасывает всю плитку, отключается в пользу обычного текстурного пути.

### Переключатели

Все лежат в `files/game/`, это обычный текст, читаются один раз при запуске — изменение требует перезапуска.

| Файл | Значения | По умолчанию | Действие |
|---|---|---|---|
| `agenttouchfix.snap` | `auto` / `always` / `off` | `auto` | как тап привязывается к объекту |
| `agenttouchfix.tips` | `park` / `suppress` / `off` | `park` | как отпускаются подсказки |
| `agenttouchfix.pick` | `port` / `exact` | `port` | ищет ли тап по пустой земле соседей |
| `agenttouchfix.texkeep` | `grace` / `on` / `off` | `grace` | насколько сдерживается вытеснение |
| `agenttouchfix.texsmall` | байты, `0` отключает | `1048576` | порог «мелкой текстуры» |
| `agenttouchfix.texgrace` | кадры, 60–3600 | `900` | окно «недавно использовалась» |
| `agenttouchfix.diag` | файл существует | нет | подробная диагностика и дублирование в консоль |
| `agenttouchfix.notoggle` | файл существует | нет | отключает исправление 13 (или `AGENTTOUCHFIX_NOTOGGLE=1`) |

### Структура репозитория

```
mod/            сам мод (About.xml + Source/)
devzh/          второй мод: китайские подписи режима разработчика, 227 строк
docs/           факты о загрузке, иконки уникального оружия, перепись DDS
BUILD.md        заметки о сборке и история версий (v5 -> v41)
dlls/           сборки игры для компиляции (с модом не поставляются)
tests/          зонды привязки Harmony, запускаются до сборки
defgraphic/     декомпилированная сборка и разбор «деф -> графика»
host/ res/ flow/ flowb/ iconexec/ mat/   проверки по настоящим бинарникам и коду
pipe/ pipe_cpu/ vk/                      иконочный конвейер на уровне пикселей
atlasfix/ extfb/ ddsfix/ ddsalt/         зонды по текстурам, атласам и DDS
ci/             безголовый хост, запускающий настоящий порт на Linux
.github/        43 workflow, по одному на вопрос
```

### Документация

- `docs/LOADING-FACTS.md` — установленные факты о загрузке модов, чтобы их не выводили заново
- `docs/UNIQUE-WEAPON-ICON.md` — цепочка иконки уникального оружия и известные исключения
- `docs/DDS-UNIQUE-WEAPONS.md` — перепись всех 128 текстур; предположение о BC5-маске опровергнуто
- `BUILD.md` — список патчей по версиям, способ проверки и известные риски

### Ограничения

Если активен инструмент постройки или десигнатор, тап инструмента разработчика не сработает — сначала Escape. Тапы вне карты игнорируются. Мод закрепляет «ячейку под мышью», а не полную позицию на карте. Инструменты измерения, классическое сенсорное управление и последовательности из трёх и более пальцев не обрабатываются. Нативный буфер мыши имеет один слот и может схлопнуть пару нажатие/отпускание раньше управляемого кода.

### Лицензия

Файла LICENSE в репозитории пока нет. До явного разрешения автора считайте, что все права сохранены.

</details>
