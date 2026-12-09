#!/usr/bin/env bash
source bin/bookfinder

run_search() {
    printf 'field=%s query=%s page=%s\n' "$@"
}
main search -a -p 2 Ursupa le Guin 
main search -p 0 'shell scripting'
main search -p abc 'shell scripting'
main search ""
main search -- -leading