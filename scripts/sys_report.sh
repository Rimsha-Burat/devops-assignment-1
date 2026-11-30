#!/bin/bash

echo "===== SYSTEM REPORT ====="

echo "Date and Time:"
date

echo "Hostname:"
hostname

echo "System Information:"
uname -a

echo "System Uptime:"
uptime

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "===== REPORT COMPLETE ====="
