#!/usr/bin/env bash
shopt -s nullglob

# count_error_lines

# argument
DIR="$1"

# validation
if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <dir> [keyword]" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: $DIR is not a valid dir" >&2
    exit 1
fi
KEYWORD="${2:-ERROR}"

# setup
LOG_FILES=("$DIR"/*.log)

if [ "${#LOG_FILES[@]}" -eq 0 ]; then
    echo "No .log files found" >&2
    exit 2
fi
TOTAL_COUNT=0

# logic
for file in "${LOG_FILES[@]}"; do
    COUNT=$(grep -c "$KEYWORD" "$file")
    TOTAL_COUNT=$((TOTAL_COUNT + COUNT))
done

#output
echo "TOTAL $KEYWORD: $TOTAL_COUNT"
exit 0
