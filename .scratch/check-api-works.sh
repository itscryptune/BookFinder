#!/usr/bin/env bash

read -r -p 'Work ID from your search: ' work
if [[ "$work" =~ ^OL[0-9]+W$ ]]; then
    curl -fSfL --connect-timeout 5 --max-time 20 \
    --user-agent "${BOOKFINDER_USER_AGENT:-BookFinder/v0.1.0}" \
    "https://openlibrary.org/works/$work.json" -o .scratch/work-live.json && \
    jq '{title, description, subjects}' .scratch/work-live.json
fi