# إعداد ملف .env

لإعداد ملف `.env`، اتبع الخطوات التالية:

1. **أنشئ ملف جديد** باسم `.env` في المجلد الرئيسي للمشروع

2. **انسخ المحتوى التالي** إلى الملف:

```
SUPABASE_URL=your_supabase_project_url_here
SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

3. **استبدل القيم** بالمفاتيح الفعلية من Supabase:
   - `your_supabase_project_url_here`: Project URL من Supabase Dashboard > Settings > API
   - `your_supabase_anon_key_here`: anon public key من Supabase Dashboard > Settings > API

4. **مثال على الملف النهائي**:

```
SUPABASE_URL=https://abcdefghijklmnop.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYxNjIzOTAyMiwiZXhwIjoxOTMxODE1MDIyfQ.abcdefghijklmnopqrstuvwxyz1234567890
```

**ملاحظة مهمة**: 
- لا تضع مسافات حول علامة `=`
- لا تضع علامات اقتباس حول القيم
- تأكد من عدم وجود مسافات في نهاية السطور

