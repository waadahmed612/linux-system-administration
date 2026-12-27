#!/bin/bash
# Extract ERROR lines, remove timestamps, convert to lowercase, and count unique errors
LOG_FILE="${1:-sample-system.log}"

grep "ERROR" "$LOG_FILE" \
  | sed 's/\[[0-9-]* [0-9:]*\] //' \
  | tr 'A-Z' 'a-z' \
  | sort \
  | uniq -c
