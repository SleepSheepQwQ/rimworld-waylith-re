# WTIO Unified Touch Fix — build and verification notes

Current build and verification record for the Waylith 0.0.47 port. Historical v5–v10 notes are available in git history; do not use the old AgentTouchFix notes as the current contract.

## Current identity

| item | value |
|---|---|
| Mod | `WTIO Unified Touch Fix` |
| packageId | `sleepsheep.waylith.wtio` |
| Project | `mod/AgentTouchFix.csproj` (legacy project filename) |
| Assembly | `WTIOUnifiedTouchFix.dll` |
| Version | `1.26.0` |
| Target | RimWorld 1.7 / Waylith Android `0.0.47` (`com.ports1de.waylith`) |
| License | MIT |

The source namespace remains `AgentTouchFix` internally, and the `agenttouchfix.*` startup filenames are retained for upgrade compatibility. The user-facing mod name, package ID, assembly name, artifact name, Harmony ID, and console/log prefix are unified as WTIO / `sleepsheep.waylith.wtio`.

## Waylith 0.0.47 adaptation

- `RwHost.dll` no longer exists. `PortUI.MobileSelectionController`, `PortUI.MobileTouchInput`, and `Ports1de.TouchGestureEngine` are the live 0.0.47 touch types.
- `Ports1de.TouchSignal` values are resolved by name at startup; the mod never treats the `int signal` parameter as an Android `MotionEvent` action code.
- `TouchGestureEngine.State` values are resolved from the live enum at startup. Numeric values differ from the old `RwHost` build, so no numeric state constants are hard-coded.
- `SecondUp` keeps the engine in `Ignore` as a recovery marker. The next `Move` re-arms the remaining finger as a pan using its real coordinates; `Up`, `Down`, and `Cancel` clear the recovery state at the correct boundaries.
- The tooltip and cursor-parking path uses `UnityEngine.InputSystem.InputSystem.QueueMouseMove(Vector2)` on 0.0.47, with a legacy `RwHost.Native.glfwAndroidPushCursorPos` fallback for older builds.
- `RwHost.MainActivity` mouse/key lifecycle patches are installed only when `RwHost` is present. The settings UI shows those legacy switches as `N/A` on 0.0.47 because `WindowInputBridge.OnFocusChanged` calls `InputSystem.ResetAllInput()` upstream.
- No texture/memory governor or icon/glyph patches are installed. The CI guard rejects those strings from the produced mod DLL.

## Build

Build in GitHub Actions (or an environment with the fetched runtime DLLs):

```sh
dotnet build mod/AgentTouchFix.csproj -c Release -v minimal
```

Expected output: `mod/bin/Release/WTIOUnifiedTouchFix.dll`.

The packaged layout is:

```text
WTIOUnifiedTouchFix/About/About.xml
WTIOUnifiedTouchFix/Assemblies/WTIOUnifiedTouchFix.dll
```

The artifact name is `WTIOUnifiedTouchFix.zip`. The build stage rejects vanilla/game assemblies and checks for the 0.0.47 touch target literals.

## CI gates

- `build-mod`: builds the mod, runs the Harmony generic-prefix probe, stages and zips the mod, and runs reference/removal/switch assertions.
- `contract-0047`: decompiles the actual `Ports1de.TouchSignal`, `Ports1de.TouchGestureEngine`, `PortUI.MobileTouchInput`, `PortUI.MobileSelectionController`, `Ports1de.TextEditMailbox`, `Ports1de.TextEditTarget`, `UnityEngine.InputSystem.InputSystem`, `RimWorldWaylith.WindowInputBridge`, and `Verse.TooltipHandler` types. It asserts the enum names, method signatures, and focus-reset call used by the mod.
- `unit-tests`: GUI.Button checkbox simulation, toggle logic, drag probe, and widget dedupe probe.
- `host`: metadata/static assertions over the real game assemblies.
- `build-devtools`: builds the separate developer-tools project.

## Headless verification

`.github/workflows/headless.yml` assembles the real managed port on Linux, using real 0.0.47 game assemblies committed as CI-only dependencies under `ci/deps/` (hashes in `ci/deps/SHA256SUMS`, provenance in `ci/deps/PROVENANCE.md`).

The workflow:

1. builds the mod and installs it under `run/Mods/sleepsheep.waylith.wtio`;
2. adds `sleepsheep.waylith.wtio` to the deterministic `ModsConfig.xml`;
3. boots the real host with `-QuitAfterBoot -Verbose`;
4. requires `initialize finished`, `exit_code=0`, resolved `TouchSignal` names, live `TouchGestureEngine.State` values, the InputSystem cursor backend, and target resolution in `agenttouchfix.log`; if `patch summary` has failures, every one must be the known stock-CoreCLR `MonoMod` detour factory `NotImplementedException`;
5. restores the vanilla config and runs the existing icon scenario.

For the .NET 10 runner, the CI-only `ci/depsresolver` startup hook redirects the four 11.0.0 framework-shadowed assemblies (`System.Text.Json`, `DiagnosticSource`, `IO.Pipelines`, `Text.Encodings.Web`) to the copies in the run directory, matching the game's app-local loading behavior.

The headless run uses no-op shims for the Android-only `Waylith.Injection` / `RimWorldWaylith.PrepatcherCompat` layer because `WaylithClr.*` is injected into the Android `System.Runtime` and does not exist in stock .NET 10. That layer must be validated on a real device.

A headless pass proves managed-host startup, assembly loading, target resolution, and the 0.0.47 reflection contracts. Actual Harmony detour execution is not available on stock CoreCLR and remains a device gate. It does **not** prove Android touch gestures, native Vulkan/VMA behavior, focus loss, or device UI behavior.

## Current verification snapshot

Last full CI + headless pass on `main`:

- Source commit: `913fada8f7261fed4572ea647f39604dfe31933b`.
- `ci` run: `50477312431` — success (`build-mod`, `contract-0047`, `unit-tests`, `host`, `build-devtools`).
- `headless` run: `50477312459` — success (mod boot gate, vanilla boot, real map scenario, icon and color verification).
- Mod DLL: `WTIOUnifiedTouchFix.dll`, 76,800 bytes, SHA-256 `d1a40ca69d091d8ddf3aa7684305d4ece6728762de6799f0325cc84861bd82ff`.
- Package from that CI run: `WTIOUnifiedTouchFix.zip`, 31,137 bytes, SHA-256 `bc2697462d2c019691ec76f11f59a479abf8d92a6ea75a26249ec9f3d5797c6a` (the DLL hash is stable across runs; the ZIP hash includes build timestamps and is specific to this artifact).
- Stock CoreCLR limitation: Harmony detours fail with `MonoMod.Core.Platforms.PlatformTriple.CreateCurrentSystem()` `NotImplementedException`; the headless gate accepts only that exact failure mode and still requires all 0.0.47 targets to resolve.
- Android-only injection/prepatcher layer: replaced by `ci/headlessshim/` no-op shims for the headless run; this layer is not validated by CI.

## Final acceptance still required

Before marking a release ready, run on a real Android device and record:

- exact APK/mod artifact SHA-256, source commit, device model/Android/ABI, and active mod order;
- base game, mod-only, diagnostic-only, mod+diagnostic, and production mod-set cold starts;
- two-finger gesture recovery, tooltip hold/release, exact selection, developer-tool touch, checkbox interaction, IME, and focus-loss behavior;
- native crash/tombstone/logcat absence and an explicit negative control showing the gate can fail.

Until that evidence exists, the device boundary remains **unverified**.
