# Headless-only injection shims

The Android Waylith runtime injects `WaylithClr.*` types into `System.Runtime`; stock .NET 10 cannot load the real `Waylith.Injection.dll` because those runtime-private types do not exist.

For the headless host only, this directory builds two minimal assembly-identity shims:

- `RimWorldWaylith.PrepatcherCompat.dll` — no-op `Install()` and `ProcessModAssemblies(IReadOnlyList<Assembly>)`
- `Waylith.Injection.dll` — no-op `ApplyPendingAtFrameBoundary()`

The real assemblies remain under `ci/deps/` and are used for provenance/hash verification. The workflow copies the shims over them only inside the temporary `run/` directory. This keeps the rest of the managed host testable, but it explicitly does **not** validate the Android runtime injection/prepatcher layer; that layer remains a real-device requirement.
