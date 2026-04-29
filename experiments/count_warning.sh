#!/usr/bin/env bash
shopt -s nullglob

# argument
DIR="$1"

# validate
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: '$DIR' is not a valid directory" >&2
    exit 1
fi

# setup
log_files=("$DIR"/*.log)

if [ "${#log_files[@]}" -eq 0 ]; then
    echo "No .log files found" >&2
    exit 2
fi
total_warn=0
max_warn=0
max_file=""

# logic
for file in "${log_files[@]}"; do
    count_warn=$(grep -c "WARN" "$file")
    echo "check: $file -> $count_warn"
    total_warn=$((total_warn + count_warn))
    if [ "$count_warn" -gt "$max_warn" ]; then
        max_warn="$count_warn"
        max_file="$file"
    fi
    echo "current max: $max_file ($max_warn)"
    echo "total warn: $total_warn"
    echo "---"
done

echo "${log_files[@]} = ${#log_files[@]} file"
echo "TOTAL WARN: $total_warn"
echo "MOST WARN FILE: $max_file ($max_warn)"
exit 0
