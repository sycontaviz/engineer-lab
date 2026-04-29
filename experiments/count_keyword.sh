#!/usr/bin/env bash
shopt -s nullglob

# argument
DIR="$1"

# validate
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: $0 <dir> [keyword]" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: $DIR is not a valid dir" >&2
    exit 1
fi

# setup
log_files=("$DIR"/*.log)

if [ "${#log_files[@]}" -eq 0 ]; then
    echo "No .log files found" >&2
    exit 2
fi
total_count=0
keyword="${2:-ERROR}"

# logic
for file in "${log_files[@]}"; do
    count=$(grep -c "$keyword" "$file")
    total_count=$((total_count + count))
done

# output
echo "TOTAL $keyword: $total_count"

exit 0
