#!/usr/bin/env bash
source bin/bookfinder

fetch_json() {
    cat tests/fixtures/search.json
}
main search shell scripting

fetch_json() {
    return 22
}

run_search q 'shell scripting' 1
printf 'failed request status: %s\n' "$?"