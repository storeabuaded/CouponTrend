# بناء APK تلقائي - مُعد لك

## ما تم إعداده

### ✅ GitHub Actions للبناء التلقائي
- ملف تكوين في `.github/workflows/build-apk.yml`
- يبني APK تلقائياً عند كل تحديث
- ينشر رابط تحميل مباشر في Releases

### ✅ الخطوات المطلوبة منك (3 دقائق فقط)

#### 1. إنشاء مستودع GitHub
في Replit:
- Tools → Git → Create GitHub repository
- اختر اسم للمستودع (مثل: coupon-trend-app)
- انقر Create repository

#### 2. إضافة Expo Token
1. اذهب إلى [expo.dev/settings/access-tokens](https://expo.dev/settings/access-tokens)
2. انقر "Create Token"  
3. اكتب اسم للتوكن (مثل: github-actions)
4. انسخ التوكن

5. في GitHub repository:
   - Settings → Secrets and variables → Actions
   - انقر "New repository secret"
   - Name: `EXPO_TOKEN`
   - Value: التوكن المنسوخ
   - انقر "Add secret"

#### 3. تشغيل البناء
- في GitHub: Actions → Build APK → Run workflow
- انتظر 5-10 دقائق
- ستجد رابط APK في Releases

## النتيجة النهائية

### رابط تحميل مباشر
سيظهر في GitHub Releases:
```
https://github.com/YOUR_USERNAME/REPO_NAME/releases/latest
```

### معلومات APK
- **الاسم**: كوبون ترند v1.0.x
- **الحجم**: ~25 MB  
- **التوافق**: Android 5.0+
- **الميزات**: 5 صفحات، واجهة عربية، RTL

## المميزات الإضافية

### التحديث التلقائي
- كل تغيير في الكود = APK جديد تلقائياً
- رقم إصدار متزايد
- وصف مفصل لكل إصدار

### سهولة المشاركة  
- رابط GitHub Releases للمستخدمين
- تحميل مباشر بدون حسابات
- معلومات واضحة عن التطبيق

## استكشاف الأخطاء

### إذا فشل البناء:
1. تحقق من صحة EXPO_TOKEN
2. تأكد من صحة ملفات التكوين
3. راجع سجل الأخطاء في Actions

### للحصول على المساعدة:
- تحقق من GitHub Actions logs
- اطلع على وثائق Expo EAS
- استخدم GitHub Issues للدعم

---

**كل شيء جاهز! تحتاج فقط إنشاء GitHub repo وإضافة Expo token.**