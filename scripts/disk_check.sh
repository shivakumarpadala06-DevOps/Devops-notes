#!/bin/bash
# Warns when the main disk is more than 80% full
LIMIT=80
USAGE=$(df -P / | awk 'NR==2 {print $(NF-1)}' | tr -d '%')

if [ "$USAGE" -gt "$LIMIT" ]; then
  echo "WARNING: disk is ${USAGE}% full"
else
  echo "OK: disk is ${USAGE}% full"
fi
