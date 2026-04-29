#!/usr/bin/env bash
shopt -s nullglob
# error_summary

# argument
DIR="$1"

#validate
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>" >&2
    exit 1
fi
if [ ! -d "$DIR" ]; then
    echo "Error: '$DIR' is not a valid dir"
    exit 1
fi

# setup
log_files=("$DIR"/*.log)

if [ "${#log_files[@]}" -eq 0 ]; then
    echo "No .log files found"
    exit 1
fi
total_error=0
total_warn=0
total_info=0

# logic
for file in "${log_files[@]}"; do
    count_error=$(grep -h "ERROR" "$file" |  wc -l)
    count_warn=$(grep -h "WARN" "$file" | wc -l)
    count_info=$(grep "INFO" "$file" | wc -l)
    total_error=$((total_error + count_error))
    total_warn=$((total_warn + count_warn))
    total_info=$((total_info + count_info))
done

echo "ERROR: $total_error"
echo "WARN: $total_warn"
echo "INFO: $total_info"

exit 0
