#!/usr/bin/env bash
shopt -s nullglob

# log_stats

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
total_warn=0
max_warn=0
max_file=""
min_warn=0
min_file=""
first=1

# logic
for file in "${log_files[@]}"; do
    count_warn=$(grep -c "WARN" "$file" 2>/dev/null)
    count_warn="${count_warn:-0}"
    total_warn=$((total_warn + count_warn))
    if [ "$count_warn" -gt "$max_warn" ]; then
        max_warn="$count_warn"
        max_file="$file"
    fi
    if [ "$first" -eq 1 ] || [ "$count_warn" -lt "$min_warn" ]; then
        min_warn="$count_warn"
        min_file="$file"
        first=0
    fi
done

# output
echo "TOTAL WARN: $total_warn"
echo "MOST WARN FILE: $max_file ($max_warn)"
echo "LEAST WARN FILE: $min_file ($min_warn)"
exit 0
