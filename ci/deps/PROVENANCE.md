# CI-only dependency provenance

These files are real assemblies from the installed game, not generated stubs.

| File | ZIP entry | Size | ZIP CRC32 | SHA-256 |
|---|---|---|---|---|
| `Waylith.Windowing.dll` | `Waylith.Windowing.dll` | 2,780,160 | `f5b5a6ff` | `2be80d89b0ba0fc8667259826dcb205cf05c6f0ca5bc9769418cf9b28ba8c12d` |
| `com.rlabrecque.steamworks.net.dll` | `com.rlabrecque.steamworks.net.dll` | 453,120 | not recorded | `885f49b14a5ee3e463f0a7eb671c30e534c2ddf9f0faac4d8d1ee9a862086795` |
| `RimWorldWaylith.PrepatcherCompat.dll` | `RimWorldWaylith.PrepatcherCompat.dll` | 66,048 | not recorded | `ef415ffb67d11449fc7857d2a35ae93544e7f6102bf9f90b855e6e0fade0c51b` |

Source package: `com.ports1de.waylith` v0.0.47 (versionCode 47). Both entries were collected from
`/sdcard/Download/assets/local-game.zip` on 2026-12-19 via the local NP Manager MCP.

The files are copied into the temporary `dlls/` directory by the headless workflow. They are
CI-only and never enter the mod package.
