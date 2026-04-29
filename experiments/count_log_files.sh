#!/usr/bin/env bash
shopt -s nullglob

#validation
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <dir>"
    exit 1
fi

DIR="$1"

if [ ! -d "$DIR" ]; then
    echo "ERROR: '$DIR' is not a valid dir"
    exit 1
fi

#setup
LOG_FILES=("$DIR"/*.log)


#output
echo "LOG FILES: ${#LOG_FILES[@]}"

exit 0
