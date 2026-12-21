#!/usr/bin/env bash
# Instala o omarchy-tweaks: liga os scripts em ~/.local/bin e carrega os
# atalhos no ~/.config/hypr/bindings.lua. Rodar de novo não duplica nada.
# ./install.sh --uninstall desfaz.
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd)
bindir="$HOME/.local/bin"
bindings="$HOME/.config/hypr/bindings.lua"
line="dofile(\"$repo/hypr/bindings.lua\") -- omarchy-tweaks"

if [[ ${1:-} == --uninstall ]]; then
  for f in "$repo"/bin/*; do
    t="$bindir/$(basename "$f")"
    [[ -L $t && $(readlink "$t") == "$f" ]] && rm "$t" && echo "removido $t"
  done
  if [[ -f $bindings ]] && grep -q -- '-- omarchy-tweaks$' "$bindings"; then
    cp "$bindings" "$bindings.bak.$(date +%s)"
    sed -i '/-- omarchy-tweaks$/d' "$bindings"
    echo "atalhos removidos de $bindings"
  fi
  hyprctl reload >/dev/null 2>&1 || true
  exit 0
fi

mkdir -p "$bindir"
for f in "$repo"/bin/*; do
  t="$bindir/$(basename "$f")"
  if [[ -e $t && ! -L $t ]]; then
    echo "pulando $t: já existe um arquivo (não é link). Remova e rode de novo." >&2
    continue
  fi
  ln -sfn "$f" "$t" && echo "ligado $t"
done

if ! grep -qF -- "$line" "$bindings" 2>/dev/null; then
  [[ -f $bindings ]] && cp "$bindings" "$bindings.bak.$(date +%s)"
  printf '\n%s\n' "$line" >> "$bindings"
  echo "atalhos carregados em $bindings"
fi

hyprctl reload >/dev/null 2>&1 && hyprctl configerrors 2>/dev/null || true
echo "pronto."
