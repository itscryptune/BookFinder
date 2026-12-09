#!/usr/bin/env bash
source bin/bookfinder

normalize_isbn '970-0-7352-1129-2'
normalize_isbn '0-8044-2957-x'
normalize_isbn '../books/OL1M'
printf 'bad input: %s\n' "$?"

show_edition < tests/fixtures/edition-sample.json
edition_work_id < tests/fixtures/edition-sample.json
jq 'del(.publishers, .number_of_pages, .works)' tests/fixtures/edition-sample.json |
    show_edition