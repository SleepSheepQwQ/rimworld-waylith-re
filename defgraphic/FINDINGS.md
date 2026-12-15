# Def → Graphic 解析层：代码路径与实测

输入版本：`dlls/Assembly-CSharp.dll`，sha256 前缀 `d364a29b43357292`；游戏日志自报 `RimWorld 1.7.4990 rev1069`，Waylith 构建 `1.7.9795.32073`。
反编译参考：`defgraphic/src/Assembly-CSharp.decompiled.cs`（ilspycmd 11.2.0，27 MB 单文件；以下行号均指此文件）。
运行 id：`DG-SCAN-01`…`DG-SCAN-05`；没有启动游戏、没有在设备上跑测试。

## 0. 链路（只列真正参与解析的调用）

```
ThingDef.PostLoad                          :53075
  LongEventHandler.ExecuteWhenFinished     :53080   (A) 每个 def 一个回调
    shaderType == null -> Cutout            :53083
    ContentFinderRequester = this           :53086
    graphic = graphicData.Graphic           :53089
      GraphicData.Graphic                   :39230 (cachedGraphic==null -> Init)
        GraphicData.Init                    :39288
          graphicClass==null -> null        :39291
          shader = shaderType.Shader        :39297
          GraphicDatabase.Get(... this, shaderParameters, maskPath) :39309
            GraphicDatabase.Get             :173048 (catch -> BadGraphic :173062-173064)
            GetInner<T>                     :173067
              Graphic_Single.Init           :175661
                ContentFinder.Get(req.path) :175669
                mask lookup (path+"_m" or maskPath) :175675
                MaterialPool.MatFrom        :160203 (null tex -> BadMat :160209-160213)
              Graphic_Multi.Init            :174953
                Get(path+"_north") ...      :174962
                all null -> mats = BadMat   :174988-174993
  base.PostLoad -> BuildableDef.PostLoad    :37456
    (B) uiIconPath non-empty -> ContentFinder.Get(uiIconPath) :37460-37464
        else ResolveIcon                    :37466
          material = graphic.ExtractInnerGraphicFor(null).MatAt(defaultPlacingRot) :37500
          TryGetUIShader(material.shader) -> uiIconMaterial :37502-37508
          uiIcon = material.mainTexture     :37509
```

运行期：

```
Thing.DefaultGraphic                        :178542
  if graphicInt == null: graphicData.GraphicColoredFor(this) :178552
GraphicData.GraphicColoredFor               :39349
  t.DrawColor == Graphic.Color? -> Graphic  :39351
  else Graphic.GetColoredVersion(...)        :39356
Thing.Graphic                               :178558
  StyleDef?.Graphic != null -> styleGraphicInt :178564-178583
  else DefaultGraphic
Widgets.GetIconFor(ThingDef)                :216337 (uiIcon / uiIconMaterial)
Widgets.GetIconFor(Thing)                   :216382 (thing.Graphic, instance)
Widgets.ThingIcon(Rect, ThingDef)           :216291 (uiIcon==null/BadTex -> return :216293)
Widgets.ThingIcon(Rect, Thing)              :216243 (material3.mainTexture, no def fallback)
```

## 1. 最短结论

### A. 「def 的图取不到」路径 1（本移植上大面积命中，68 个 def）
`BuildableDef.PostLoad` 对 `uiIconPath` 为空的 def 走 `ResolveIcon()`；`ResolveIcon` 只要
`ShaderDatabase.TryGetUIShader(material.shader)` 成功就会构建 `uiIconMaterial`。Core 里只有
`CutoutComplex` 声明了 `uiShaderPath=CutoutComplexUI`（`ShaderTypes.xml:45-48`）。因此：

```
uiIconPath == null  且  shaderType == CutoutComplex
  => uiIconMaterial = CutoutComplexUI 材质
  => Widgets.ThingIcon(Rect, ThingDef) 走 material 分支（:216300-:216322）
  => 本移植的 CutoutComplexUI 材质不可渲染，菜单图标空白
```

`DG-SCAN-04` 数出 68 个 concrete ThingDef 满足这个谓词；`DG-SCAN-05` 再次确认 68 个，其中 13 个是
`Gun_*_Unique`（全部 Odyssey 独特武器）。显式例子：

* `Bed` — `Data/Core/Defs/ThingDefs_Buildings/Buildings_Furniture.xml:202-213`，`shaderType=CutoutComplex`，无 `uiIconPath`。
* `NutrientPasteDispenser` — `.../Buildings_Production.xml:1716-1728`，`shaderType=CutoutComplex`，无 `uiIconPath`。
* `Gun_Revolver_Unique` — `Data/Odyssey/Defs/ThingDefs_Items/Weapons_Unique.xml:6-13`，`Graphic_Random` + `CutoutComplex`，无 `uiIconPath`。

对照：74 个 def 有 `uiIconPath`（Wall、门、炮塔等），`BuildableDef.PostLoad` 直接取纹理，完全绕过
`ResolveIcon` 和 `uiIconMaterial`，所以它们是“菜单正常”的那一组（`DG-SCAN-04` 输出）。
这也是 GlyphFix 的 `IconFieldFix` 只对 `CutoutComplexUI*` 材质做 `uiIconMaterial = null` 的原因：
`GlyphFix.cs:1159-1167`、`GlyphFix.cs:1594`；About 描述直接写了“blank build-menu icons through an
unrenderable CutoutComplexUI material”。

补充：`Widgets.ThingIcon(Rect, ThingDef)` 的前置判断只看 `uiIcon == null || uiIcon == BaseContent.BadTex`
（:216293）；本移植的 `mainTexture` 返回非 null 但无像素的壳，因此这个入口不会回退到 `def.graphic`。
`Widgets.CanDrawIconFor` 也只判 `uiIcon != null`（:216153），所以坏 `uiIcon` 在列表里仍被认为是可画的。

### B. 「def 的图取不到」路径 2（原版数据实锤）
`Mote_FoodBitMeat` 声明了 `texPath=Things/Mote/FoodBitMeat`，但六个资产包（`Assets.zip` +
`Data/*/Assets.zip`）里没有任何 `FoodBitMeat` 纹理，只有 `FoodBitVegetarian`。

* def：`Data/Core/Defs/Effects/Mote_Visual.xml:125-130`
* 使用：`Data/Core/Defs/Effects/Effecter_Ingest.xml:25`、`Effecter_Recipes.xml:15,46`
* 解析：`Graphic_Mote : Graphic_Single`（:174630），`Graphic_Single.Init` 在 :175669 调
  `ContentFinder.Get("Things/Mote/FoodBitMeat")` → null；`MaterialPool.MatFrom` 对 null mainTex
  返回 `BaseContent.BadMat`（:160209-160213），所以这个 def 的“图”是坏材质，不是缺失对象。
* 扫描：`DG-SCAN-05` 的 B 段；`out/focus.log:29-33`，`FoodBit* entries: ['Things/Mote/FoodBitVegetarian']`。

这不是解析器的分支错误，而是**解析器不报错、照常构建 BadMat**的典型窗口：def 存在、`graphic` 非 null、
mote 也能生成，只是每次吃/做肉食时画出坏纹理。`DG-SCAN-02` 也把 `Mote_FoodBitMeat` 标为 `missing`
（`out/scan2.log`），而 `Mote_FoodBitVegetarian` 正常。

同一次扫描还有两个 **case-only**：`MeleeWeapon_LongSword` 的 `.../LongSword` 对应资产 `Longsword.png`；
`Bullet_BoltActionRifle` 的 `.../Bullet_big` 对应 `Bullet_Big.psd`。本移植的 `ResourceFiles.ResolveCaseInsensitive`
大概率把它们救回来，故只当“声明不严谨”，不要据此写补丁（与双扩展名那一族一样，先在目标版本上量触发次数）。

### C. 「def 的图取不到」路径 3（mod/XML Patch 可触发，后果最重）
`GraphicData` 的 `graphicClass` **没有默认值**：字段声明只是 `public Type graphicClass;`（:39149），
`GraphicData` 没有 `LoadDataFromXmlCustom`，`XmlInheritance` 也不会替它补字段。于是：

```
<graphicData><texPath>...</texPath></graphicData>   (没有 <graphicClass>)
  -> XML 解析后 graphicClass == null
  -> GraphicData.Init: cachedGraphic = null; return        :39291-39294
  -> ThingDef.PostLoad: graphic = null                     :53089
     graphic.TryInsertIntoAtlas(...) -> NullReferenceException :53093
     (LongEventHandler 捕获并记录，这个 def 仍留在 DefDatabase 里)
  -> BuildableDef.ResolveIcon: graphic == null -> return   :37488-37491
     uiIcon 保持初始值 BaseContent.BadTex                   :37308
  -> 生成/绘制这个 def 的 Thing 时:
     Thing.DefaultGraphic -> graphicData.GraphicColoredFor(this) :178552
     GraphicColoredFor 里 Graphic.Color -> NullReferenceException :39351
```

`DG-SCAN-05` 的 C 段用最小 fixture 验证了数据形状（`graphicClass=None`），fixture 在
`defgraphic/fixtures/missing_graphicclass.xml`。这不是原版现有 def 的问题（`DG-SCAN-01` 扫描 1811 个
concrete ThingDef，只有 1 个 abstract 节点没有 class），而是 mod/补丁的常见写法：

* 新 def 的 `<graphicData>` 忘记 `<graphicClass>`；
* 子 def 用 `<graphicData Inherit="false">` 只写 `texPath`（`XmlInheritance.RecursiveNodeCopyOverwriteElements`
  在 :164302-164315 清空父节点所有子元素）；
* `PatchOperationAdd` 在已有 `<graphicData>` 旁边再加一个（`PatchOperationAdd` 只 append 子节点，:113084-113110；
  `CheckForDuplicateNodes` 只记录 `Duplicate XML node name graphicData`，不修，:164419-164430），
  或者 `PatchOperationReplace` 换进来的 `<graphicData>` 所在的 def 没有可继承 class 的父节点。

这条路径与“空纹理”不同：`graphic` 是 null，不是 BadMat；`Thing` 一旦进入绘制就 NRE，`uiIcon` 只会是 BadTex。

## 2. 缓存键：父任务猜的“缺字段”不成立，真正的问题是引用与失效

`GraphicRequest`（:172865）的 `GetHashCode`（:172922）和 `Equals`（:172948）都包含：

```
graphicClass, path, texture, maskPath, shader, drawSize, color, colorTwo,
graphicData, renderQueue, shaderParameters
```

所以 `maskPath`/`colorTwo`/`shaderParameters` **没有缺**。`shaderParameters` 和 `graphicData` 是
**引用比较**（`List<T>`/`GraphicData` 都没有重写值相等），后果是：

* 两个 def 各自 `new GraphicData()`，即使视觉字段完全一样，也**不会**共用 Graphic（不同引用＝不同键）；
* 只有两个 def 真的共享同一个 `GraphicData` 对象时才会共用。原版确实有一处：
  `ThingDefGenerator_Buildings.NewBlueprintDef_Thing` 在 `isInstallBlueprint && normalBlueprint != null`
  时执行 `thingDef.graphicData = normalBlueprint.graphicData;`（:391594），install blueprint 与普通 blueprint
  共享同一个 GraphicData/缓存 Graphic。视觉上相同，所以平时看不出来；一旦运行期改其中一个的字段，两个一起变。
* `GraphicData.Graphic` 只在 `cachedGraphic == null` 时调 `Init`（:39230-39238）。`texPath`/`maskPath`/`shaderParameters`
  都是 public 字段；运行期直接改字段不会清 `cachedGraphic`，`ThingDef.graphic`/`uiIcon` 也不会重算。
  只有 `GraphicData.CopyFrom` 会把 `cachedGraphic = null`（:39284）。
* `GraphicDatabase.Clear` 只清 `allGraphics`（:173083）；不清每个 def 的 `ThingDef.graphic`/`uiIcon`，
  也不清 `GraphicData.cachedGraphic`。热重载/`Clear` 后旧 def 仍握着旧 Graphic。

另外：`GetHashCode` 在 `path == null` 时会**改写** `path = BaseContent.BadTexPath`（:172924-172927）。
texture-based request 的 `Graphic.path` 会变成 BadTexPath；之后 `GetColoredVersion` 用这个 path 去查
`BaseContent/BadTexture`，而不是原 texture。当前原版没有走 texture-based `GraphicDatabase.Get` 的 def，
但 mod 走 `GraphicDatabase.Get(Type, Texture2D, ...)` 时会中。

**结论**：不要补 `maskPath`/`colorTwo`/`shaderParameters` 进缓存键；要做的是在运行期改 `GraphicData`
字段后显式 `cachedGraphic = null` 并重建 `ThingDef.graphic`/`uiIcon`（或避免共享 GraphicData）。

## 3. 染色克隆、Style、图标/实例的窗口

### 3.1 非 Multi 的 `GetColoredVersion` 会丢 `maskPath`
`Graphic_Multi.GetColoredVersion` 传了 `maskPath`（:175092）；其余都没有：

* `Graphic_Single` :175684
* `Graphic_Random` :175345
* `Graphic_StackCount` :175769
* `Graphic_Indexed` :174154
* `Graphic_Appearances` :173457

`GraphicData.GraphicColoredFor` 在 `t.DrawColor` 与 `Graphic.Color` 不同时走 clone（:39351-39357）。
所以一个声明了 `<maskPath>` 的 `Graphic_Single`/`Graphic_Random`/`Graphic_StackCount`/`Graphic_Indexed`/
`Graphic_Appearances`，一旦被 `CompColorable`、`CompUniqueWeapon.ForceColor`、stuff color 或任何
`DrawColor` override 染色，克隆会退回 `path + "_m"`（`Graphic_Single.Init` :175675），而不是显式 mask。
按本项目 `20-mask-textures-and-content-keys.md` 的结论：**缺 mask 不是空白，是不染色/原色**；
所以这条的症状是“有图但颜色不对/枪管不蓝”，不是“图取不到”。原版现有 `maskPath` 只在 Pawn/Mechanoid
的 `bodyGraphicData`（Multi）和 Nociosphere 的 Multi 图形上，故当前不命中；mod 的 Single+mask 会命中。

`Graphic_Appearances.Init` 还额外把子图的 `data`、`colorTwo`、`shaderParameters`、`maskPath` 全丢了
（`GraphicDatabase.Get<Graphic_Single>(text + "/" + texture2D.name, req.shader, drawSize, color)`，:173438）。
Wall/Fence 没这些字段，所以当前不表现为坏图；mod 的 appearance shader 需要参数时会静默失效。

### 3.2 `ThingStyleDef` 的静默回退
`ThingStyleDef.PostLoad`（:54106）在 `graphicData == null` 时直接 `return`（:54108），所以一个只有
`uiIconPath`、没有 `graphicData` 的 style **永远不会执行 `ResolveUIIcon`**，`styleDef.UIIcon == null`，
`Widgets.GetIconFor(Thing)` 回落到基础 def 的图标/图形。若 `graphicData` 存在但 `GraphicData.Graphic`
返回 `BadGraphic`，`PostLoad` 会把 `graphic = null`（:54126-54128），`Thing.Graphic` 同样回落到
`DefaultGraphic`（:178564-178583）。原版 126 个 ThingStyleDef 都有 graphicData，且 34 个无 class 的
Ideology style 都从 `IdeoTableStyleBase`/`IdeoColumnStyleBase`/`WallLampStyleBase` 继承了 class
（`ThingStyleDefs.xml:6-33`），所以当前没有原版 style 中招；这是 mod/补丁路径。

### 3.3 def.uiIcon 与实例图的结构性差异
* `BuildableDef.ResolveIcon` 用 `ExtractInnerGraphicFor(null)`（:37500）：
  - `Graphic_Random.SubGraphicFor(null)` → `subGraphics[0]`（:175379-175386）
  - `Graphic_StackCount.MatSingle` → `subGraphics[last]`（:175762）
  - `Graphic_MealVariants` 的 `SubGraphicFor(null)` → `SubGraphicTypeIndex(null)=0` + offset 0 = `subGraphics[0]`（:174581-174610）
* 实例图标 `Widgets.GetIconFor(Thing)` 用 `ExtractInnerGraphicFor(thing)`（:216497-216501）：
  - `Graphic_Random` → `thing.OverrideGraphicIndex ?? thing.thingIDNumber`（:175379-175386）
  - `Graphic_StackCount` → 按 `thing.stackCount`/`stackLimit` 选档（:175774-175800）
  - `Graphic_MealVariants` → 按 food kind + stack 选档（:174581-174610）

因此 `def.uiIcon`（建造菜单/列表）与实例图标不是同一张图：Random def 固定第 0 个变体，实例按 ID；
StackCount def 默认 `uiIconForStackCount=-1` 时图标取满堆，单个物品取单件；MealVariants def 取第 0 个，
实例按肉/素/堆叠取。原版命中面：239 个 `Graphic_Random`、154 个 `Graphic_StackCount`、5 个
`Graphic_MealVariants`（`DG-SCAN-05` E 段）。这不是“取不到”，而是“取到的不是实例那一张”。

染色再叠一层：`CompUniqueWeapon.ForceColor`（:649857-649860）→ `ThingWithComps.DrawColor`
（:182525-182545）→ `GraphicData.GraphicColoredFor`（:39349）给实例生成染色克隆；`def.uiIcon` 在
`BuildableDef.PostLoad` 时已固定为未染色图（:37509）。所以独特武器的菜单图标/物品图标与地图上的
染色实例必然不同；`CompColorable` 同理（:169027-169035、:169104）。
`Graphic_RandomRotated` 的构造函数只复制 `subGraphic/maxAngle/drawSize`（:175447-175452），不复制
`color`/`colorTwo`/`data`，使外层 `Graphic.Color` 恒为白；对 `onGroundRandomRotateAngle>0.01` 的 def
（所有武器继承 `BaseWeapons.xml:32` 的 35°）染色判断会一直走 clone，属于同一族的额外窗口。

## 4. 参数丢失（解析结果与预期不符，不是取不到）

`GraphicData.CopyFrom`（:39250-39286）复制很多字段，但**不复制 `shaderParameters`**。
调用方包括 `AlternateGraphic.GetGraphic/GetSwimmingGraphic/...`（:47274-47342）和
`ThingStyleDef.PostLoad` 的 `blueprintGraphicData.CopyFrom(graphicData)`（:54117）。
更直接的还有 `Plant.PostLoadSpecial`（:397700-397755）：它为 `leaflessGraphic`、`immatureGraphic`、
`pollutedGraphic`、`leaflessImmatureGraphic`、`snowOverlayGraphic` 等调用
`GraphicDatabase.Get(parentDef.graphicData.graphicClass, path, parentDef.graphic.Shader, drawSize, color, colorTwo)`
——**没有 `data`，也没有 `shaderParameters`**（:397708、:397715、:397722、:397729、:397736、:397743）。

原版活例：`DeciduousTreeBase`（`Data/Core/Defs/ThingDefs_Plants/Plants_Bases.xml:131-139`）带
`_FallColorSource`/`_FallColorDestination`/`_FallTransitionRange`/`_FallBehaviorEnabled`；7 个落叶树
（`Plant_TreeOak/Poplar/Birch/Teak/Willow/Cypress/Maple`）既继承这些参数，又有 `leaflessGraphicPath`/
`immatureGraphicPath`（`DG-SCAN-05` D 段）。主图 `GraphicData.Init` 会把 `shaderParameters` 传给
`MaterialRequest`（:39309、:175673），但这些季节/幼树变体不会，于是 shader 拿不到 fall 参数。
这不是“图取不到”，而是解析结果与主图不一致；如果只看图标会完全看不出来。

## 5. 已验证为“不该修”的假设

* **双扩展名/内容键**：本项目 `references/20-mask-textures-and-content-keys.md` 已有实测（反射跑
  `Graphic_Collection.<Init>b__6_0`，`kept=5, filtered=5`），打包内容的 `Texture2D.name` 是干净的；
  `ContentFinder` 扩展名回退、collection mask 剔除都是 no-op。不要在 def 层据此写补丁。
* **缺 mask 导致空白**：本移植的 `CutoutComplex` 在 mask 为空时绑定 1×1 全零，输出主图原色，不是空白。
  空白要查主图/BadMat/图集/采样，不要查 mask。
* **`GraphicRequest` 缺 maskPath/colorTwo/shaderParameters**：三项都在键里（:172927-172955）。
* **case-only**：`LongSword`/`Bullet_big` 只是声明与资产大小写不一致；本移植有
  `ResourceFiles.ResolveCaseInsensitive`，先量再决定，不要当默认 bug。

## 6. 复现命令

```bash
cd ~/workspace/rimworld-waylith-re/defgraphic
python3 probe_graphic_resolution.py > out/scan1.log 2> out/scan1.err   # DG-SCAN-01
python3 probe_graphic_paths.py      > out/scan2.log 2> out/scan2.err   # DG-SCAN-02
python3 probe_asset_paths.py        > out/scan3.log 2> out/scan3.err   # DG-SCAN-03
python3 probe_uiicon_branch.py      > out/scan4.log 2> out/scan4.err   # DG-SCAN-04
python3 probe_focus.py              > out/focus.log 2> out/focus.err   # DG-SCAN-05
```

每个脚本只读 XML、`Assets.zip` 与反编译源码；不启动游戏、不碰 Unity/设备。
