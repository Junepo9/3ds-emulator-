# Pocket 3DS (Azahar Android build)

Pocket 3DS now builds the maintained **Azahar** Android emulator app and native 3DS emulation core, rather than the earlier non-emulating library prototype. The upstream source is included as a pinned Git submodule at `third_party/azahar` (commit `99c2e04818bddea148f40e68b91d77736b1c746b`). Azahar is an open-source continuation of Citra and supplies the Android UI, cartridge library, input/display handling, and native emulation engine.

This project configures only the Android Gradle application. It does not add Windows, desktop, or other platform build targets. The upstream source itself is multi-platform; its Android application is what this repository builds.

## Build the Android app

Requirements (match the pinned upstream build):

- JDK 17
- Android SDK Platform 36
- Android NDK `27.3.13750724`
- CMake 3.25 or newer
- Android 10 or newer device, 64-bit ARM (`arm64-v8a`) or x86-64 (`x86_64`)

Clone this repository with its submodules, or initialize them in an existing checkout:

```sh
git submodule update --init --recursive
./scripts/prepare-android-sdk.sh
./gradlew :app:assembleVanillaDebug
```

The APK is produced under `third_party/azahar/src/android/app/build/outputs/apk/vanilla/debug/`. Open this repository root in Android Studio if you prefer its Gradle sync and device deployment flow. The Android module and native CMake target are built from the pinned Azahar source. The prepare script applies local SDK 36 compatibility adjustments because API 37 was not available from the SDK repository in CI. It replaces the few API 37-only LAN permission symbols with their API-level integer and permission string, preserving the Android 17 runtime permission flow while allowing compilation against API 36. The app still supports Android 10+ (`minSdk` 29), and the script does not alter the pinned submodule commit.

### GitHub Actions APK

`.github/workflows/android-debug.yml` builds the same `VanillaDebug` APK on pushes, pull requests, and manual dispatch. Download `pocket3ds-android-debug-apk` from the completed workflow run's **Artifacts** section; artifacts are retained for 14 days. This is a debug-signed APK for testing, not a production/release-signed package.

## 3DS-style controls

The Azahar Android emulation screen includes a touch overlay with a virtual Circle Pad and D-pad, A/B/X/Y, L/R, Start, and Select. It maps touches on the lower rendered screen to the emulated 3DS touchscreen, supports physical gamepads, and lets players edit the overlay layout. Additional controls—including ZL/ZR, C-stick, Home, screen swap, turbo, and combo—can be enabled from the in-game overlay options. The precise layout and visible controls are supplied by the pinned Azahar source.

## Games and system data

The emulator does not ship with commercial games, console firmware, encryption keys, or Nintendo system files. Import games and system data only from your own console and only where you have the legal right to do so. The app cannot reliably determine whether a file is pirated or prove ownership; a file header or ownership confirmation is not proof of provenance. Encrypted game dumps require compatible keys/system data obtained by the user. Compatibility and performance depend on the specific title and Android device; this does not promise every game will run correctly.

## Upstream and license

- Upstream: [Azahar Emulator](https://github.com/azahar-emu/azahar)
- Pinned source revision: `99c2e04818bddea148f40e68b91d77736b1c746b`
- Azahar is free/open-source software. Its relevant license texts and notices are in `third_party/azahar/LICENSE.txt`, `third_party/azahar/misc/licenses/`, and the source files. Preserve upstream notices and comply with the applicable GPL and third-party licenses when modifying or redistributing builds.
