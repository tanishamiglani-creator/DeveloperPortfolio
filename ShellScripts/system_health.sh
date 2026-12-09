#!/bin/bash
# System Health & Resource Monitor Script
# Author: Tanisha Miglani

echo "=========================================="
echo "      SYSTEM HEALTH MONITOR REPORT        "
echo "=========================================="
echo "Hostname   : $(hostname)"
echo "User       : $(whoami)"
echo "Date/Time  : $(date)"
echo "Uptime     : $(uptime -p)"
echo "------------------------------------------"

# CPU Load
echo "CPU Load Average: $(cat /proc/loadavg | awk '{print $1, $2, $3}')"

# Memory Usage
echo -e "\n[Memory Status]"
free -h | awk 'NR==1 || NR==2 {print}'

# Disk Usage Check
echo -e "\n[Disk Usage (/)]"
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
df -h / | awk 'NR==1 || NR==2 {print}'

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is critical (${DISK_USAGE}%)!"
else
    echo "STATUS: Disk usage is healthy (${DISK_USAGE}%)."
fi

echo "=========================================="
