#!/usr/bin/env bash
scratch_data=$(mktemp -d "$PWD/.scratch/list.XXXXXX") || exit 1
trap 'rm -rf -- "$scratch_data"' EXIT
export XDG_DATA_HOME="$scratch_data"
source bin/bookfinder

fetch_json () {
    cat tests/fixtures/work.json
}
list_saved
[[ ! -e "$DATA_DIR" ]] && printf 'No data directory created.\n'
save_work OL1W
save_work /works/OL1W
cat "$SAVED"
list_saved

remove_saved OL1W
list_saved
remove_saved OL1W