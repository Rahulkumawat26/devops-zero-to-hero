#!/bin/bash

echo "===== System Information ====="
echo "Hostname : $(hostname)"
echo "User : $USER"
echo "Current Date : $(date)"
echo "Uptime : $(uptime -p)"
echo "Kernel : $(uname -r)"
echo "Memory Usage : "
free -h
echo "Disk Usage : "
df -h /
echo "=============================="
