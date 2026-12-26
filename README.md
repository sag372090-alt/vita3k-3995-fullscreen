# Vita3K 3995 fullscreen fix for AYN Thor

**حل ملء الشاشة لمحاكي Vita3K 3995 على أجهزة AYN Thor**

[English](#english) | [العربية](#العربية)

| Before (official 3995) / قبل (النسخة الرسمية) | After (this build) / بعد (هذه النسخة) |
| --- | --- |
| ![Black strips cover the top and bottom of the game / شريطين سود يغطون أعلى اللعبة وأسفلها](images/before.png) | ![The game fills the whole screen / اللعبة تملأ الشاشة كاملة](images/after.png) |

# English

Fixes the black strips that cover the top and bottom of the game in Vita3K 3995 on the AYN Thor.
The fix is already inside the app, so there are no extra settings to change.

## Install

1. **[Download the app](../../raw/main/vita3k-3995-fullscreen.apk)** on your Thor.
2. Open the file and tap **Install**.
3. Open Vita3K, finish its setup, and play.

Firmware and games are not included. Do not update Vita3K from inside the app, or the fix is lost.

> **Already have Vita3K installed?** Android will refuse to install this one over it. Do not uninstall
> the old one yet: that deletes your games and saves. Follow the steps below first.

<details>
<summary><b>I already have Vita3K: keep my games and saves</b></summary>

You need a computer with [adb](https://developer.android.com/tools/adb).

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

</details>

<details>
<summary><b>Tested device</b></summary>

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

</details>

<details>
<summary><b>What changed, and how to build it</b></summary>

- Added `patch/BarsHider.smali`: on Android 11 and later, asks Android to hide the system bars every
  2 seconds while the app has focus. A swipe from the edge still shows them briefly.
- Added one call to it at the end of `Emulator.onCreate` (`patch/Emulator.smali.patch`).

The native libraries and assets are identical to the official APK.

SHA-256 of `vita3k-3995-fullscreen.apk`:
`09f99f4476932031e34f78e2175939e687287e4dcd1dec1b0df9cdbe898ca1a3`

**Build**

1. Get the official `3995-6e52f1ce` Android APK
   (SHA-256 `92464f66850e939f65711aaea9a15f9e70ee1740a8359455a50c5962f0d0e72d`).
2. `java -jar apktool_3.0.3.jar d -o src official.apk`
3. Copy `patch/BarsHider.smali` to `src/smali/org/vita3k/emulator/` and apply
   `patch/Emulator.smali.patch` to `Emulator.smali` in the same folder.
4. `java -jar apktool_3.0.3.jar b src -o unsigned.apk`, then `zipalign -p 4` and `apksigner sign`
   with your own key.

</details>

Unofficial. Not made or supported by the [Vita3K](https://github.com/Vita3K/Vita3K) team, so please do not
report problems with this build to them. License: GPL-2.0, same as Vita3K
([original source](https://github.com/Vita3K/Vita3K/tree/6e52f1ce)). Game artwork belongs to its owners.

---

<div dir="rtl">

# العربية

تحل مشكلة الشريطين السود اللي يغطون أعلى اللعبة وأسفلها في Vita3K 3995 على AYN Thor.
الحل جاهز داخل التطبيق، وما تحتاج تغيّر أي إعداد عشانه.

## التركيب

1. **[حمّل التطبيق](../../raw/main/vita3k-3995-fullscreen.apk)** على الثور.
2. افتح الملف واضغط **تثبيت**.
3. افتح Vita3K وكمّل إعداده والعب.

نظام Vita والألعاب مو موجودين مع التطبيق. ولا تحدّث Vita3K من داخله، لأن الحل بيروح.

> **عندك Vita3K من قبل؟** أندرويد ما راح يركّب هذي فوقه. لا تحذف القديم للحين، لأن حذفه يمسح ألعابك
> وحفظك. اتبع الخطوات اللي تحت أول.

</div>

<details>
<summary dir="rtl"><b>المحاكي موجود عندي من قبل: كيف أحافظ على ألعابي وحفظي</b></summary>

<div dir="rtl">

تحتاج كمبيوتر فيه [adb](https://developer.android.com/tools/adb).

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

</div>
</details>

<details>
<summary dir="rtl"><b>الجهاز اللي تجربت عليه</b></summary>

<div dir="rtl">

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

</div>
</details>

<details>
<summary dir="rtl"><b>وش تغيّر، وكيف تبنيها بنفسك</b></summary>

<div dir="rtl">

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

**كيف تبنيها بنفسك**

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

</details>

<div dir="rtl">

نسخة غير رسمية، وفريق [Vita3K](https://github.com/Vita3K/Vita3K) ما سوّاها ولا يدعمها، فلا ترسلون لهم
مشاكلها. الرخصة GPL-2.0 نفس Vita3K ([الكود الأصلي](https://github.com/Vita3K/Vita3K/tree/6e52f1ce)).
رسومات الألعاب ملك لأصحابها.

</div>
