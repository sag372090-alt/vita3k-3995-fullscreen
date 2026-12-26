# Vita3K 3995 fullscreen fix for AYN Thor

[English](#install) | [العربية](#العربية)

Unofficial build of [Vita3K](https://github.com/Vita3K/Vita3K) `v0.2.1 3995-6e52f1ce` that keeps the
Android status bar and navigation bar hidden. It is a fix for AYN Thor consoles where those bars stay
on screen and cover the top and bottom of the game
([issue 3893](https://github.com/Vita3K/Vita3K/issues/3893)).

Not made or supported by the Vita3K team, so please do not report problems with this build to them.

| Before (official 3995) | After (this build) |
| --- | --- |
| ![Black strips cover the top and bottom of the game](images/before.png) | ![The game fills the whole screen](images/after.png) |

*Tales from Space: Mutant Blobs Attack on the AYN Thor. Game artwork belongs to its owners and is not
covered by this repository's license.*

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

<div dir="rtl">

## العربية

نسخة غير رسمية من Vita3K 3995 تخفي شريط الحالة وشريط التنقل. هي حل لأجهزة AYN Thor اللي يبقى فيها
الشريطين فوق اللعبة ويغطون أعلى الشاشة وأسفلها. فريق Vita3K ما له علاقة بهالنسخة، فلا ترسلون لهم مشاكلها.

### الجهاز اللي تجربت عليه

- **الجهاز:** AYN Thor
- **المعالج:** Snapdragon 8 Gen 2 (QCS8550) مع Adreno 740
- **الذاكرة والتخزين:** 16 و512 جيجا
- **الشاشتين:** العلوية 1920x1080 والسفلية 1240x1080
- **النظام:** أندرويد 13
- **الألعاب:** Rayman Legends وMutant Blobs Attack

تجربت على هالجهاز بس. المفروض تناسب أجهزة Thor الثانية اللي فيها نفس المشكلة، لكن ما تجربت على غيره.

### التركيب إذا ما عندك Vita3K

1. نزّل [ملف التطبيق](../../raw/main/vita3k-3995-fullscreen.apk) على الثور.
2. افتحه، ووافق على التثبيت إذا طلب أندرويد.
3. افتح Vita3K وكمّل إعداده. نظام Vita والألعاب مو موجودين مع التطبيق.

### التركيب إذا عندك Vita3K

ما تتركب فوق النسخة الرسمية لأن التوقيع مختلف، و**حذف النسخة الرسمية يمسح ألعابك وحفظك**. خذ نسخة أول.
تحتاج كمبيوتر فيه adb، والأوامر مكتوبة فوق في القسم الإنجليزي بنفس الترتيب:

1. قفّل Vita3K، وانسخ بياناته، وتأكد إن حفظك موجود في النسخة.
2. احذف التطبيق الرسمي وركّب هذا.
3. افتح Vita3K مرة وقفّله، وبعدها رجّع البيانات.
4. تأكد من ألعابك وحفظك قبل ما تحذف النسخة.

الحفظ اللي من نسخة أحدث من 3995 ممكن ما يشتغل فيها. ولا تحدّث Vita3K من داخل التطبيق.

</div>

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
