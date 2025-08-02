# طريقة بناء APK من Replit مباشرة

## المشكلة الحالية
لا يمكن تثبيت `@expo/eas-cli` في بيئة Replit المحدودة.

## الحل البديل - استخدام جهازك الشخصي

### 1. على الكمبيوتر أو الموبايل:

#### أ) تحميل المشروع:
1. اذهب إلى قسم Files في Replit
2. حدد مجلد `coupon-trend-native` 
3. انقر Download أو Download as ZIP

#### ب) على جهازك:
```bash
# فتح Terminal أو Command Prompt
npm install -g @expo/eas-cli
eas login
# (أدخل بيانات حساب expo.dev الذي أنشأته)

# استخراج الملفات المحملة والانتقال إليها
cd coupon-trend-native
npm install

# بناء APK
eas build --platform android --profile preview
```

### 2. باستخدام GitHub (الأسهل):

#### أ) إنشاء مستودع GitHub:
1. في Replit: Tools → Git → Create GitHub repo
2. Push المشروع إلى GitHub

#### ب) على جهازك:
```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
cd YOUR_REPO_NAME/coupon-trend-native
npm install -g @expo/eas-cli
eas login
npm install
eas build --platform android --profile preview
```

### 3. استخدام Replit Shell (تجريبي):

#### في Replit Shell:
```bash
# الانتقال للمجلد
cd coupon-trend-native

# تثبيت Node modules محلياً  
npm install

# تثبيت EAS CLI محلياً (بدون -g)
npx @expo/eas-cli@latest login

# بناء APK
npx @expo/eas-cli@latest build --platform android --profile preview
```

## الطريقة الموصى بها

**استخدم جهازك الشخصي** لأن:
- Replit لديه قيود على تثبيت packages عالمياً
- EAS CLI يحتاج صلاحيات إضافية
- البناء يتطلب موارد كثيرة

## نتيجة البناء
بعد 5-10 دقائق ستحصل على:
- رابط تحميل APK مباشر
- مثال: `https://expo.dev/artifacts/eas/abc123xyz.apk`
- حجم الملف: ~25 MB

## البديل السريع - Expo Go

إذا كنت تريد تجربة فورية:
1. حمل تطبيق Expo Go على هاتفك
2. في Replit Shell: `cd coupon-trend-native && npx expo start`
3. امسح QR Code بتطبيق Expo Go

---

**خلاصة**: أفضل طريقة هي تحميل المشروع واستخدام جهازك الشخصي لبناء APK.