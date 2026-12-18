# UniqueWeapons DDS census — Data/Odyssey/Assets.zip

Measured from the installed container
`/data/data/com.ports1de.waylith/files/game/Data/Odyssey/Assets.zip`
(106,059,387 B, 2,561 entries; every entry zstd, zip method 93). Command budget ≤15 s, device
runtime untouched: the zip was copied out with `su -c cp` and parsed offline with Python's
`zipfile` + `struct`, then decoded with Pillow 12.3.0 for spot checks.

## 1. Census (all 128 entries under `Textures/Things/Item/Equipment/WeaponRanged/UniqueWeapons/`)

| property | albedo (64) | mask (64) |
|---|---|---|
| FourCC | `DX10` | `DX10` |
| DXGI format | **98 = BC7_UNORM** | **80 = BC4_UNORM** |
| `textures.info` format code | 25, `single_channel=0` | 26, `single_channel=1` |
| header | 148 B (128 + DDS_HEADER_DXT10), resourceDimension=3, arraySize=1 | same |
| size | 128 × 128 | 128 × 128 |
| mips | 8 (declared and present) | 8 (declared and present) |
| file bytes | 22,020 | 11,084 |
| payload bytes | 21,872 | 10,936 |
| payload vs 4×4-block chain | 16 B/block × (1024+256+64+16+4+1+1+1) = 21,872 ✓ | 8 B/block × same block counts = 10,936 ✓ |
| extension | `….png.dds` | `….png.dds` |
| Pillow decode | RGBA, real art, 12.2 % / 12.8 % / 21.4 % opaque (three samples) | mode **L** (one channel), mean luma 6.4–12.4 |

Format distribution: **BC7 (dxgi 98) 64/128 — BC4 (dxgi 80) 64/128. Nothing else.** No DXT1/DXT3/DXT5
FourCC, no BC5, no BC6H, no uncompressed RGBA, no `-premul`, no `.dds.split`.

Per-folder layout (13 folders = 13 `*_Unique` defs, 1:1):

| texPath (`Things/…/UniqueWeapons/…`) | variants | masks |
|---|---|---|
| AssaultRifle | UniqueAssaultRifleA…E | 5 |
| BeamRepeater | UniqueBeamRepeaterA…E | 5 |
| BoltActionRifle | UniqueBoltActionRifleA…D (**4**) | 4 |
| ChainShotgun | UniqueChainShotgunA…E | 5 |
| ChargeLance | UniqueChargeLanceA…E | 5 |
| ChargeRifle | UniqueChargeRifleA…E | 5 |
| GreatBow | UniqueGreatBowA…E | 5 |
| HeavySMG | UniqueHeavySMGA…E | 5 |
| HellcatRifle | UniqueHellcatRifleA…E | 5 |
| LMG | UniqueLMGA…E | 5 |
| Minigun | UniqueMinigunA…E | 5 |
| Revolver | UniqueRevolverA…E | 5 |
| SniperRifle | UniqueSniperRifleA…E | 5 |

Every albedo has exactly one `_m` sibling and every mask a base texture: 0 orphans either way.

## 2. `_m` is BC4, not BC5

BC5 would be 16 B/block like BC7 — a 128×128 8-mip BC5 file is 21,872 B of payload, i.e. 22,020 B on
disk, identical to the albedo. The masks are 11,084 B = 148 + 10,936, which is exactly the 8 B/block
BC4 chain. Three independent witnesses agree: the DXGI word (80), `textures.info` (`26 … 1`), and
Pillow decoding them to a single-channel `L` image. **The "BC5 双通道" premise in
`docs/UNIQUE-WEAPON-ICON.md` is wrong; a BC5 assumption leads to the wrong block size and the wrong
channel expansion.**

## 3. Does GlyphFix's `DdsFormatFix` cover these? No.

`DdsFormatFix.BuildIndex()` (`rimworld-waylith-icon-fix/mod/Source/DdsFormatFix.cs:552-585`) walks
`LoadedModManager.RunningModsListForReading`, takes `mod.rootDirInt`, and scans
`<root>/Textures/**/*.dds` **on the filesystem**; keys are the relative path minus `.dds`. Entries
inside `Data/<Official>/Assets.zip` never appear (the folder has no `Textures/` directory on disk —
`Data/Odyssey/` holds only `About/`, `Defs/`, `Languages/`, `Patches/`, `Assets.zip`), so
`_files` has no key for them and `TryRepair` computes `plan = 0` and leaves the loader's result alone
(`DdsFormatFix.cs:154-172`). The repair is also only reachable through CaseFix's postfix on
`ContentFinder<Texture2D>.Get`, i.e. lookups that actually go through `ContentFinder`.

So: `DdsFormatFix` is a **loose-mod-DDS** repair. Pack-channel DDS is out of its index by
construction, whatever the DXGI table says. (It would handle dxgi 80 correctly if it ever saw one:
its `DdsCodec` enum has Bc4/Bc5 and it probes native BC4/BC5 support.)

## 4. Decode outcome per path

* **Albedo, 64/64:** payload 21,872 = exact BC7 8-mip chain for 128×128. `ModDdsLoader`
  (`Assembly-CSharp` `ModDdsLoader.TryLoadDds` → `DdsPixelFormat.ToTextureFormat`, decompiled at
  `defgraphic/src/Assembly-CSharp.decompiled.cs:108904-108921`) maps FourCC `DX10` (808540228) to
  `TextureFormat.BC7` and then uses header offset 148 (`:108994`) — correct for these files. The
  bytes are real art, not a blank image.
* **Mask, 64/64:** same `DX10` FourCC, so the same code maps them to **BC7** and still skips 148 B,
  giving a 10,936 B payload for a texture declared BC7 128×128 with 8 mips, which needs 21,872 B —
  short by exactly half. `LoadRawTextureData` rejects it; `ModContentLoader.LoadItem` catches and
  stores `BaseContent.BadTex` (`Verse.ModContentLoader\`1.cs:139-146`). Reproduced from the asset
  side: patching the DXGI word of `UniqueRevolverA_m.png.dds` to 98 makes Pillow fail with
  `OSError: image file is truncated (8 bytes not processed)`.
  **Failing files = the 64 `_m` entries, e.g.
  `…/Revolver/UniqueRevolverA_m.png.dds`, `…/Revolver/UniqueRevolverB_m.png.dds`, … ,
  `…/SniperRifle/UniqueSniperRifleE_m.png.dds`** (all folders, 4 in BoltActionRifle, 5 each
  elsewhere). Reason is identical for all: BC4 payload decoded as BC7.
* **No asset is corrupt:** every one of the 128 payload lengths matches its true codec exactly, so
  there is no truncation, no bad magic, no zero-mip file in this container.

## 5. Pack keys vs `ContentFinder` — the double extension does not cancel

Entry: `Textures/…/UniqueWeapons/Revolver/UniqueRevolverC.png.dds`.
`ContentPack.TryGetEntryName(path, ".dds")` appends the suffix to the *requested* content-relative
path (`mc/ContentPack.cs:171-186`, shipped Waylith surface), so the request must be
`…/UniqueWeapons/Revolver/UniqueRevolverC.png` for the pack to find the entry.

Measured against the real container:

| request shape | pack lookup | hits |
|---|---|---|
| `<texPath>/UniqueRevolverC` (canonical `texPath + 变体字母`) | `…/UniqueRevolverC.dds` | **0 / 128** |
| `<texPath>/UniqueRevolverC.png` | `…/UniqueRevolverC.png.dds` | **128 / 128** |

Same asymmetry one layer up: `ModContentHolder.ReloadAll` strips `Textures/` and then **one**
extension (`Assembly-CSharp.decompiled.cs:109265-109273`, `Path.GetExtension("X.png.dds") == ".dds"`),
so a name arriving as `UniqueRevolverC.png.dds` registers as key `…/UniqueRevolverC.png`; a name
arriving as `UniqueRevolverC.png` registers as `…/UniqueRevolverC`. And `ModDdsLoader` names the
texture `Path.GetFileNameWithoutExtension(file.Name)`, i.e. `UniqueRevolverC.png` for the double
extension — which is why `Graphic_Collection.Init`'s child path
(`req.path + "/" + tex.name`, `Verse.Graphic_Collection.cs:86`) does contain `.png` and does resolve,
while anything that rebuilds the path from `texPath + 变体字母` does not.

**Derivation rule**

```
entry      = Textures/Things/Item/Equipment/WeaponRanged/UniqueWeapons/<Weapon>/<Stem>.png.dds
Stem       = Unique<Weapon><Letter>            Letter ∈ A..E (BoltActionRifle: A..D)
mask       = Unique<Weapon><Letter>_m.png.dds  → same Stem + "_m"
pack lookup: <relative path with ".png" kept> + ".dds"
content key: Things/…/UniqueWeapons/<Weapon>/<Stem>.png      (one-extension strip)
tex.name   : <Stem>.png                                      (…\_m.png for masks)
canonical  : Things/…/UniqueWeapons/<Stem>                   ← never an entry, never a key
```
The `_m` filter `!x.name.EndsWith("_m")` in `Graphic_Collection.Init:59` also fails on
`<Stem>_m.png`, so on the double-extension naming masks are not filtered but grouped separately
(`x.name.Split('_')[0]` = `<Stem>` for a mask, `<Stem>.png` for its albedo).

## 6. Verdict

The assets alone **cannot** explain a blank icon: 64/64 albedos are valid BC7 art (12–21 % opaque
coverage) and both codecs decode bit-exactly with an independent decoder. What the assets *do*
guarantee is two independent landmines on the pack channel:

1. **Key shape.** `texPath + 变体字母` resolves to nothing (0/128). Only the `.png`-carrying form
   resolves (128/128). Any code path that reconstructs a texture path from the def's `texPath`
   instead of from `Texture2D.name` gets `BadGraphic`.
2. **BC4-behind-DX10.** All 64 `_m` entries are BC4 with a 10,936 B payload. `ToTextureFormat` maps
   every `DX10` to BC7, so on the `ModDdsLoader` path all 64 fail and become `BadTex`, and
   `DdsFormatFix` cannot repair them because it only indexes loose `.dds` files.

Either landmine produces "no drawable texture for this variant". Landmine 2 becomes a *blank tile*
(rather than a missing variant) exactly when the mask enters the drawable set — which the
double-extension naming causes (masks named `<Stem>_m.png` are not filtered by
`EndsWith("_m")`, and `<Stem>_m.png`.Split('_')[0] groups them apart, so they become extra
subgraphics). Combined with `Graphic_Random.MatSingle` picking uniformly per call, half the picks
would be a texture that cannot load.
