mkdir -p /home/TechNova/HR /home/TechNova/Finance /home/TechNova/IT /home/TechNova/Marketing
ls /home/TechNova

touch /home/TechNova/HR/employees.txt /home/TechNova/Finance/reports.txt /home/TechNova/IT/servers.txt /home/TechNova/Marketing/campaigns.txt

ls -lR /home/TechNova

cp /home/TechNova/HR/employees.txt /home/TechNova/HR/employees_copy.txt

mv /home/TechNova/HR/employees_copy.txt /home/TechNova/IT/

mv /home/TechNova/Finance/reports.txt /home/TechNova/Finance/finance_2026.txt

rm /home/TechNova/IT/employees_copy.txt

echo "Employee 1: Ahmed Ali - HR Specialist" > /home/TechNova/HR/employees.txt

echo "Employee 2: Sara Mahmoud - Recruiter" >> /home/TechNova/HR/employees.txt

cat /home/TechNova/HR/employees.txt
ls -lR /home/TechNova
