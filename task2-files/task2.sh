# 1. إنشاء المجلد الرئيسي ومجلدات الأقسام الأربعة مرة واحدة داخل /home/TechNova
mkdir -p /home/TechNova/HR /home/TechNova/Finance /home/TechNova/IT /home/TechNova/Marketing

# التأكد من نجاح إنشاء المجلدات وعرضها
ls /home/TechNova

# 2. إنشاء ملفات نصية فارغة داخل مجلدات الأقسام
touch /home/TechNova/HR/employees.txt /home/TechNova/Finance/reports.txt /home/TechNova/IT/servers.txt /home/TechNova/Marketing/campaigns.txt

# عرض كل الملفات والمجلدات الفرعية بالتفاصيل (الصلاحيات، الحجم، التاريخ)
ls -lR /home/TechNova

# 3. أخذ نسخة احتياطية من ملف الموظفين داخل قسم HR
cp /home/TechNova/HR/employees.txt /home/TechNova/HR/employees_copy.txt

# 4. نقل النسخة الاحتياطية من قسم HR إلى قسم IT
mv /home/TechNova/HR/employees_copy.txt /home/TechNova/IT/

# 5. تغيير اسم ملف التقارير داخل قسم Finance
mv /home/TechNova/Finance/reports.txt /home/TechNova/Finance/finance_2026.txt

# 6. حذف النسخة التي تم نقلها إلى قسم IT
rm /home/TechNova/IT/employees_copy.txt

# 7. كتابة بيانات الموظفين داخل ملف employees.txt
# استخدام (>) لكتابة السطر الأول في الملف (ويمسح أي محتوى قديم إن وجد)
echo "Employee 1: Ahmed Ali - HR Specialist" > /home/TechNova/HR/employees.txt

# استخدام (>>) لإضافة السطر الثاني في نهاية الملف دون مسح السطر الأول
echo "Employee 2: Sara Mahmoud - Recruiter" >> /home/TechNova/HR/employees.txt

# عرض محتوى ملف الموظفين للتأكد من حفظ البيانات بداخله
cat /home/TechNova/HR/employees.txt

# 8. التأكد النهائي من شكل المجلدات والملفات بعد التعديلات
ls -lR /home/TechNova
