#!/usr/bin/env bash
shopt -s nullglob

DIR="$1"

#validasi
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "ERROR: $DIR is not a valid dir" >&2
    exit 1
fi

#setup
LOG_FILES=("$DIR"/*.log)
TOTAL_LINES=0

#logic
for file in "${LOG_FILES[@]}"; do
    LINES=$( wc -l < "$file")
    TOTAL_LINES=$((TOTAL_LINES + LINES))
done

#output
echo "TOTAL LINES LOG: $TOTAL_LINES"

exit 0
