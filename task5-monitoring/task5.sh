#!/bin/bash
# Task 5 - System Monitoring - TechNova

echo "=== System Info ==="
uname -a
hostname
whoami

echo "=== Logged-in Users ==="
who
w

echo "=== Running Processes ==="
ps aux | head -20

echo "=== Disk Space ==="
df -h

echo "=== Directories consuming space ==="
du -sh /home/TechNova/*
du -sh /home/TechNova/Finance /home/TechNova/HR /home/TechNova/IT

echo "=== Top 5 biggest directories ==="
du -h /home/TechNova | sort -rh | head -5
echo "All Done!"
