# Real-Time Chat App 💬🔥

تطبيق محادثة متطور يعتمد على تقنيات **Firebase** لتوفير تجربة مراسلة فورية وسلسة، مع نظام تسجيل دخول كامل.

## المميزات الاحترافية (Pro Features) ✨
* **تحديث لحظي (Real-time Messaging):** استخدام الـ **Snapshots** لضمان وصول الرسائل فور إرسالها دون الحاجة لتحديث الصفحة.
* **نظام هوية كامل:** تسجيل دخول ومصادقة المستخدمين باستخدام **Firebase Auth**.
* **قاعدة بيانات سحابية:** تخزين وإدارة الرسائل والمستخدمين عبر **Cloud Firestore**.
* **إدارة الحالة:** التعامل الذكي مع البيانات المتدفقة (Streams) باستخدام الـ UI.

## التقنيات المستخدمة (Tech Stack) 🛠️
* **الإطار البرمجي:** [Flutter](https://flutter.dev/)
* **قاعدة البيانات:** [Firebase Firestore](https://firebase.google.com/docs/firestore) (Real-time updates).
* **المصادقة:** [Firebase Authentication](https://firebase.google.com/docs/auth).
* **البرمجة اللحظية:** Reactive Programming باستخدام **Streams & Snapshots**.

## لقطات من التطبيق (Screenshots) 📸
| Login Screen | Live Chat Room |
| :---: | :---: |
| ![Login](https://via.placeholder.com/200x400?text=Login+UI) | ![Chat](https://via.placeholder.com/200x400?text=Real-time+Chat) |

## كيفية التشغيل (How to Run) 🚀
1. تأكد من إعداد مشروعك على **Firebase Console**.
2. أضف ملفات الإعداد (`google-services.json` للـ Android و `GoogleService-Info.plist` للـ iOS).
3. قم بتحميل المكتبات:
   ```bash
   flutter pub get