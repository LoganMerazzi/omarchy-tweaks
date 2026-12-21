#!/usr/bin/env bash
# Install omarchy-tweaks: symlink the scripts into ~/.local/bin and load the
# keybindings from ~/.config/hypr/bindings.lua. Safe to run again.
# ./install.sh --uninstall undoes it.
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd)
bindir="$HOME/.local/bin"
bindings="$HOME/.config/hypr/bindings.lua"
line="dofile(\"$repo/hypr/bindings.lua\") -- omarchy-tweaks"

if [[ ${1:-} == --uninstall ]]; then
  for f in "$repo"/bin/*; do
    t="$bindir/$(basename "$f")"
    [[ -L $t && $(readlink "$t") == "$f" ]] && rm "$t" && echo "removed $t"
  done
  if [[ -f $bindings ]] && grep -q -- '-- omarchy-tweaks$' "$bindings"; then
    cp "$bindings" "$bindings.bak.$(date +%s)"
    sed -i '/-- omarchy-tweaks$/d' "$bindings"
    echo "keybindings removed from $bindings"
  fi
  hyprctl reload >/dev/null 2>&1 || true
  exit 0
fi

mkdir -p "$bindir"
for f in "$repo"/bin/*; do
  t="$bindir/$(basename "$f")"
  if [[ -e $t && ! -L $t ]]; then
    echo "skipping $t: a regular file is already there. Remove it and run again." >&2
    continue
  fi
  ln -sfn "$f" "$t" && echo "linked $t"
done

if ! grep -qF -- "$line" "$bindings" 2>/dev/null; then
  [[ -f $bindings ]] && cp "$bindings" "$bindings.bak.$(date +%s)"
  printf '\n%s\n' "$line" >> "$bindings"
  echo "keybindings loaded from $bindings"
fi

hyprctl reload >/dev/null 2>&1 && hyprctl configerrors 2>/dev/null || true
echo "done."
