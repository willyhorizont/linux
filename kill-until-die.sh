#!/bin/sh

if [ -z "$1" ]; then
    echo "Usage: $0 <pattern>"
    exit 1
fi

while true; do
    pids=$(pgrep -f "$1" | grep -vE "^($$|$PPID)$")
    alive_pids=""
    for pid in $pids; do
        if kill -0 "$pid" 2>/dev/null && ! tr '\0' ' ' < "/proc/$pid/cmdline" 2>/dev/null | grep -q "kill-until-die.sh"; then
            alive_pids="$alive_pids $pid"
        fi
    done
    if [ -n "$alive_pids" ]; then
        kill -9 $alive_pids 2>/dev/null
        sleep 0.2
    else
        break
    fi
done
