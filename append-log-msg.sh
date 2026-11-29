#!/bin/bash

printf "[log]%s[\n%s\n]\n" "$(LC_TIME=C date '+%a-%d-%b-%Y|%I:%M:%S%p')" "$*" >> "$HOME/willyhorizont.github.io/log.txt"

# usage: "$HOME/willyhorizont.github.io/linux/append-log-msg.sh" "test"
