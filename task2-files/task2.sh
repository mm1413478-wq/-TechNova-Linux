# 1. إنشاء المجلد الرئيسي ومجلدات الأقسام الأربعة مرة واحدة
mkdir -p TechNova/HR TechNova/Finance TechNova/IT TechNova/Marketing

# التأكد من نجاح إنشاء المجلدات وعرضها
ls TechNova

# 2. إنشاء ملفات نصية فارغة داخل مجلدات الأقسام
touch TechNova/HR/employees.txt TechNova/Finance/reports.txt TechNova/IT/servers.txt TechNova/Marketing/campaigns.txt

# عرض كل الملفات والمجلدات الفرعية بالتفاصيل (الصلاحيات، الحجم، التاريخ)
ls -lR TechNova

# 3. أخذ نسخة احتياطية من ملف الموظفين داخل قسم HR
cp TechNova/HR/employees.txt TechNova/HR/employees_copy.txt

# 4. نقل النسخة الاحتياطية من قسم HR إلى قسم IT
mv TechNova/HR/employees_copy.txt TechNova/IT/

# 5. تغيير اسم ملف التقارير داخل قسم Finance
mv TechNova/Finance/reports.txt TechNova/Finance/finance_2026.txt

# 6. حذف النسخة التي تم نقلها إلى قسم IT
rm TechNova/IT/employees_copy.txt

# 7. كتابة بيانات الموظفين داخل ملف employees.txt
# استخدام (>) لكتابة السطر الأول في الملف (ويمسح أي محتوى قديم إن وجد)
echo "Employee 1: Ahmed Ali - HR Specialist" > TechNova/HR/employees.txt

# استخدام (>>) لإضافة السطر الثاني في نهاية الملف دون مسح السطر الأول
echo "Employee 2: Sara Mahmoud - Recruiter" >> TechNova/HR/employees.txt

# عرض محتوى ملف الموظفين للتأكد من حفظ البيانات بداخله
cat TechNova/HR/employees.txt

# 8. التأكد النهائي من شكل المجلدات والملفات بعد التعديلات
ls -lR TechNova
