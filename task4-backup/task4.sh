 # Task 4 - Search and Backup
#!/bin/bash
# Task 4 - Searching & Backup - Based on Task 1,2,3
# TechNova

echo "=== TechNova Structure from Previous Tasks ==="
ls -lR /home/TechNova
id ahmed
id sara
id omar

echo ""
echo "=== 1. Search for lost file with find ==="
# الملف الضايع هو salary.txt بتاع Finance اللي عملناه في تاسك 2
echo "--- Where is salary.txt? ---"
find /home/TechNova -name "salary.txt"

echo ""
echo "--- All files created in Task 2 ---"
find /home/TechNova -type f -name "*.txt"

echo ""
echo "--- Files in Finance only ---"
find /home/TechNova/Finance -type f

echo ""
echo "--- Files owned by omar ---"
find /home/TechNova -user omar

# 2. تدور على كلمة جوه ملف بـ grep
echo ""
echo "=== 2. Search for word inside file with grep ==="
echo "--- Search TechNova in files from Task 2 ---"
grep -r "TechNova" /home/TechNova/

echo ""
echo "--- Search Salary in Finance/salary.txt ---"
grep -r "Salary" /home/TechNova/Finance/salary.txt

echo ""
echo "--- Search Employees in HR/employees.txt ---"
grep -r "Employees" /home/TechNova/HR/employees.txt

echo ""
echo "--- Search Report in IT/report.txt ---"
grep -rn "Report" /home/TechNova/IT/report.txt

# 3. Backup خصوصا Finance اللي عملنا عليه صلاحيات في تاسك 3
echo ""
echo "=== 3. Backup Finance (Sensitive - from Task 3) ==="
mkdir -p /home/TechNova/Backup

# نتأكد الأول ان صلاحيات Finance لسه 770 زي تاسك 3
ls -ld /home/TechNova/Finance

# نعمل Backup لـ Finance بس لانه أهم واحد
tar -czvf /home/TechNova/Backup/finance_backup.tar.gz /home/TechNova/Finance

echo ""
echo "=== 4. Backup All Company from Task 2 ==="
tar -czvf /home/TechNova/Backup/technova_full_backup.tar.gz /home/TechNova/IT /home/TechNova/HR /home/TechNova/Finance

echo ""
echo "=== 5. Verify Backup ==="
ls -lh /home/TechNova/Backup/
tar -tzvf /home/TechNova/Backup/finance_backup.tar.gz

echo ""
echo "=== Task 4 Done - Based on Task 1,2,3 ==="
