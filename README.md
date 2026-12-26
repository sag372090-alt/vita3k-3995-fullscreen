# Vita3K 3995 fullscreen fix for AYN Thor

**حل ملء الشاشة لمحاكي Vita3K 3995 على أجهزة AYN Thor**

[English](#english) | [العربية](#العربية)

| Before (official 3995) / قبل (النسخة الرسمية) | After (this build) / بعد (هذه النسخة) |
| --- | --- |
| ![Black strips cover the top and bottom of the game / شريطين سود يغطون أعلى اللعبة وأسفلها](images/before.png) | ![The game fills the whole screen / اللعبة تملأ الشاشة كاملة](images/after.png) |

*Tales from Space: Mutant Blobs Attack on the AYN Thor. Game artwork belongs to its owners and is not
covered by this repository's license.*

*الصورتين من لعبة Mutant Blobs Attack على AYN Thor. رسومات اللعبة ملك لأصحابها، ورخصة هذا المشروع ما تشملها.*

# English

Unofficial build of [Vita3K](https://github.com/Vita3K/Vita3K) `v0.2.1 3995-6e52f1ce` that keeps the
Android status bar and navigation bar hidden. It is a fix for AYN Thor consoles where those bars stay
on screen and cover the top and bottom of the game
([issue 3893](https://github.com/Vita3K/Vita3K/issues/3893)).

Not made or supported by the Vita3K team, so please do not report problems with this build to them.

## Tested device

| | |
| --- | --- |
| Console | AYN Thor |
| Chip | Snapdragon 8 Gen 2 (QCS8550), Adreno 740 |
| Memory / storage | 16 GB / 512 GB |
| Screens | Top 1920x1080, bottom 1240x1080 |
| System | Android 13, `Thor_V1.0.0.377_20260206` |
| Games | Rayman Legends, Tales from Space: Mutant Blobs Attack |

This is the only console it was tested on. It should suit other Thor consoles with the same problem,
but other models and system versions are untested.

## Install

**New to Vita3K**

1. Download [`vita3k-3995-fullscreen.apk`](../../raw/main/vita3k-3995-fullscreen.apk) on the Thor.
2. Open it, and allow installing from that app if Android asks.
3. Open Vita3K and finish its setup. Firmware and games are not included.

**Already using Vita3K**

Android will not install this over the official app because the signature is different, and
**uninstalling the official app deletes your games and saves**. Back up first. With
[adb](https://developer.android.com/tools/adb) on a computer:

1. Close Vita3K, then copy its data and check that the copy holds your files:

   ```sh
   adb shell cp -r /sdcard/Android/data/org.vita3k.emulator/files /sdcard/vita3k_keep
   adb shell ls /sdcard/vita3k_keep/vita/ux0/user/00/savedata
   ```

2. Swap the app:

   ```sh
   adb uninstall org.vita3k.emulator
   adb install vita3k-3995-fullscreen.apk
   ```

3. Open Vita3K once, close it, then put the data back:

   ```sh
   adb shell cp -r /sdcard/vita3k_keep/. /sdcard/Android/data/org.vita3k.emulator/files/
   adb shell chmod -R 777 /sdcard/Android/data/org.vita3k.emulator/files
   ```

4. Check your games and saves before deleting `/sdcard/vita3k_keep`.

Saves made by a build newer than 3995 may not load in it. Do not update Vita3K from inside the app.

## What changed (26 December 2026)

- Added `patch/BarsHider.smali`: on Android 11 and later, asks Android to hide the system bars every
  2 seconds while the app has focus. A swipe from the edge still shows them briefly.
- Added one call to it at the end of `Emulator.onCreate` (`patch/Emulator.smali.patch`).

The native libraries and assets are identical to the official APK.

SHA-256 of `vita3k-3995-fullscreen.apk`:
`09f99f4476932031e34f78e2175939e687287e4dcd1dec1b0df9cdbe898ca1a3`

## Build

1. Get the official `3995-6e52f1ce` Android APK
   (SHA-256 `92464f66850e939f65711aaea9a15f9e70ee1740a8359455a50c5962f0d0e72d`).
2. `java -jar apktool_3.0.3.jar d -o src official.apk`
3. Copy `patch/BarsHider.smali` to `src/smali/org/vita3k/emulator/` and apply
   `patch/Emulator.smali.patch` to `Emulator.smali` in the same folder.
4. `java -jar apktool_3.0.3.jar b src -o unsigned.apk`, then `zipalign -p 4` and `apksigner sign`
   with your own key.

## License and source

GPL-2.0, same as Vita3K; see `LICENSE`. Source of the original app at the exact commit:
<https://github.com/Vita3K/Vita3K/tree/6e52f1ce>

---

<div dir="rtl">

# العربية

نسخة غير رسمية من [Vita3K](https://github.com/Vita3K/Vita3K) رقم 3995 تخفي شريط الحالة وشريط التنقل حق
أندرويد. هي حل لأجهزة AYN Thor اللي يبقى فيها الشريطين فوق اللعبة ويغطون أعلى الشاشة وأسفلها
([البلاغ 3893](https://github.com/Vita3K/Vita3K/issues/3893)).

فريق Vita3K ما سوّى هذه النسخة ولا يدعمها، فلا ترسلون لهم مشاكلها.

## الجهاز اللي تجربت عليه

| | |
| --- | --- |
| الجهاز | AYN Thor |
| المعالج | Snapdragon 8 Gen 2 (QCS8550) مع Adreno 740 |
| الذاكرة والتخزين | 16 جيجا و512 جيجا |
| الشاشتين | العلوية 1920x1080 والسفلية 1240x1080 |
| النظام | أندرويد 13، إصدار `Thor_V1.0.0.377_20260206` |
| الألعاب | Rayman Legends وTales from Space: Mutant Blobs Attack |

هذا الجهاز الوحيد اللي تجربت عليه. المفروض تناسب أجهزة Thor الثانية اللي فيها نفس المشكلة، لكن الموديلات
وإصدارات النظام الثانية ما تجربت.

## التركيب

### إذا ما عندك Vita3K

1. نزّل [ملف التطبيق vita3k-3995-fullscreen.apk](../../raw/main/vita3k-3995-fullscreen.apk) على الثور.
2. افتحه، ووافق على التثبيت إذا طلب أندرويد.
3. افتح Vita3K وكمّل إعداده. نظام Vita والألعاب مو موجودين مع التطبيق.

### إذا عندك Vita3K

أندرويد ما يركّبها فوق النسخة الرسمية لأن التوقيع مختلف، و**حذف النسخة الرسمية يمسح ألعابك وحفظك**. خذ نسخة
احتياطية أول. تحتاج كمبيوتر فيه [adb](https://developer.android.com/tools/adb).

**الخطوة 1:** قفّل Vita3K، وانسخ بياناته، وتأكد إن ملفات حفظك موجودة في النسخة:

</div>

```sh
adb shell cp -r /sdcard/Android/data/org.vita3k.emulator/files /sdcard/vita3k_keep
adb shell ls /sdcard/vita3k_keep/vita/ux0/user/00/savedata
```

<div dir="rtl">

**الخطوة 2:** احذف التطبيق الرسمي وركّب هذا:

</div>

```sh
adb uninstall org.vita3k.emulator
adb install vita3k-3995-fullscreen.apk
```

<div dir="rtl">

**الخطوة 3:** افتح Vita3K مرة وحدة وقفّله، وبعدها رجّع البيانات:

</div>

```sh
adb shell cp -r /sdcard/vita3k_keep/. /sdcard/Android/data/org.vita3k.emulator/files/
adb shell chmod -R 777 /sdcard/Android/data/org.vita3k.emulator/files
```

<div dir="rtl">

**الخطوة 4:** تأكد من ألعابك وحفظك قبل ما تحذف مجلد `vita3k_keep`.

الحفظ اللي من نسخة أحدث من 3995 ممكن ما يشتغل فيها. ولا تحدّث Vita3K من داخل التطبيق.

## وش تغيّر (26 ديسمبر 2026)

- أضفنا الملف `patch/BarsHider.smali`: في أندرويد 11 وأحدث، يطلب من النظام إخفاء الشريطين كل ثانيتين طول ما
  التطبيق مفتوح قدامك. والسحب من حافة الشاشة يظهرهم للحظات.
- أضفنا سطر واحد يشغّله في آخر `Emulator.onCreate`، وهو في الملف `patch/Emulator.smali.patch`.

ملفات المحاكي الأساسية مطابقة للنسخة الرسمية.

بصمة SHA-256 لملف التطبيق، عشان تتأكد إن تنزيلك سليم:

</div>

```text
09f99f4476932031e34f78e2175939e687287e4dcd1dec1b0df9cdbe898ca1a3
```

<div dir="rtl">

## كيف تبنيها بنفسك

**الخطوة 1:** جهّز ملف أندرويد الرسمي من نسخة 3995 (رقم الكود `6e52f1ce`)، وبصمته SHA-256:

</div>

```text
92464f66850e939f65711aaea9a15f9e70ee1740a8359455a50c5962f0d0e72d
```

<div dir="rtl">

**الخطوة 2:** فكّه ببرنامج Apktool:

</div>

```sh
java -jar apktool_3.0.3.jar d -o src official.apk
```

<div dir="rtl">

**الخطوة 3:** انسخ `patch/BarsHider.smali` إلى المجلد `src/smali/org/vita3k/emulator`، وطبّق
`patch/Emulator.smali.patch` على ملف `Emulator.smali` في نفس المجلد.

**الخطوة 4:** ابنِ التطبيق، ثم جهّزه بـ`zipalign -p 4` ووقّعه بـ`apksigner sign` بمفتاحك الخاص:

</div>

```sh
java -jar apktool_3.0.3.jar b src -o unsigned.apk
```

<div dir="rtl">

## الرخصة والمصدر

الرخصة GPL-2.0، نفس رخصة Vita3K، ونصها في ملف `LICENSE`.
[الكود الأصلي للتطبيق بنفس النسخة](https://github.com/Vita3K/Vita3K/tree/6e52f1ce).

</div>
