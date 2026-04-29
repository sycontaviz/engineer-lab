#!/usr/bin/env bash

levels=("INFO" "INFO" "INFO" "WARN" "ERROR")

for i in {1..5000}; do
	level="${levels[$RANDOM % ${#levels[@]}]}"
	timestamp=$(date "+%Y-%m-%d %H:%M:%S")

	if [ "$level" = "ERROR" ]; then
		echo "$timestamp [$level] Database connection failed" >&2
	elif [ "$level" = "WARN" ];  then
		echo "$timestamp [$level] High memory usage"
	else
		echo "$timestamp [$level] Request processed"
	fi
done
