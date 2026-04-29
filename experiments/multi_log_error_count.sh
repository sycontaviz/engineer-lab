#!/usr/bin/env bash
shopt -s nullglob
# Description

echo "script started"

if [ -z "$1" ]; then
 echo "error: argumen pertama kosong"
 exit 1
fi

if [ ! -d "$1" ]; then
 echo "error: dir not found"
 exit 1
fi

LOG_FILES=("$1"/*.log)

echo "log files : ${#LOG_FILES[@]}"

if [ ${#LOG_FILES[@]} -eq 0 ]; then
  echo "No .log files found"
  exit 2
fi

TOTAL_ERROR=0

for file in "${LOG_FILES[@]}"; do
 COUNT=$(grep -c "ERROR" "$file")
 TOTAL_ERROR=$((TOTAL_ERROR + COUNT))
done

echo "TOTAL ERROR: $TOTAL_ERROR"

TOTAL_WARNING=0

for file in "${LOG_FILES[@]}"; do
 COUNT=$(grep -c "WARNING" "$file")
 TOTAL_WARNING=$((TOTAL_WARNING + COUNT))
done

echo "TOTAL WARNING: $TOTAL_WARNING"

