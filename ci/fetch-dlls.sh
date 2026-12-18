#!/usr/bin/env bash
# Fetch the runtime DLLs from the released rimworld-waylith-dlls repo into ./dlls.
# CI does this automatically; local dev runs this once before building.
set -euo pipefail
REPO=SleepSheepQwQ/rimworld-waylith-dlls
TAG=${1:-v0.0.47}
mkdir -p dlls
for f in 0Harmony.dll AndroidCompat.dll Assembly-CSharp.dll ModCompatibility.dll \
         PortUI.dll RimWorld.dll UnityStubs.dll Waylith.dll; do
  curl -sSL -o "dlls/$f" "https://github.com/$REPO/releases/download/$TAG/$f"
done
echo "fetched: $(ls dlls | wc -l) dlls from $REPO@$TAG"
