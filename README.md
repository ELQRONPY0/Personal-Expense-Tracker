# Personal Expense Tracker - Flutter + Supabase

تطبيق Flutter كامل لتتبع المصروفات الشخصية مع استخدام Supabase كخلفية (Backend) للمصادقة وقاعدة البيانات والتحديثات الفورية.

## المميزات

- ✅ **المصادقة**: تسجيل الدخول والتسجيل باستخدام البريد الإلكتروني وكلمة المرور
- ✅ **إدارة المصروفات**: إضافة، تعديل، حذف، وعرض جميع المصروفات
- ✅ **التصفية**: تصفية المصروفات حسب التاريخ والفئة
- ✅ **التحليلات**: رسوم بيانية تفاعلية (Pie Chart و Bar Chart)
- ✅ **التحديثات الفورية**: تحديث تلقائي للقائمة عند إضافة أو تعديل أو حذف مصروفات
- ✅ **واجهة مستخدم حديثة**: Material Design 3

## المتطلبات الأساسية

قبل البدء، تأكد من تثبيت:

1. **Flutter SDK** (الإصدار 3.0.0 أو أحدث)
   - تحميل من: https://flutter.dev/docs/get-started/install
   - التحقق من التثبيت: `flutter doctor`

2. **Supabase Account** (حساب مجاني)
   - التسجيل من: https://supabase.com

3. **Git** (اختياري)

## خطوات الإعداد

### 1. إنشاء مشروع Supabase

1. اذهب إلى https://supabase.com وقم بتسجيل الدخول
2. انقر على **"New Project"**
3. أدخل:
   - **Project Name**: `personal-expense-tracker` (أو أي اسم تفضله)
   - **Database Password**: اختر كلمة مرور قوية واحفظها
   - **Region**: اختر أقرب منطقة لك
4. انقر على **"Create new project"** وانتظر حتى يكتمل الإعداد (قد يستغرق دقيقة أو دقيقتين)

### 2. إعداد قاعدة البيانات

1. في لوحة تحكم Supabase، اذهب إلى **SQL Editor** (في القائمة الجانبية)
2. انقر على **"New query"**
3. انسخ محتوى ملف `supabase_migration.sql` بالكامل
4. الصق المحتوى في محرر SQL
5. انقر على **"Run"** أو اضغط `Ctrl+Enter` (أو `Cmd+Enter` على Mac)
6. يجب أن ترى رسالة نجاح

### 3. تفعيل Realtime

1. في لوحة تحكم Supabase، اذهب إلى **Database** > **Replication**
2. ابحث عن جدول `expenses`
3. انقر على التبديل بجانب `expenses` لتفعيل Realtime
4. تأكد من أن الحالة أصبحت **"Active"**

### 4. الحصول على مفاتيح API

1. في لوحة تحكم Supabase، اذهب إلى **Settings** > **API**
2. ستجد:
   - **Project URL**: انسخ هذا الرابط
   - **anon public key**: انسخ هذا المفتاح (المفتاح العام)

### 5. إعداد مشروع Flutter

1. **استنساخ أو فتح المشروع**:
   ```bash
   cd "C:\Users\Data-DCS\Documents\Personal Expense Tracker"
   ```

2. **تثبيت التبعيات**:
   ```bash
   flutter pub get
   ```

3. **إنشاء ملف `.env`**:
   - انسخ ملف `.env.example` إلى `.env`
   - افتح ملف `.env` في محرر النصوص
   - استبدل `your_supabase_project_url_here` بـ Project URL من Supabase
   - استبدل `your_supabase_anon_key_here` بـ anon public key من Supabase
   
   مثال:
   ```
   SUPABASE_URL=https://abcdefghijklmnop.supabase.co
   SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYxNjIzOTAyMiwiZXhwIjoxOTMxODE1MDIyfQ.abcdefghijklmnopqrstuvwxyz1234567890
   ```

4. **إضافة ملف `.env` إلى `.gitignore`** (تم بالفعل)

### 6. تشغيل التطبيق

#### على Android Emulator أو iOS Simulator:

```bash
flutter run
```

#### على جهاز Android حقيقي:

1. فعّل **Developer Options** و **USB Debugging** على جهازك
2. وصّل الجهاز بالكمبيوتر
3. شغّل:
   ```bash
   flutter devices
   ```
4. تأكد من ظهور جهازك، ثم:
   ```bash
   flutter run
   ```

#### على جهاز iOS (يتطلب Mac):

```bash
flutter run
```

## هيكل المشروع

```
lib/
├── main.dart                 # نقطة البداية وتكوين Supabase
├── models/
│   └── expense_model.dart    # نموذج بيانات المصروف
├── services/
│   └── supabase_service.dart # خدمة Supabase (CRUD + Aggregation)
├── providers/
│   ├── auth_provider.dart    # إدارة حالة المصادقة
│   └── expense_provider.dart # إدارة حالة المصروفات
├── screens/
│   ├── login_screen.dart     # شاشة تسجيل الدخول/التسجيل
│   ├── home_screen.dart      # شاشة الرئيسية (قائمة المصروفات)
│   ├── add_edit_expense_screen.dart  # إضافة/تعديل مصروف
│   ├── analytics_screen.dart  # شاشة التحليلات والرسوم البيانية
│   └── profile_screen.dart   # شاشة الملف الشخصي
├── widgets/
│   ├── expense_item.dart     # عنصر عرض المصروف
│   └── category_selector.dart # اختيار الفئة
└── utils/
    └── constants.dart        # الثوابت (الفئات، الألوان، إلخ)
```

## اختبار التطبيق

### قائمة الاختبار اليدوي

#### 1. المصادقة
- [ ] فتح التطبيق - يجب أن تظهر شاشة تسجيل الدخول
- [ ] إنشاء حساب جديد (Sign Up)
- [ ] تسجيل الدخول بحساب موجود (Sign In)
- [ ] تسجيل الخروج من شاشة Profile

#### 2. إدارة المصروفات
- [ ] إضافة مصروف جديد (Add Expense)
- [ ] تعديل مصروف موجود (اضغط على مصروف)
- [ ] حذف مصروف (اضغط على أيقونة الحذف)
- [ ] عرض قائمة جميع المصروفات

#### 3. التصفية
- [ ] تصفية حسب التاريخ (Today, Last 7 Days, Last 30 Days, Custom Range)
- [ ] تصفية حسب الفئة (Food, Transport, إلخ)
- [ ] دمج التصفية (تاريخ + فئة)

#### 4. التحليلات
- [ ] عرض إجمالي المصروفات الشهرية
- [ ] عرض Pie Chart للفئات
- [ ] عرض Bar Chart للمصروفات اليومية
- [ ] تغيير الشهر المعروض

#### 5. التحديثات الفورية
- [ ] إضافة مصروف في جهاز/متصفح آخر - يجب أن يظهر تلقائياً
- [ ] تعديل مصروف - يجب أن يتحدث تلقائياً
- [ ] حذف مصروف - يجب أن يختفي تلقائياً

## استكشاف الأخطاء

### خطأ: "SUPABASE_URL is not defined"
- تأكد من إنشاء ملف `.env` في المجلد الرئيسي
- تأكد من كتابة المفاتيح بشكل صحيح (بدون مسافات إضافية)
- أعد تشغيل التطبيق بعد تعديل `.env`

### خطأ: "Row Level Security policy violation"
- تأكد من تشغيل ملف `supabase_migration.sql` بالكامل
- تأكد من تفعيل RLS على جدول `expenses`
- تحقق من السياسات (Policies) في Supabase Dashboard > Authentication > Policies

### خطأ: "Realtime subscription failed"
- تأكد من تفعيل Realtime على جدول `expenses`
- اذهب إلى Database > Replication في Supabase Dashboard
- تأكد من أن Realtime مفعّل لجدول `expenses`

### التطبيق لا يتحدث تلقائياً
- تحقق من اتصال الإنترنت
- تأكد من تفعيل Realtime في Supabase
- أعد تشغيل التطبيق

### خطأ في تثبيت التبعيات
```bash
flutter clean
flutter pub get
```

## الأوامر المفيدة

```bash
# فحص إعدادات Flutter
flutter doctor

# عرض الأجهزة المتاحة
flutter devices

# تشغيل التطبيق في وضع التطوير
flutter run

# بناء APK للإنتاج (Android)
flutter build apk --release

# بناء App Bundle للإنتاج (Android)
flutter build appbundle --release

# بناء iOS (يتطلب Mac)
flutter build ios --release
```

## التقنيات المستخدمة

- **Flutter**: إطار عمل تطوير التطبيقات
- **Supabase**: Backend كخدمة (BaaS) للمصادقة وقاعدة البيانات
- **Provider**: إدارة الحالة
- **fl_chart**: مكتبة الرسوم البيانية
- **flutter_dotenv**: إدارة متغيرات البيئة

## الأمان

- ✅ Row Level Security (RLS) مفعّل - المستخدمون يرون فقط بياناتهم
- ✅ المصادقة آمنة عبر Supabase Auth
- ✅ لا يتم تخزين كلمات المرور في التطبيق
- ✅ جميع الطلبات تتم عبر HTTPS

## الدعم

إذا واجهت أي مشاكل:

1. تحقق من أن جميع الخطوات تم تنفيذها بشكل صحيح
2. راجع قسم "استكشاف الأخطاء" أعلاه
3. تحقق من سجلات Supabase Dashboard
4. تحقق من سجلات Flutter: `flutter run -v`

## الترخيص

هذا المشروع مفتوح المصدر ومتاح للاستخدام الشخصي والتعليمي.

---

**تم البناء بواسطة**: Flutter + Supabase  
**الإصدار**: 1.0.0  
**تاريخ الإنشاء**: 2024

