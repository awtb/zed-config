#!/bin/sh
# Link the config files from this repository into Zed's config folder.
# An existing regular file is kept as <name>.bak; an existing link is replaced.
set -eu

repo="$(cd "$(dirname "$0")" && pwd)"
target="${ZED_CONFIG_DIR:-$HOME/.config/zed}"

mkdir -p "$target"
for f in settings.json keymap.json tasks.json harlequin-db.sh; do
  if [ -e "$target/$f" ] && [ ! -L "$target/$f" ]; then
    mv "$target/$f" "$target/$f.bak"
    echo "kept existing $f as $f.bak"
  fi
  ln -sfn "$repo/$f" "$target/$f"
  echo "linked $target/$f -> $repo/$f"
done
