#!/bin/bash

set -e

INTERVAL=5

usage() {
    echo "Usage: procwatch [-i interval] <pattern>"
    exit 1
}

while getopts "i:" opt; do
    case $opt in
        i) INTERVAL="$OPTARG" ;;
        *) usage ;;
    esac
done

shift $((OPTIND - 1))

if [ $# -ne 1 ]; then
    usage
fi

PATTERN="$1"

echo "Watching for: $PATTERN (interval: ${INTERVAL}s)"
echo "Press Ctrl+C to stop"
echo ""

while true; do
    clear
    echo "=== $(date) ==="
    echo ""
    ps aux | grep -E "$PATTERN" | grep -v grep | grep -v procwatch || echo "No matching processes"
    sleep "$INTERVAL"
done
