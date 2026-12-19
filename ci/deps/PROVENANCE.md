# CI-only dependency provenance

`Waylith.Windowing.dll` is the real assembly from the installed game, not a generated stub.

| Field | Value |
|---|---|
| Source package | `com.ports1de.waylith` v0.0.47 (versionCode 47) |
| Source archive | `/sdcard/Download/assets/local-game.zip` extracted from the installed APK |
| ZIP entry | `Waylith.Windowing.dll` |
| Entry size | 2,780,160 bytes |
| ZIP CRC32 | `f5b5a6ff` |
| SHA-256 | `2be80d89b0ba0fc8667259826dcb205cf05c6f0ca5bc9769418cf9b28ba8c12d` |
| Collected | 2026-12-19 via the local NP Manager MCP |

This file is used only by the headless CI harness. It is copied into the temporary `dlls/`
directory during the workflow and is never included in the mod package.
