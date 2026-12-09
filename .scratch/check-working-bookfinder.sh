#!/usr/bin/env bash

read -r -p 'Real work ID: ' work
list_data=$(mktemp -d "$PWD/.scratch/list.XXXXXX")
XDG_DATA_HOME="$list_data" bash bin/bookfinder save "$work" && \
    XDG_DATA_HOME="$list_data" bash bin/bookfinder list

#After observing the saved item
XDG_DATA_HOME="$list_data" bash bin/bookfinder remove "$work"
XDG_DATA_HOME="$list_data" bash bin/bookfinder list