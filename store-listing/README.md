# رفيق — ملفات المتجر والنشر

## 1) مفتاح التوقيع (مهم جداً — احتفظ به للأبد)

- الملف: `rafiq-release.keystore` (عندك أنت فقط — **لا ترفعه على GitHub أبداً**)
- الاسم المستعار (alias): `rafiq`
- كلمة سر المخزن والمفتاح: **كلمة سر جديدة وقوية، محفوظة عندك أنت فقط — لا تكتبها هنا أبداً ولا في أي ملف على المستودع**
- لو ضاع المفتاح ده، Google Play مش هتقبل أي تحديث للتطبيق بنفس الحزمة أبداً.

## 2) أسرار GitHub المطلوبة للبناء الموقّع

من صفحة المستودع: Settings → Secrets and variables → Actions → New repository secret:

| الاسم | القيمة |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | ناتج الأمر: `base64 -w0 rafiq-release.keystore` |
| `KEYSTORE_PASSWORD` | كلمة سر المخزن (الجديدة) |
| `KEY_PASSWORD` | كلمة سر المفتاح (الجديدة) |

بعدها شغّل من تبويب Actions: **Build Rafiq Release (signed)** → Run workflow، وهينزّل `app-release.aab` (للمتجر) و `app-release.apk` (للتثبيت المباشر).

## 3) حساب Google Play

- النشر على Google Play محتاج حساب مطوّر (25 دولار مرة واحدة) — دي الرسوم الوحيدة في كل المشروع.
- حزمة التطبيق: `com.arafat.rafiq`

## 4) ملفات المتجر الجاهزة

- `store-listing/description-ar.txt` — الوصف الكامل بالعربي
- `store-listing/short-description-ar.txt` — الوصف القصير (80 حرف)
- `store-listing/privacy-policy-ar.md` — سياسة الخصوصية (مطلوبة من Google Play)
- `resources/icon-512.png` — أيقونة 512×512 (مطلوبة للمتجر)
- لقطات الشاشة: خدها من موبايلك بعد تثبيت الـ APK (الشاشة الرئيسية، القرآن، الأذكار، القبلة) — مقاس 1080×1920.
