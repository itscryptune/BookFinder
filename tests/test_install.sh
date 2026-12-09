#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export HOME="$TMP/home with spaces"
mkdir -p -- "$HOME"
bash "$ROOT/install.sh" --local "$ROOT/bin/bookfinder" >/dev/null
installed="$HOME/.local/bin/bookfinder"
[[ -x "$installed" ]]
[[ $("$installed" --version) == 'BookFinder v0.1.0' ]]
(cd /tmp && PATH="$HOME/.local/bin:$PATH" bookfinder --version)
bash "$ROOT/install.sh" --local "$ROOT/bin/bookfinder" >/dev/null

export HOME="$TMP/conflict"
mkdir -p -- "$HOME/.local/bin"
printf 'existing file\n' > "$HOME/.local/bin/bookfinder" 
if bash "$ROOT/install.sh" --local "$ROOT/bin/bookfinder" >/dev/null 2>&1; then
    printf 'FAIL: conflicting install succeeded\n' >&2
    exit 1
fi
[[ $(cat "$HOME/.local/bin/bookfinder") == 'existing file' ]]
export HOME="$TMP/invalid"
mkdir -p -- "$HOME"
printf 'if then\n' > "$TMP/bad-script"
: > "$TMP/empty-script"
for source in "$TMP/bad-script" "$TMP/empty-script"; do
    if bash "$ROOT/install.sh" --local "$source" >/dev/null 2>&1; then
        printf 'FAIL: invalid source installed\n' >&2
        exit 1
    fi 
    [[ ! -e "$HOME/.local/bin/bookfinder" ]]
    [[ -z $(find "$HOME/.local/bin" -name '.bookfinder.*' -print) ]]
done
printf 'Installer tests passed.\n'