# تطبيق الزمالك — كورس فلاتر

تطبيق صغير ليه شريط ناف بار بخمسة أرقام، وكل رقم بيفتح صفحة:

| الرقم | الصفحة | الملف |
| --- | --- | --- |
| 1 | بطاقة تعريفية للزمالك (صورة + اسم + وصف) في نص الشاشة | `lib/screens/profile_screen.dart` |
| 2 | عداد النقاط بين الأهلي والزمالك | `lib/screens/counter_screen.dart` |
| 3 | مباريات الزمالك في الدوري كمربعات ملونة + المفتاح تحتها | `lib/screens/matches_screen.dart` |
| 4 | Divider + بطاقة فيها ListTile بأيقونة بريد وإيميل | `lib/screens/card_screen.dart` |
| 5 | مربع صغير جوه مربع كبير، على يمين الصفحة | `lib/screens/squares_screen.dart` |

## التشغيل

```
flutter pub get
flutter run
```

## الملفات

```
lib/
  main.dart                       نقطة البداية (MaterialApp + عربي RTL + الخط)
  data/app_data.dart              كل البيانات الثابتة
  screens/home_screen.dart        شريط الناف بار بخمسة أرقام
  screens/profile_screen.dart     صفحة 1
  screens/counter_screen.dart     صفحة 2
  screens/matches_screen.dart     صفحة 3
  screens/card_screen.dart        صفحة 4
  screens/squares_screen.dart     صفحة 5
  widgets/team_counter_card.dart  كارت فريق واحد في العداد
assets/
  images/zamalek_logo.png         صورة الزمالك (placeholder)
  fonts/Cairo.ttf                 خط عربي
```

## البيانات

كل حاجة بتتغير موجودة في `lib/data/app_data.dart`:

1. `kZamalekLogoAsset` — صورة الزمالك (صفحة 1). تبديلها بملف بنفس الاسم في `assets/images/` كفاية، من غير كود.
2. `kZamalekName` و`kZamalekDescription` — الاسم والوصف تحت الصورة.
3. `kEmail` — الإيميل اللي بيظهر في بطاقة صفحة 4.
4. `kLeagueResults` — نتايج المباريات، الأحدث الأول. تضيف مباراة بسطر جديد، وتغيّر نتيجة بتغيير القيمة، والمربعات والمفتاح بيتظبطوا لوحدهم.

## ملاحظات

- كل الصفحات عربي واتجاهها من اليمين للشمال.
- صفحة 4 كلها `const` عشان مفيش تحذيرات في الـanalyzer.
- `IndexedStack` في الصفحة الرئيسية بيحافظ على نقاط العداد لما تتنقل بين الصفحات.
- ألوان العداد: الأهلي أحمر والزمالك أسود.
- صفحتي 3 و4 محتواهم في نص الصفحة رأسيًا.
