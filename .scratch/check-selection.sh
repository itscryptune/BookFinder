#!/usr/bin/env bash
source bin/bookfinder

selected_work 1 3 < tests/fixtures/search.json
selected_work 2 3 < tests/fixtures/search.json
selected_work 4 3 < tests/fixtures/search.json
printf 'out of range: %s\n' "$?"
selected_work 01 3 < tests/fixtures/search.json
printf 'leading zero: %s\n' "$?"