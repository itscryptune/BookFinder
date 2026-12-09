#!/usr/bin/env bash
set -eu 

if [[ $# != 2 || "$1" != --local ]]; then
    printf 'Usage: bash install.sh --local path/to/bookfinder\n' >&2
    exit 2
fi
source_file=$2
bin_dir="$HOME/.local/bin"
target="$bin_dir/bookfinder"
mkdir -p -- "$bin_dir"
temp=$(mktemp "$bin_dir/.bookfinder.XXXXXX")
trap 'rm -f -- "$temp"' EXIT
cp -- "$source_file" "$temp"
if [[ ! -s "$temp" ]] || ! bash -n "$temp"; then
    printf 'Downloaded or local script is empty or invalid.\n' >&2
    exit 1
fi
chmod 755 "$temp"
if [[ -e "$target" || -L "$target" ]]; then
    if [[ -f "$target" && ! -L "$target" && -x "$target" ]] && cmp -s -- "$temp" "$target"; then
        printf 'BookFinder is already installed at %s\n' "$target"
        exit 0
    fi
    printf 'Refusing to replace existing %s\n' "$target" >&2
    exit 1
fi
ln -T -- "$temp" "$target"
printf 'Installed %s\n' "$target"