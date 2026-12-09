#!/usr/bin/env bash
source bin/bookfinder

fetch_json() {
    case "$1" in 
        */search.json) cat tests/fixtures/search.json ;;
        */works.OL1W.json) cat tests/fixtures/work.json ;;
        *) return 1 ;;
    esac
}

main menu <<'EOF'
1
shell scripting
4
1
0
b
0
EOF
