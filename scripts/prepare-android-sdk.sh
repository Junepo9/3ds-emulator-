#!/usr/bin/env bash
set -euo pipefail

app_gradle="third_party/azahar/src/android/app/build.gradle.kts"
if [[ ! -f "$app_gradle" ]]; then
  echo "Azahar Android submodule is missing. Run: git submodule update --init --recursive" >&2
  exit 1
fi

# The pinned upstream revision currently requests API 37, which is not published
# in the Android SDK repository used by GitHub Actions. API 36 is available and
# still supports our API 29 (Android 10) minimum. Keep this compatibility change
# local to the checkout; do not modify or repin the upstream source.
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

echo "Azahar Android build configured for compile/target SDK 36 (minimum SDK remains 29)."
