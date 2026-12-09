#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
export XDG_CONFIG_HOME="$TMP/config"
source "$ROOT/bin/bookfinder"

fail () { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
expect_status() {
    local expected=$1 actual=0
    shift
    "$@" > "$TMP/out" 2> "$TMP/err" || actual=$?
    [[ "$actual" == "$expected" ]] || fail "status $actual, wanted $expected: $*"
}
contains() {
    [[ $(cat "$TMP/out") == *"$1"* ]] || fail "missing text: $1"
}
fixture() { cat "$ROOT/tests/fixtures/$1.json"; }
mode=normal
fetch_json() {
    printf '%s\n' "$*" >> "$TMP/requests"
    case "$mode" in
        fail) return 22 ;;
    esac
    case "$1" in 
        https://openlibrary.org/search.json)
            local arg page=1
            for arg in "$@"; do
                case "$arg" in page=*) page=${arg#page=} ;; esac
            done
            if [[ "$page" == 2 && "$mode" == fail_next ]]; then return 22; fi
            case "$page" in
                1) fixture search-page-one ;;
                2) fixture search-page-two ;;
                *) fixture empty-search ;;
            esac
            ;;
        https://openlibrary.org/works/OL1W.json) fixture work ;;
        https://openlibrary.org/isbn/9780735211292.json) fixture edition-sample ;;
        *) return 1 ;;
    esac
}

expect_status 0 main menu <<'EOF'
1
shell scripting
p
n
n
p
1
0
b
0
EOF
contains 'Already on the first page.'
contains 'Search results (page 2)'
contains 'Shell Debugging'
contains 'No next page.'
contains 'A fictional book for learning shell.'
[[ $(grep -c '/search.json' "$TMP/requests") == 3 ]] || fail 'extra search request'

mode=fail_next
expect_status 0 main menu <<'EOF'
1
shell scripting
n
1
0
b
0
EOF
contains 'Search results (page 1)'
contains 'A fictional book for learning shell.'
mode=normal
expect_status 0 main menu </dev/null
expect_status 2 main menu extra

expect_status 2 main isbn '../books/OL1M'
expect_status 0 main isbn '978-0-7352-1129-2'
contains 'ISBN lookup: 9780735211292'
contains 'Publisher: Example Press'
contains 'Pages: 200'
contains 'Work ID: OL1W'
expect_status 0 main menu <<'EOF'
3
9780735211292
1
0
0
EOF
contains 'A fictional book for learning shell.'
expect_status 0 main author 'Alex Reader'
contains 'Shell Scripting Notes'

expect_status 0 main save OL1W
mode=fail
expect_status 0 main menu <<'EOF'
4
2
1
n
0
0
EOF
[[ -s "$SAVED" ]] || fail 'cancel or invalid choice removed book'
grep -F 'Choose a displayed book number.' "$TMP/err" >/dev/null ||
    fail 'invalid choice not rejected'
expect_status 0 main menu <<'EOF'
4
1
y
0
EOF
contains 'Removed: OL1W'
[[ ! -s "$SAVED" ]] || fail 'book was not removed'
mode=normal

printf 'Interactive library check passed.\n'