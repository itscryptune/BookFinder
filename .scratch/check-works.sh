#!/usr/bin/env bash
source bin/bookfinder

normalize_id /works/OL1W
normalize_id OL2W
normalize_id OL1M
printf 'edition status: %s\n' "$?"

fetch_json() {
    cat tests/fixtures/work.json
}
work_data OL1W | jq -r '.title'
printf 'invalid response status: %s\n' "$?"

fetch_json() {
    printf '{}\n'
}
work_data OL1W
printf 'invalid response status: %s\n' "$?"

show _work OL1W < tests/fixtures/work.json
jq '.description = "Plain text description" | del(.subjects)' tests/fixtures/work.json |
    show_work OL1W
jq 'del(.description, .subjects)' tests/fixtures/work.json |
    show_work OL1W


fetch_json() {
    cat tests/fixtures/work.json
}
main details /works/OL1W