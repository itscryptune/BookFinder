#!/usr/bin/env bash
source bin/bookfinder

has_next_page 1 < tests/fixtures/search-page-one.json
printf 'page 1 next: %s\n' "$?"
has_next_page 2 < tests/fixtures/search-page-two.json
printf 'page 2 next: %s\n' "$?"