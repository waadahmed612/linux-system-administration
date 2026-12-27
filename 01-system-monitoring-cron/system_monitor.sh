#!/bin/bash
# Simple system monitoring script
LOG_FILE="/tmp/monitor.log"

echo "=== System Monitor Report ===" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "Disk Usage:" >> "$LOG_FILE"
df -h / >> "$LOG_FILE"
echo "Memory Usage:" >> "$LOG_FILE"
free -h >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
