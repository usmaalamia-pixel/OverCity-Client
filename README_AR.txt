بناء عميل Over City
==================
1. أنشئ حساباً على github.com ثم مستودعاً جديداً Public (مجاني، ورخصة GPL تطلب نشر السورس).
2. فك الضغط، ثم في المستودع اختر Add file > Upload files واسحب كل محتويات هذا المجلد.
   تأكد أن الملف .github/workflows/build.yml ظهر في المستودع.
   إن لم يظهر: Add file > Create new file، اكتب هذا المسار كاملاً والصق محتوى الملف.
3. افتح تبويب Actions > Build Over City Client > Run workflow.
4. انتظر حتى تظهر علامة خضراء (قد يستغرق ساعة أو أكثر)، ثم نزّل OverCity-Client من Artifacts.
5. ضع OverCity-Client.zip بجانب Install_OverCity_Client.bat (في مجلد اللانشر) وشغّل الملف.
6. عند أول تشغيل سيطلب العميل مجلد GTA San Andreas.
   إن ظهر خطأ DLL ناقص: ثبّت الملفات الموجودة في C:\OverCity\MTA\redist و Visual C++ Redistributable (x86).

مهم
- هذا البناء من نوع CUSTOM: بدون مكافحة الغش، ويتصل فقط بسيرفر مبني من نفس السورس
  (الموجود في C:\OverCity\MTA\server). سيرفرك الحالي 5.83.157.54:11006 إذا كان سيرفر MTA رسمياً
  فسيرفض هذا العميل.
- قبل نشره للاعبين اقرأ: https://wiki.multitheftauto.com/wiki/Forks
  (نوع البناء UNSTABLE مع netc.dll الخاص بالـ forks).
- لا تشغّله مع MTA رسمي من نفس الإصدار على نفس الجهاز: يتشاركان إعدادات الريجستري.
