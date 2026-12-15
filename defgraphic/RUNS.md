# Def→Graphic 分析运行记录

环境：Termux/Android，**未启动游戏、未运行测试套件、未在设备上做任何测试**。
输入 dll：`~/workspace/rimworld-waylith-re/dlls/Assembly-CSharp.dll`
sha256 前缀：`d364a29b433572926f9954833e765dfa`
反编译：`ilspycmd -o defgraphic/src dlls/Assembly-CSharp.dll`
反编译文件：`defgraphic/src/Assembly-CSharp.decompiled.cs`（27 MB）

| run id | command | output | 用途 |
|---|---|---|---|
| DG-SCAN-01 | `python3 probe_graphic_resolution.py` | `out/scan1.log` | 1811 个 concrete ThingDef 的 graphicClass/texPath；原版无 concrete 缺 class |
| DG-SCAN-02 | `python3 probe_graphic_paths.py` | `out/scan2.log` | Graphic_Single/Multi/Random 主路径；`Mote_FoodBitMeat` missing；2 个 case-only |
| DG-SCAN-03 | `python3 probe_asset_paths.py` | `out/scan3.log` | 3501 个 XML path 字段；`uiIconPath` 129 个全部 exact；wornGraphics 全部 exact |
| DG-SCAN-04 | `python3 probe_uiicon_branch.py` | `out/scan4.log` | 68 个 no-uiIconPath + CutoutComplex；74 个 uiIconPath 直取 |
| DG-SCAN-05 | `python3 probe_focus.py` | `out/focus.log` | 68/13 unique；3 个 primary missing；fixture；7 棵落叶树 |

`Assembly-CSharp.dll` 的构建版本：游戏日志 `RimWorld 1.7.4990 rev1069`；Waylith `1.7.9795.32073`（见 `iconexec/README.md` 与 `mc/modcheck-44666615207/a.log`）。

设备/CI 侧的先验观测（本次**没有重跑**，只引用已有产物）：

* `mc/modcheck-44666615207/a.log`：headless 无内容时 `Collection cannot init: No textures found at path ...`，以及
  `Graphic_Single/Multi.TryInsertIntoAtlas` / `BuildableDef.ResolveIcon` 的 NRE 栈；用于说明“空内容 → BadMat/空图标”的行为，不作为手机端证据。
* `~/.hermes/skills/rimworld-modding/references/14-android-port-host-patches.md` §2.4.3：实测 3415/3415 `ThingDef.uiIcon`
  是非 null 空壳（`CpuData=null`、`levels=0`、`SourcePath=null`、`GpuResource=null`），菜单实际画 `uiIconMaterial`。
* 同文件 §2.4.6 / `16-offline-verification.md` §⑦：`CutoutComplexUI` 材质路径导致空白；GlyphFix 在绘制期
  `uiIconMaterial = null` 并可从 `graphic.path` 回填 `uiIcon`。
* `references/20-mask-textures-and-content-keys.md` §2：双扩展名/掩码过滤在打包内容上已被实测推翻，`kept=5, filtered=5`；
  扩展名回退与 collection mask 剔除是 no-op。
* `GlyphFix.cs`（`defgraphic/decomp/GlyphFix.cs`，从设备 `Mods/glyphfix/Assemblies/GlyphFix.dll` 反编译）：
  `IconPath.UsePlain` 判 `CutoutComplexUI` 前缀（:1594），`IconFieldFix` 在 `ThingIcon` 前缀中丢弃该材质
  （:1159-1167）并只在 `uiIcon` null/BadTex 时回填（:1226）。

## 产物清单

```
defgraphic/
  FINDINGS.md
  RUNS.md
  probe_graphic_resolution.py
  probe_graphic_paths.py
  probe_asset_paths.py
  probe_uiicon_branch.py
  probe_focus.py
  fixtures/missing_graphicclass.xml
  out/scan1.log ... scan4.log, focus.log, *.err
  decomp/GlyphFix.cs
  src/Assembly-CSharp.decompiled.cs
  ilspy.out / ilspy.err
```
