#!/usr/bin/env bash
shopt -s nullglob
# most_error_file

# argument
DIR="$1"

# validate
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: '$DIR' is not a valid dir" >&2
    exit 1
fi

# setup
log_files=("$DIR"/*.log)
if [ "${#log_files[@]}" -eq 0 ]; then
    echo "No .log files found" >&2
    exit 2
fi
max_error=0
max_file=""

# logic
for file in "${log_files[@]}"; do
    count=$(grep -c "ERROR" "$file")
    if [ "$count" -gt "$max_error" ]; then
        max_error="$count"
        max_file="$file"
    fi
done

echo "MOST ERROR FILE: $max_file ($max_error)"

exit 0
