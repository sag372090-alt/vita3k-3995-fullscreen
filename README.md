# Vita3K 3995 fullscreen patch (Android)

Unofficial build of [Vita3K](https://github.com/Vita3K/Vita3K) `v0.2.1 3995-6e52f1ce` that keeps the
Android status bar and navigation bar hidden. Not made or supported by the Vita3K team, so please
do not report problems with this build to them.

On the official build the bars could stay on screen and cover the top and bottom of the game
([issue 3893](https://github.com/Vita3K/Vita3K/issues/3893)).
Tested on one device only: AYN Thor, Android 13.

| Before (official 3995) | After (this build) |
| --- | --- |
| ![Black strips cover the top and bottom of the game](images/before.png) | ![The game fills the whole screen](images/after.png) |

*Tales from Space: Mutant Blobs Attack on the AYN Thor. Game artwork belongs to its owners and is not
covered by this repository's license.*

## What changed (26 December 2026)

- Added `patch/BarsHider.smali`: on Android 11 and later, asks Android to hide the system bars every
  2 seconds while the app has focus. A swipe from the edge still shows them briefly.
- Added one call to it at the end of `Emulator.onCreate` (`patch/Emulator.smali.patch`).

The native libraries and assets are identical to the official APK.

## Install

The APK is signed with a different key, so Android will not install it over the official app.
Uninstalling the official app deletes its data: **back up your saves first**
(`Android/data/org.vita3k.emulator/files`). No games or firmware are included.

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
