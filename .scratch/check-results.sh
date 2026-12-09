#!/usr/bin/env bash
source bin/bookfinder

show_results < tests/fixtures/search.json
printf 'status: %s\n' "$?"

show_results < tests/fixtures/empty-search.json