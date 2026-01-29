# Personal Expense Tracker — ملخص للمحفظة

## نظرة عامة

**Personal Expense Tracker** تطبيق جوال مبني بـ **Flutter** لتتبع المصروفات الشخصية وإدارتها. يدعم **Android** و **Web**، ويعتمد على **Supabase** كـ Backend للتوثيق وقاعدة البيانات والـ Realtime.

---

## الميزات الرئيسية

- **توثيق المستخدم (Auth)**  
  - تسجيل دخول وإنشاء حساب بالبريد وكلمة المرور  
  - إدارة الجلسة وحماية البيانات حسب المستخدم  

- **إدارة المصروفات (CRUD)**  
  - إضافة، تعديل، وحذف مصروفات  
  - تصنيفات: Food, Transport, Rent, Bills, Shopping, Other  
  - مبلغ، تاريخ، وملاحظة اختيارية لكل مصروف  

- **الفلاتر والبحث**  
  - تصفية حسب الفترة: Today، Last 7 Days، Last 30 Days، Custom Range  
  - تصفية حسب الفئة (Category)  
  - عرض المصروفات مجمّعة حسب التاريخ  

- **لوحة التحليلات (Analytics)**  
  - إجمالي المصروفات الشهرية  
  - رسوم بيانية (Pie Chart) لتوزيع المصروفات حسب الفئة  
  - رسوم بيانية (Bar Chart) للمصروفات اليومية خلال الشهر  
  - اختيار شهر وسنة للتحليل  

- **المزامنة الفورية (Realtime)**  
  - تحديث قائمة المصروفات تلقائياً عند الإضافة/التعديل/الحذف (من التطبيق أو من لوحة Supabase)  

- **واجهة مستخدم (UI/UX)**  
  - Material Design 3  
  - ألوان متدرجة (Indigo / Purple)  
  - شاشات: تسجيل الدخول، الصفحة الرئيسية، إضافة/تعديل مصروف، التحليلات، الملف الشخصي  

---

## التقنيات المستخدمة

| التقنية | الاستخدام |
|--------|----------|
| **Flutter** | تطبيق متعدد المنصات (Android, Web) |
| **Dart** | لغة البرمجة |
| **Supabase** | Backend: Auth، PostgreSQL، Realtime |
| **Provider** | إدارة الحالة (State Management) |
| **fl_chart** | الرسوم البيانية |
| **flutter_dotenv** | متغيرات البيئة (مثل مفاتيح Supabase) |
| **intl** | تنسيق التواريخ والعملات |

---

## هيكل المشروع (مختصر)

```
lib/
├── main.dart                 # نقطة البداية، ثيم التطبيق، AuthWrapper
├── models/
│   └── expense_model.dart    # نموذج المصروف
├── providers/
│   ├── auth_provider.dart    # منطق التوثيق
│   └── expense_provider.dart # منطق المصروفات + Realtime
├── screens/
│   ├── login_screen.dart     # تسجيل الدخول / إنشاء حساب
│   ├── home_screen.dart      # الصفحة الرئيسية وقائمة المصروفات
│   ├── add_edit_expense_screen.dart  # إضافة / تعديل مصروف
│   ├── analytics_screen.dart # التحليلات والرسوم البيانية
│   └── profile_screen.dart   # الملف الشخصي وتسجيل الخروج
├── services/
│   └── supabase_service.dart # استدعاءات Supabase (Auth + CRUD + Realtime)
├── utils/
│   └── constants.dart        # الثوابت (فئات، ألوان، خيارات فلترة)
└── widgets/
    ├── category_selector.dart
    └── expense_item.dart
```

---

## ملخص قصير (للاستخدام في المحفظة)

> **Personal Expense Tracker** — تطبيق Flutter لتتبع المصروفات الشخصية. يتضمن تسجيل دخول بالبريد وكلمة المرور عبر Supabase، إضافة وتعديل وحذف المصروفات مع تصنيفات وفلاتر زمنية، ولوحة تحليلات برسوم بيانية (Pie & Bar). يستخدم Provider لإدارة الحالة و Supabase Realtime للمزامنة الفورية. واجهة Material 3 بألوان متدرجة.

---

## نقاط قوة مناسبة للمحفظة

1. **Full-stack mobile**: Flutter + Supabase (Auth، DB، Realtime).  
2. **State management**: Provider مع فصل واضح بين UI و Business logic.  
3. **Realtime sync**: تحديث فوري للمصروفات عبر Supabase Realtime.  
4. **Data visualization**: تحليلات شهرية ورسوم بيانية (fl_chart).  
5. **Filtering & UX**: فلاتر تاريخية وفئات، وواجهة مرتبة وسهلة الاستخدام.

---

*يمكنك نسخ الأقسام المناسبة (مثل "ملخص قصير" أو "الميزات الرئيسية") ولصقها في وصف المشروع في المحفظة، أو ربط هذا الملف كتوثيق إضافي.*
