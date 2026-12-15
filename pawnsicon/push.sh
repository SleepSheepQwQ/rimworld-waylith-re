#!/usr/bin/env bash
# Create/update branch pawnsicon-verify with only this task's files, through gh api.
set -euo pipefail
REPO=SleepSheepQwQ/rimworld-waylith-re
BR=pawnsicon-verify
cd "$(dirname "$0")/.."

BASE=$(gh api "repos/$REPO/git/ref/heads/main" --jq .object.sha)
echo "base main = $BASE"
if ! gh api "repos/$REPO/git/ref/heads/$BR" --jq .object.sha 2>/dev/null; then
  gh api -X POST "repos/$REPO/git/refs" -f ref="refs/heads/$BR" -f sha="$BASE" --jq .ref
  echo "created $BR at $BASE"
fi

for f in pawnsicon/PawnIcon.csproj pawnsicon/StartupHook.cs pawnsicon/gate.py pawnsicon/make_animal_art.py .github/workflows/pawnsicon.yml; do
  SHA=$(gh api "repos/$REPO/contents/$f?ref=$BR" --jq .sha 2>/dev/null || true)
  CONTENT=$(base64 -w0 "$f")
  if [ -n "$SHA" ]; then
    gh api -X PUT "repos/$REPO/contents/$f" -f message="pawnsicon: $f" -f content="$CONTENT" -f branch="$BR" -f sha="$SHA" --jq .commit.sha
  else
    gh api -X PUT "repos/$REPO/contents/$f" -f message="pawnsicon: $f" -f content="$CONTENT" -f branch="$BR" --jq .commit.sha
  fi
  echo "  pushed $f"
done
gh api "repos/$REPO/git/ref/heads/$BR" --jq '.object.sha'
