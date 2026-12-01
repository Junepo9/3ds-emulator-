# Pocket 3DS (Azahar Android build)

Pocket 3DS now builds the maintained **Azahar** Android emulator app and native 3DS emulation core, rather than the earlier non-emulating library prototype. The upstream source is included as a pinned Git submodule at `third_party/azahar` (commit `99c2e04818bddea148f40e68b91d77736b1c746b`). Azahar is an open-source continuation of Citra and supplies the Android UI, cartridge library, input/display handling, and native emulation engine.

This project configures only the Android Gradle application. It does not add Windows, desktop, or other platform build targets. The upstream source itself is multi-platform; its Android application is what this repository builds.

## Build the Android app

Requirements (match the pinned upstream build):

- JDK 17
- Android SDK Platform 37
- Android NDK `27.3.13750724`
- CMake 3.25 or newer
- Android 10 or newer device, 64-bit ARM (`arm64-v8a`) or x86-64 (`x86_64`)

Clone this repository with its submodules, or initialize them in an existing checkout:

```sh
git submodule update --init --recursive
./gradlew :app:assembleVanillaDebug
```

The APK is produced under `third_party/azahar/src/android/app/build/outputs/apk/vanilla/debug/`. Open this repository root in Android Studio if you prefer its Gradle sync and device deployment flow. The Android module and native CMake target are built from the pinned Azahar source.

## Games and system data

The emulator does not ship with commercial games, console firmware, encryption keys, or Nintendo system files. Import games and system data only from your own console and only where you have the legal right to do so. The app cannot reliably determine whether a file is pirated or prove ownership; a file header or ownership confirmation is not proof of provenance. Encrypted game dumps require compatible keys/system data obtained by the user. Compatibility and performance depend on the specific title and Android device; this does not promise every game will run correctly.

## Upstream and license

- Upstream: [Azahar Emulator](https://github.com/azahar-emu/azahar)
- Pinned source revision: `99c2e04818bddea148f40e68b91d77736b1c746b`
- Azahar is free/open-source software. Its relevant license texts and notices are in `third_party/azahar/LICENSE.txt`, `third_party/azahar/misc/licenses/`, and the source files. Preserve upstream notices and comply with the applicable GPL and third-party licenses when modifying or redistributing builds.
