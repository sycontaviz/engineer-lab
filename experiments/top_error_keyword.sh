#!/usr/bin/env bash
shopt -s nullglob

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
    echo "No .log files found"
    exit 2
fi

# logic
grep -hEo "ERROR|WARN|INFO" "${log_files[@]}"\
| sort\
| uniq -c\
| sort -nr\
| head -n 1\
|awk '{print "MOST FREQUENT: "$2" ("$DIR")"}'

exit 0
