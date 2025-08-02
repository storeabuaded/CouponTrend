#!/bin/bash

# Coupon Trend Mobile App Builder
# Builds APK automatically using Expo EAS

echo "🚀 بناء تطبيق كوبون ترند..."

# Check if we're in the mobile app directory
if [ ! -d "coupon-trend-native" ]; then
    echo "❌ مجلد التطبيق غير موجود"
    exit 1
fi

cd coupon-trend-native

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "📦 تثبيت dependencies..."
    npm install
fi

# Check if EAS CLI is available
if ! command -v eas &> /dev/null; then
    echo "📥 تثبيت Expo EAS CLI..."
    npm install -g @expo/eas-cli
fi

# Login to Expo (requires user interaction)
echo "🔐 تسجيل الدخول إلى Expo..."
eas login

# Configure EAS if needed
if [ ! -f "eas.json" ]; then
    echo "⚙️ إعداد EAS..."
    eas build:configure
fi

# Build APK
echo "🔨 بناء APK..."
eas build --platform android --profile preview --wait

echo "✅ تم بناء APK بنجاح!"
echo "🔗 يمكنك العثور على رابط التحميل في Expo dashboard"
echo "📱 أو استخدم: eas build:list للحصول على آخر الإصدارات"