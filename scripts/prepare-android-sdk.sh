#!/usr/bin/env bash
set -euo pipefail

app_gradle="third_party/azahar/src/android/app/build.gradle.kts"
if [[ ! -f "$app_gradle" ]]; then
  echo "Azahar Android submodule is missing. Run: git submodule update --init --recursive" >&2
  exit 1
fi

# The pinned upstream revision currently requests API 37, which is not published
# in the Android SDK repository used by GitHub Actions. API 36 is available and
# still supports our API 29 (Android 10) minimum. The few Android 17-only LAN
# permission references are kept runtime-compatible using their stable API level
# and permission string. Keep these changes local; do not repin upstream.
if grep -q 'compileSdkVersion = "android-37"' "$app_gradle"; then
  sed -i 's/compileSdkVersion = "android-37"/compileSdkVersion = "android-36"/' "$app_gradle"
elif ! grep -q 'compileSdkVersion = "android-36"' "$app_gradle"; then
  echo "Unexpected Azahar compileSdkVersion; review this compatibility patch before building." >&2
  exit 1
fi

if grep -q 'targetSdk = 37' "$app_gradle"; then
  sed -i 's/targetSdk = 37/targetSdk = 36/' "$app_gradle"
elif ! grep -q 'targetSdk = 36' "$app_gradle"; then
  echo "Unexpected Azahar targetSdk; review this compatibility patch before building." >&2
  exit 1
fi

# Produce a device-installable ARM64 debug APK without spending CI time building
# a second x86_64 native core. Developers can restore both ABIs for emulator tests.
if grep -q 'val abiFilter = listOf("arm64-v8a", "x86_64")' "$app_gradle"; then
  sed -i 's/val abiFilter = listOf("arm64-v8a", "x86_64")/val abiFilter = listOf("arm64-v8a")/' "$app_gradle"
elif ! grep -q 'val abiFilter = listOf("arm64-v8a")' "$app_gradle"; then
  echo "Unexpected Azahar ABI filter; review this build optimization before building." >&2
  exit 1
fi

source_root="third_party/azahar/src/android/app/src/main/java"
while IFS= read -r source_file; do
  sed -i 's/Build.VERSION_CODES.CINNAMON_BUN/37/g' "$source_file"
  sed -i 's/Manifest.permission.ACCESS_LOCAL_NETWORK/"android.permission.ACCESS_LOCAL_NETWORK"/g' "$source_file"
done < <(grep -RIl -E 'Build.VERSION_CODES.CINNAMON_BUN|Manifest.permission.ACCESS_LOCAL_NETWORK' "$source_root")

if grep -RIn -E 'Build.VERSION_CODES.CINNAMON_BUN|Manifest.permission.ACCESS_LOCAL_NETWORK' "$source_root"; then
  echo "Could not apply Android 17 API compatibility patch cleanly." >&2
  exit 1
fi

echo "Azahar Android build configured for compile/target SDK 36 (minimum SDK remains 29)."
