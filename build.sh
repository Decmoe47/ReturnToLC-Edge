#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p out
sdk="$(xcrun --sdk iphoneos --show-sdk-path)"
sdk_version="$(xcrun --sdk iphoneos --show-sdk-version)"
if (( ${sdk_version%%.*} < 26 )); then
    echo "DriftLC requires an iPhoneOS SDK version of at least 26." >&2
    exit 1
fi
xcrun --sdk macosx clang -std=c11 -Wall -Wextra -Werror tests/gesture.c -o out/test-gesture
out/test-gesture
xcrun --sdk iphoneos clang -arch arm64 -isysroot "$sdk" -miphoneos-version-min=15.0 \
    -fobjc-arc -fblocks -Os -fvisibility=hidden -Wall -Wextra -Werror -Wno-unused-parameter \
    -DRTLC_WINDOW_FALLBACK="${RTLC_WINDOW_FALLBACK:-1}" -dynamiclib Tweak.m -framework UIKit -framework Foundation -framework CoreGraphics -framework QuartzCore \
    -Wl,-dead_strip,-no_implicit_dylibs,-install_name,@rpath/DriftLC.dylib \
    -current_version 1.0.0 -compatibility_version 1.0.0 -o out/DriftLC.dylib
codesign --force --sign - --timestamp=none out/DriftLC.dylib
codesign --verify --strict --verbose=2 out/DriftLC.dylib
xcrun lipo out/DriftLC.dylib -verify_arch arm64
xcrun otool -hv -L out/DriftLC.dylib
( cd out && shasum -a 256 DriftLC.dylib > SHA256SUMS.txt )
