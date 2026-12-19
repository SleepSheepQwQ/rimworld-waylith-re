#!/usr/bin/env bash
# Builds the directory the game's host expects, out of what this repository carries.
#
#   run/RimWorld                     apphost (the process directory is what Bootstrap reads)
#   run/RimWorld.dll + 107 friends   the shipped managed closure from dlls/
#   run/RimWorld.runtimeconfig.json  net10.0 framework reference (the port's own host supplies it on Android)
#   run/RimWorld_Data/Resources/...  the texture subset (Unity data dir: Application.dataPath/Resources)
#   run/Data/{Core,Odyssey}/...      real Defs + About + English keyed strings
#   run/Rendering/Shaders/...        GLSL sources ShaderRegistry resolves by file name
#   run/libsteam_api.so + libsteam_api64.so  stub so SteamManager/Steamworks.NET does not abort
#   run/libwaylithaudio.so           stub so MiniAudioBackend.Initialize() resolves
#   run/libstb.so                    stb_image compiled here: the PNG icons decode through it
set -euo pipefail

R="${1:-$PWD/run}"
REPO="$PWD"

rm -rf "$R"
mkdir -p "$R" "$R/RimWorld_Data"

cp "$REPO"/dlls/*.dll "$R"/
cp -a "$REPO"/game/Data   "$R"/Data
cp -a "$REPO"/game/Rendering "$R"/Rendering
cp -a "$REPO"/game/Resources "$R"/RimWorld_Data/Resources

# The texture loader's .dds path needs the port's native gli bridge (libgli.so), which lives in the
# Android bundle and is not in dlls/. Convert the DDS corpus to PNG, which stb handles below.
python3 "$REPO"/ci/dds_to_png.py "$R"/RimWorld_Data/Resources
find "$R"/RimWorld_Data/Resources -name '*.dds' -delete

APPHOST="$REPO"/ci/apphost/bin/Release/net10.0/RimWorld
test -x "$APPHOST" || { echo "apphost missing: build ci/apphost first"; exit 1; }
cp "$APPHOST" "$R"/RimWorld
cp "$REPO"/ci/RimWorld.runtimeconfig.json "$R"/RimWorld.runtimeconfig.json

# System.IO.Hashing is not part of the shared framework; the port ships it next to the game and
# AssetPack.TryOpen() needs it to read bake.manifest. The SDK carries a usable copy.
DOTNET_ROOT_DIR="$(dirname "$(readlink -f "$(command -v dotnet)")")"
HASHING="$(find "$DOTNET_ROOT_DIR/sdk" -maxdepth 2 -name System.IO.Hashing.dll | sort | head -1)"
test -n "$HASHING" || { echo "System.IO.Hashing.dll not found under $DOTNET_ROOT_DIR/sdk"; exit 1; }
cp "$HASHING" "$R"/

gcc -shared -fPIC -O1 -o "$R"/libwaylithaudio.so "$REPO"/natives/waylithaudio_stub.c
gcc -shared -fPIC -O1 -o "$R"/libsteam_api.so      "$REPO"/natives/steam_stub.c
cp "$R"/libsteam_api.so "$R"/libsteam_api64.so
gcc -shared -fPIC -O1 -o "$R"/libstb.so            "$REPO"/natives/stb_shim.c -I/usr/include/stb

# Deterministic mod list: Core + Odyssey (the unique-weapon defs live in Odyssey).
CFG="$HOME/.config/unity3d/Ludeon Studios/RimWorld by Ludeon Studios/Config"
mkdir -p "$CFG"
cp "$REPO"/ci/ModsConfig.xml "$CFG"/ModsConfig.xml

echo "--- assembled $(du -sh "$R" | cut -f1) in $R"
ls "$R" | wc -l
