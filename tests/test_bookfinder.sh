#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
source "$ROOT/bin/bookfinder"

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
expect_status() {
    local expected=$1 actual=0
    shift
    "$@" > "$TMP/out" 2> "$TMP/err" || actual=$?
    [[ "$actual" == "$expected" ]] || fail "status $actual, wanted $expected: $*"
}

contains() {
    [[ $(cat "$TMP/out") == *"$1"* ]] || fail "missing text: $1"
}

expect_status 0 main --help
contains 'bookfinder search'
expect_status 0 main --version
contains 'BookFinder v0.1.0'
expect_status 2 main nonsense
expect_status 2 main --help extra
expect_status 2 main search
expect_status 2 main search ' '
expect_status 2 main search $'bad\nquery'
expect_status 2 main search -t -a 'shell scripting'
expect_status 2 main search --bad 'shell scripting'
expect_status 2 main search -p
for page in 0 01 101 abc 1000; do
    expect_status 2 main search -p "$page" 'shell scripting'
done
expect_status 2 main details OL1M
expect_status 2 main details '../../other'
expect_status 2 main save
expect_status 2 main list extra
expect_status 2 main remove
[[ ! -e "$DATA_DIR" ]] || fail 'bad usage created data'

mode=normal
fetch_json() {
    case "$mode" in
        fail) return 22 ;; # curl exit 22: HTTP error with --fail
        invalid) printf 'not JSON'; return 0 ;;
        wrong) printf '{}'; return 0 ;;
        empty) cat "$ROOT/tests/fixtures/empty-search.json"; return ;;
        multiple) printf '{"docs":[]} {"docs":[]}'; return 0 ;;
    esac
    case "$1" in
        https://openlibrary.org/search.json)
            printf '%s\n' "$@" > "$TMP/request"
            cat "$ROOT/tests/fixtures/search.json"
            ;;
        https://openlibrary.org/works/OL1W.json)
            cat "$ROOT/tests/fixtures/work.json"
            ;;
        *) return 1 ;;
    esac
}

expect_status 0 main search -a -p 2 'Alex Reader & Sam Writer'
contains 'Search results (page 2)'
contains 'Alex Reader, Sam Writer'
contains 'ID: OL2W'
contains 'Untitled'
contains 'Unknown author'
grep -Fx -- 'author=Alex Reader & Sam Writer' "$TMP/request" >/dev/null || fail 'author query argument'
grep -Fx -- 'page=2' "$TMP/request" >/dev/null || fail 'page argument'
grep -Fx -- 'limit=10' "$TMP/request" >/dev/null || fail 'limit argument'
expect_status 0 main search -t 'Shell Scripting Notes'
grep -Fx -- 'title=Shell Scripting Notes' "$TMP/request" >/dev/null || fail 'title argument'
expect_status 0 main search -- -leading
grep -Fx -- 'q=-leading' "$TMP/request" >/dev/null || fail 'literal query' 

for mode in fail invalid wrong multiple; do 
    expect_status 1 main search 'shell scripting'
    [[ ! -s "$TMP/out" ]] || fail "unexpected stdout in $mode mode"
done
mode=empty
expect_status 0 main search 'shell scripting' 
contains 'No books found'
mode=normal
expect_status 0 main details /works/OL1W
contains 'A fictional book for learning shell.'
contains 'Subjects: Shell scripting, Unix, Command line'
mode=wrong
expect_status 1 main details OL1W
mode=fail
expect_status 1 main save OL1W
[[ ! -e "$SAVED" ]] || fail 'failed fetch saved a work'
mode=normal

expect_status 0 main list
contains 'No saved books.'
expect_status 0 main save OL1W
contains 'Saved: Shell Scripting Notes'
mode=fail
expect_status 0 main save /works/OL1W
contains 'Already saved'
[[ $(cat "$SAVED") == $'OL1W\tShell Scripting Notes' ]] || fail 'duplicate or incorrect saved row'
expect_status 0 main list
contains 'OL1W  Shell Scripting Notes'
expect_status 0 main remove OL1W
[[ ! -s "$SAVED" ]] || fail 'removal left row behind'
expect_status 0 main remove OL1W
contains 'Not saved'
mode=normal
expect_status 0 main save OL1W
printf 'broken row\n' >> "$SAVED"
expect_status 1 main list
expect_status 1 main save OL1W
expect_status 1 main remove OL1W

jq '.docs[0].title = "Line\nBreak\u001b[31m" |
    .docs[0].author_name = ["Alex Reader", 42, null]' \
    "$ROOT/tests/fixtures/search.json" > "$TMP/odd.json"
show_results < "$TMP/odd.json" > "$TMP/out"
contains 'Line Break'
contains 'Alex Reader'
if grep -q $'\033' "$TMP/out"; then
    fail 'terminal escape in result'
fi

printf 'BookFinder tests passed.\n'