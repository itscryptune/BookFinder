#!/usr/bin/env bash
set -eu 

REPO="itscryptune/BookFinder"
TAG="v0.1.0"

case $# in 
    0) mode=remote ;;
    2) 
        if [[ $# != 2 || "$1" != --local ]]; then
            printf 'Usage: bash install.sh --local path/to/bookfinder\n' >&2
            exit 2
        fi
        mode=local
        source_file=$2
        ;;
    *)
        printf 'Usage: bash install.sh [--local path/to/bookfinder]\n' >&2
        exit 2
        ;;
esac

bin_dir="$HOME/.local/bin"
target="$bin_dir/bookfinder"
mkdir -p -- "$bin_dir"
temp=$(mktemp "$bin_dir/.bookfinder.XXXXXX")
trap 'rm -f -- "$temp"' EXIT

if [[ "$mode" == local ]]; then
    cp -- "$source_file" "$temp"
else
    url="https://raw.githubusercontent.com/$REPO/$TAG/bin/bookfinder"
    curl --fail --silent --show-error --location --proto '=https' \
        --proto-redir '=https' --connect-timeout 5 --max-time 30 \
        --output "$temp" "$url"
fi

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
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) printf '%s\n' 'If needed, add ~/.local/bin to PATH in your shell configuration.' ;;
esac
for tool in curl jq; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        printf 'Install %s before using network commands.\n' "$tool" >&2
    fi
done