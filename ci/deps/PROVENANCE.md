# CI-only dependency provenance

These are real assemblies from the installed game, not generated stubs. Source package:
`com.ports1de.waylith` v0.0.47 (versionCode 47). Collected from
`/sdcard/Download/assets/local-game.zip` on 2026-12-19.

| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Brutal.ImGui.dll` | 486,400 | `4fbd3554b97123c3c376474c2b94e03a1aab7a8cfe445eeb54df1a7705cc1505` |
| `CommunityToolkit.HighPerformance.dll` | 153,928 | `196607c6d4d704b5ee95c80f8e3cd799595b7d8a08108701894c211b138d2839` |
| `ISharpZipLib.dll` | 64,000 | `712081c1ecca4cc56fbf494cfd6c718d58497d48176245688d14e027ffffcb9b` |
| `IndexRange.dll` | 20,992 | `3e79491d3e37d5b9328ee78f3631914132bdbebfc574e7e9bfe0d4888ee1739d` |
| `K4os.Compression.LZ4.Streams.dll` | 94,720 | `ebe1fa58ff1f51cc4fd007fe810016fc5feacee6e12cce1385c02f084a0908b8` |
| `K4os.Compression.LZ4.dll` | 80,384 | `b3c3c6acf0ec9ad00f4c7a5c340c952a45efde2ba8ac145d2944068c4a8e1ff4` |
| `K4os.Hash.xxHash.dll` | 23,040 | `73ffab94d789a8f3818490f6363736601ea35567efca6d8f3e3815c28f3423d8` |
| `Microsoft.Bcl.Memory.dll` | 16,152 | `23b6c3d9b202c2a013848d77d204d20e033605bb43ce89a9bf8f37d16951185b` |
| `PsdSharp.dll` | 152,064 | `299a2970904c0f9b85388c2dade94b3173244f247e9038b67a9237454527eb1c` |
| `RimWorldWaylith.PrepatcherCompat.dll` | 66,048 | `ef415ffb67d11449fc7857d2a35ae93544e7f6102bf9f90b855e6e0fade0c51b` |
| `Waylith.AssetBake.dll` | 99,328 | `00215346f646c38c1b26aba6366013934f828b82076ecb39d668b84e16e36aaf` |
| `Waylith.Injection.dll` | 55,808 | `72c5e3b2a6e0be5e13bee29a395433b33d69e234812d6191a2f2740454077b63` |
| `Waylith.UnityCompat.dll` | 62,976 | `60fc0df782c791e7a5c983919b56cac8287e3d6268439cf2ca3d4f1aea29e0e5` |
| `Waylith.VideoDecode.dll` | 255,488 | `28bfc63daea3568f68b22adb27c160954d76cfb839d309a04c2be219e1ab4572` |
| `Waylith.Windowing.dll` | 2,780,160 | `2be80d89b0ba0fc8667259826dcb205cf05c6f0ca5bc9769418cf9b28ba8c12d` |
| `ZstdSharp.dll` | 406,528 | `1a2a259e8789c68ca8f59aa471f20e37235070131ac8a7365cdaa92c269ddef6` |
| `com.rlabrecque.steamworks.net.dll` | 453,120 | `885f49b14a5ee3e463f0a7eb671c30e534c2ddf9f0faac4d8d1ee9a862086795` |

Every file is copied into the temporary `dlls/` directory by the headless workflow and verified
against `ci/deps/SHA256SUMS`. These assemblies are CI-only and never enter the mod package.
