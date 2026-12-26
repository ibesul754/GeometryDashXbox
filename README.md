# WarioWare Gold

مصدر مشغّل أندرويد بواجهة عربية عمودية لحزمة `com.basil.wariowaregold`. يتيح المشغّل اختيار مجلد البيانات وملف اللعبة وحفظ الاختيار وضبط إعدادات العرض والصوت قبل فتح شاشة المحاكاة.

## ملفات المشروع

- [LaunchActivity.java](launcher-src/com/basil/wariowaregold/LaunchActivity.java) يضم واجهة المشغّل ومنطق اختيار الملفات والإعدادات.
- [AndroidManifest.xml](azahar/AndroidManifest.xml) يعرّف الحزمة والأنشطة والأذونات.
- [EmulationActivity.smali](azahar/EmulationActivity.smali) يضم نشاط المحاكاة بصيغة Smali.

## حالة البناء

هذه نسخة جزئية من المصدر مأخوذة من حزمة التسليم. يحتاج بناء تطبيق كامل إلى بقية مشروع المحاكي ومكتباته وموارده وملفات البناء. لا يضم المستودع أي ملف لعبة أو APK أو مفتاح توقيع.

الملفات المرتبطة بمحاكي [Azahar](https://github.com/azahar-emu/azahar) مبنية على إصدار Vanilla 2126.2 بحسب حزمة التسليم. يخضع كود المحاكي لترخيص [GPL الإصدار الثاني أو أحدث](azahar/COPYING).
