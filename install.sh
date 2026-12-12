#!/usr/bin/env bash
set -euo pipefail

target="${1:-antigravity}"
source_dir="$(cd "$(dirname "$0")" && pwd)/skills"

case "$target" in
  antigravity) dest="$HOME/.gemini/config/skills" ;;
  claude)      dest="$HOME/.claude/skills" ;;
  *)           dest="$target" ;;
esac

mkdir -p "$dest"
count=0
for skill in "$source_dir"/*/; do
  name="$(basename "$skill")"
  rm -rf "$dest/$name"
  cp -R "$skill" "$dest/$name"
  echo "installed $name"
  count=$((count + 1))
done

echo
echo "$count skills installed to $dest"
echo "Restart your agent, then mention a skill by name in your prompt."
