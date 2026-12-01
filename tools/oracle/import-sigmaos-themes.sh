#!/usr/bin/env bash
# Usage: import-sigmaos-themes.sh [sigmaos-root, default /usr/share/sigmaos]
# Copies every installed SigmaOS theme's colors.toml into tests/golden/corpus/themes/<name>/
# and renders the shell.toml SigmaOS would put in ~/.local/state/sigmaos/current/theme/ for
# it, by running SigmaOS's own sigmaos-theme-set-templates in a scratch HOME (the theme's
# shell.<section>.toml overrides included). Run it once when the corpus is created or when
# SigmaOS's themes should be refreshed on purpose; the goldens use the copied files.
set -euo pipefail

repo=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
sigmaos=${1:-/usr/share/sigmaos}
[[ -x $sigmaos/bin/sigmaos-theme-set-templates ]] \
    || { echo "SigmaOS is not installed at $sigmaos" >&2; exit 1; }
out="$repo/tests/golden/corpus/themes"
mkdir -p "$out"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

for theme in "$sigmaos"/themes/*/; do
    name=$(basename "$theme")
    [[ -f $theme/colors.toml ]] || continue
    home="$tmp/$name"
    next="$home/.local/state/sigmaos/current/next-theme"
    mkdir -p "$next"
    find "$theme" -maxdepth 1 -type f ! -name '*.png' -exec cp {} "$next/" \;
    env -i HOME="$home" SIGMAOS_PATH="$sigmaos" PATH="$sigmaos/bin:/usr/bin:/bin" LC_ALL=C \
        bash "$sigmaos/bin/sigmaos-theme-set-templates"
    mkdir -p "$out/$name"
    cp "$theme/colors.toml" "$out/$name/colors.toml"
    cp "$next/shell.toml" "$out/$name/shell.toml"
    printf '%s\n' "$name" > "$out/$name/theme.name"
done
cp "$sigmaos/version" "$out/SIGMAOS_VERSION"
