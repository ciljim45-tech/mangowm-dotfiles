#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config" "$HOME/.local/bin"

for d in "$REPO_DIR/.config/"*/; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  target="$HOME/.config/$name"
  if [ -d "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "${target}.bak.$(date +%s)"
  fi
  rm -f "$target"
  ln -sfn "$d" "$target"
done

if [ -d "$REPO_DIR/.local/bin" ]; then
  for f in "$REPO_DIR/.local/bin/"*; do
    [ -e "$f" ] || continue
    name="$(basename "$f")"
    ln -sfn "$f" "$HOME/.local/bin/$name"
    chmod +x "$f"
  done
fi

echo "MangoWM Everforest rice installed successfully."
