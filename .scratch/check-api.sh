#!/usr/bin/env bash

curl -fSfL --connect-timeout 5 --max-time 20 \
--user-agent "${BOOKFINDER_USER_AGENT:-BookFinder/v0.1.0}" \
--get 'https://openlibrary.org/search.json' \
--data-urlencode 'q=the hobbit' \
--data-urlencode 'limit=3' \
--data-urlencode 'field=key,title,author_name,first_publish_year' \
-o .scratch/search-live.json