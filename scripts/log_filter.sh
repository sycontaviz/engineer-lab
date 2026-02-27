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

grep "ERROR" "$LOG _FILE" | wc -l
