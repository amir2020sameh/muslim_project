# Muslim App

مشروع Flutter. الـ workflow في `.github/workflows/build.yml` بينشئ مشروع أندرويد/iOS تلقائياً حوالين `lib/`،
فمش محتاج ترفع غير الموجود هنا.

## الرفع
1. امسح من الـ repo القديم أي ملفات `lib/*.dart` و `.github/workflows/build.yml` قديمة (أو اتركها، هتتبدّل بنفس الأسماء).
2. ارفع كل محتويات هذا المجلد في جذر الـ repo على فرع `main` (لازم `.github` و `lib` يبقوا في الجذر).
3. اختياري: ملف `sounds/links.txt` (لو عندك) خليه زي ما هو في الـ repo، مش هنلمسه.

الملفات في `lib/`: `main.dart` + `part_a` .. `part_d` + `part_tasmee` (كلهم لازم يتوجدوا).
المخرجات: APK وملف iOS (غير موقّع) في صفحة Releases.
