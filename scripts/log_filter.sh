#!/usr/bin/env bash
# Description:
# Count ERROR lines in log file
#
# Usage:
# ./log_filter.sh <log_file>

if [ "$#" -ne 1 ]; then
  echo "Error: exactly 1 argument required"
  echo "Usage: ./log_filter.sh <log_file>"
  exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
  echo : "Error: file '$LOG_FILE' not found"
  exit 1
fi

ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
 echo "ERROR: $ERROR_COUNT"
WARNING_COUNT=$(grep -c "WARNING" "$LOG_FILE")
 echo "WARNING: $WARNING_COUNT"
