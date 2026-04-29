#!/usr/bin/env bash
shopt -s nullglob

#argumen
DIR="$1"

#validation
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>"
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "ERROR: $1 is not a valid dir"
    exit 1
fi

#setup
LOG_FILES=("$DIR"/*.log)

if [ ${#LOG_FILES[@]} -eq 0 ]; then
    echo " no log files found"
    exit 2
fi

#logic + output
for file in "${LOG_FILES[@]}"; do
    if grep -q "ERROR" "$file"; then
    echo "$file"
    fi
done



exit 0
