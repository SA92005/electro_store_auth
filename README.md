Flutter 3.41.2 (stable)
Dart 3.11.0
DevTools 2.54.1
sdk: ^3.11.0

markdown
# Taske App (Flutter Authentication Demo)

## 📖 الوصف
مشروع Flutter يوضح دورة تسجيل مستخدم كاملة:
- إنشاء حساب جديد (Register)
- تسجيل الدخول (Login)
- الصفحة الرئيسية (Home)
- تسجيل الخروج (Logout)

المشروع يستخدم **Bloc (Cubit)** لإدارة الحالة، مع خدمة محاكاة (Mock AuthService) لتجربة تسجيل الدخول والتسجيل.  
⚠️ ملاحظة: التطبيق الحالي لا يستخدم Firebase فعليًا، وإنما محاكاة منطق الدخول والخروج.

---

## 🛠️ المتطلبات
- **Flutter SDK**: الإصدار المستخدم هو **3.41.2 (stable)**  
- **Dart SDK**: الإصدار المستخدم هو **3.11.0**  
- **DevTools**: الإصدار المستخدم هو **2.54.1**  
- **pubspec.yaml** يحدد البيئة:  
  ```yaml
  environment:
    sdk: ^3.11.0
🚀 طريقة التشغيل

flutter pub get
flutter run


✨ المميزات
Validation محلي باستخدام Validator.

SnackBar لعرض الأخطاء القادمة من الـ Service.

DialogHelper لعرض Loading أثناء العمليات.

BlocConsumer لإدارة الحالة (Loading, Success, Error).

Navigation كامل بين الشاشات.

Custom Widgets لإعادة الاستخدام وتوحيد الشكل.

محاكاة تسجيل الدخول: عند إدخال بيانات صحيحة، يتم الانتقال للـ Home، وعند الخطأ يظهر SnackBar.

📸 Screenshots
شاشة Register ![alt text](assets/screenshots/electro_sign_up.jpeg)

شاشة Login ![alt text](assets/screenshots/electro_sign_in.jpeg)






