
# Task 5 - System Monitoring - TechNova
#!/bin/bash
echo "=========================================="
echo "  TechNova - System Monitoring"
echo "=========================================="

echo ""
echo "=== 1. System Info - uname ==="
uname -a
hostname
whoami
date

echo ""
echo "=== 2. Who is logged in - who ==="
who
w
echo "--- Check TechNova Users from Task 1 ---"
id ahmed
id sara
id omar

echo ""
echo "=== 3. Running Processes - ps & top ==="
ps aux | head -20
echo ""
echo "--- Top Processes ---"
top -b -n 1 | head -20

echo ""
echo "=== 4. Disk Space - df ==="
df -h

echo ""
echo "=== 5. Directories Size - du ==="
echo "--- Size of TechNova folders from Task 2 ---"
du -sh /home/TechNova/*
du -sh /home/TechNova/IT /home/TechNova/HR /home/TechNova/Finance

echo ""
echo "--- Size of Backup from Task 4 ---"
du -sh /home/TechNova/Backup/*
ls -lh /home/TechNova/Backup/

echo ""
echo "=== 6. Check Permissions from Task 3 ==="
ls -ld /home/TechNova/IT /home/TechNova/HR /home/TechNova/Finance
ls -l /home/TechNova/Finance/

echo ""
echo "=== 7. Top 5 Biggest Directories ==="
du -h /home/TechNova | sort -rh | head -5

echo ""
echo "=========================================="
echo " Monitoring Done!"
echo "=========================================="
