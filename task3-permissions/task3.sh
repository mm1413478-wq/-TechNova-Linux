#!/bin/bash
# Task 3 - Permissions and Access Control - TechNova

echo "=== 1. Change Group Owner for each directory ==="
sudo chgrp IT /home/TechNova/IT
sudo chgrp HR /home/TechNova/HR
sudo chgrp Finance /home/TechNova/Finance

echo "=== 2. Set Permissions 770 ==="
# 7 للـ Owner، 7 للـ Group، 0 للـ Others يعني محدش بره الجروب يفتح
sudo chmod 770 /home/TechNova/IT
sudo chmod 770 /home/TechNova/HR
sudo chmod 770 /home/TechNova/Finance

echo "=== 3. Set Permissions for files inside ==="
sudo chmod 660 /home/TechNova/IT/*
sudo chmod 660 /home/TechNova/HR/*
sudo chmod 660 /home/TechNova/Finance/*

echo "=== 4. Finance is more sensitive - Extra protection ==="
# نخلي Finance محدش يعدي عليه غير الجروب بتاعه بس
sudo chmod 770 /home/TechNova/Finance
sudo chmod 640 /home/TechNova/Finance/salary.txt

echo "=== 5. Verify Permissions ==="
ls -ld /home/TechNova/IT /home/TechNova/HR /home/TechNova/Finance
ls -l /home/TechNova/IT/
ls -l /home/TechNova/HR/
ls -l /home/TechNova/Finance/

echo "=== 6. Verify Users and Groups ==="
id ahmed
id sara
id omar
groups ahmed
groups sara
groups omar

echo "=== Permissions Done! ==="
