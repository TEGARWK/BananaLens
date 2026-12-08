#!/usr/bin/env bash
set -euo pipefail

for name in ANDROID_KEYSTORE_BASE64 ANDROID_KEYSTORE_PASSWORD ANDROID_KEY_ALIAS ANDROID_KEY_PASSWORD; do
  if [[ -z "${!name:-}" ]]; then
    printf 'Missing required signing input: %s\n' "$name" >&2
    exit 1
  fi
done

umask 077
signing_dir=$(mktemp -d "$RUNNER_TEMP/bananalens-android-signing.XXXXXXXX")
cleanup() {
  local status=$?
  if rm -rf -- "$signing_dir" && [[ ! -e "$signing_dir" ]]; then
    printf '%s\n' 'Temporary Android signing files removed.'
  else
    printf '%s\n' 'Temporary Android signing cleanup failed.' >&2
    status=1
  fi
  exit "$status"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

export ANDROID_KEYSTORE_PATH="$signing_dir/release.jks"
if ! printf '%s' "$ANDROID_KEYSTORE_BASE64" | base64 --decode > "$ANDROID_KEYSTORE_PATH" 2>/dev/null ||
    [[ ! -s "$ANDROID_KEYSTORE_PATH" ]]; then
  printf '%s\n' 'Invalid Android release keystore encoding.' >&2
  exit 1
fi
unset ANDROID_KEYSTORE_BASE64
flutter build apk --release --no-pub
python3 tool/ci/verify_android_apk.py build/app/outputs/flutter-apk/app-release.apk "$RUNNER_TEMP/wo004-android"
