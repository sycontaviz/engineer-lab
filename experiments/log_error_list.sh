#!/usr/bin/env bash
shopt -s nullglob

DIR="$1"
LOG_FILES=("$DIR"/*.log)

if [ ! -d "$DIR" ]; then
 echo "directory not found"
 exit 1
fi

if [ ${#LOG_FILES[@]} -eq 0 ]; then
 echo "no log files"
 exit 2
fi

TOTAL_ERROR=0

for file in "${LOG_FILES[@]}"; do
 COUNT=$(grep -c "ERROR" "$file")
 echo "$LOG_FILES : $COUNT"
 TOTAL_ERROR=$((TOTAL_ERROR + COUNT))
done

echo "TOTAL ERROR: $TOTAL_ERROR"
