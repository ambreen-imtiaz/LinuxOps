#!/bin/bash

# LinuxOps - System Health Monitor
# Purpose: Collect basic Linux server health information.

set -u

PROJECT_DIR="$HOME/LinuxOps"
LOG_DIR="$PROJECT_DIR/logs"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT="$LOG_DIR/health_$TIMESTAMP.log"
DISK_THRESHOLD=85
mkdir -p "$LOG_DIR"
{
    echo "======================================"
    echo "       LINUXOPS SYSTEM HEALTH"
    echo "======================================"

    echo "Hostname: $(hostname)"
    echo "Date: $(date)"
    echo "Uptime: $(uptime -p)"

    echo
} >> "$REPORT"
{
    echo "---------- CPU INFORMATION ----------"

    echo "Available CPU cores: $(nproc)"
    echo "Load Average: $(uptime | awk -F'load average:' '{print $2}')"

    echo
    echo "---------- MEMORY INFORMATION ----------"

    free -h

    echo
} >> "$REPORT"
{
    echo "---------- DISK INFORMATION ----------"

    df -hT

    echo
    echo "---------- DISK USAGE ALERTS ----------"

    df -P | awk 'NR>1 {
        usage=$5
        gsub("%", "", usage)

        if (usage >= '"$DISK_THRESHOLD"') {
            print "WARNING: " $6 " is at " usage "% capacity"
        }
        else {
            print "OK: " $6 " is at " usage "% capacity"
        }
    }'

    echo
    echo "---------- BLOCK DEVICES ----------"

    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

    echo
} >> "$REPORT"
{
    echo "---------- SERVICE HEALTH ----------"

    FAILED_SERVICES=$(systemctl --failed --no-legend --plain)

    if [[ -z "$FAILED_SERVICES" ]]; then
        echo "Status: No failed services detected."
    else
        echo "WARNING: Failed services detected!"
        echo "$FAILED_SERVICES"
    fi

    echo
} >> "$REPORT"
