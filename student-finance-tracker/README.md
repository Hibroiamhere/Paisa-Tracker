# 🦉 Paisa Tracker

A beautiful, fully-featured finance tracker for Indian students. Track kharcha, aamdani, budget, goals, udhaar — all on your phone. **By TheOwl.**

## 📥 Install
Copy `PaisaTracker.apk` to your Android phone → tap → allow "Install from unknown sources". Create a 4-digit PIN on first open.

## ✨ Features

### Core
- 💰 Income & expense tracking with 14 Indian categories (Chai, PG rent, Recharge, Petrol, Tuition, Pocket money, Scholarship...)
- 🔒 4-digit PIN lock, auto-lock when app goes to background
- 🌗 Dark mode / Light mode toggle
- 💾 100% on-device storage — no internet, no account
- 📱 Responsive — works on every screen size, small phones to tablets

### Advanced
- 📅 **Calendar view** — tap any date to see that day's transactions, daily totals shown on each date
- 🔁 **Recurring transactions** — monthly rent, weekly subscriptions, EMI auto-adds itself
- 🤝 **Udhaar / Debts** — track "maine diya" and "maine liya" with names, settle when paid
- 💳 **Multiple wallets** — Cash, UPI, Bank, add your own (Paytm, GPay etc.)
- 👁️ **Hide balance** — tap the eye to mask all amounts
- 🔍 **Search** all transactions instantly
- 🔔 **Bill reminders** with overdue alerts

### Stats & Planning
- 📊 Week / Month / Year stats
- Category spending chart, income-vs-expense trend line
- Top 5 expenses ranking
- 🎯 Monthly budget with colour warnings (green/orange/red)
- 🏆 Savings goals with progress & days-left

### Backup
- ☁️ **Google Drive backup** — generates backup file and opens the share sheet so you can save it directly to Drive (or Gmail, WhatsApp, etc.)
- 💾 Local backup as JSON + CSV
- 📥 Restore from any backup file
- Screenshots & app-switcher preview blocked automatically

### India-first
- Currency defaults to ₹ INR, Indian number formatting (lakhs/crores)
- Hinglish messages throughout
- Categories built for student life

## 🛠️ Tech
- Apache Cordova (HTML/CSS/JS → native APK)
- Vanilla JS, no frameworks
- Custom Canvas charts
- localStorage on-device
- FLAG_SECURE privacy plugin (screenshot blocking)
- Min SDK 22 (Android 5.1+)
- APK size: ~3.6 MB

## 🔨 Build
```bash
export JAVA_HOME=/path/to/jdk-17
export ANDROID_HOME=/path/to/android-sdk
cd student-finance-tracker
npm install
cordova platform add android
cordova plugin add /path/to/cordova-plugin-privacyscreen   # for screenshot blocking
cordova build android --debug
```

## 📂 Structure
```
student-finance-tracker/
├── config.xml
├── package.json
├── build.sh
└── www/
    ├── index.html
    ├── css/style.css
    └── js/{storage,chart,app}.js
```

---
Made with care in India 🇮🇳 by **TheOwl** 🦉
