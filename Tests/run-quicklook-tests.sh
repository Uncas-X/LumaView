#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/tools/work-paths.sh"
TMP="$(mktemp -d "$LUMAVIEW_WORK_ROOT/tmp/quicklook-tests.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
ARCH="$(uname -m)"
"$ROOT/tools/quicklook-decoder.sh" "$TMP" "$ARCH"
cp "$TMP/ghostscript-10.08.0/jbig2dec/annex-h.jbig2" "$TMP/annex-h.jbig2"
xcrun swiftc -swift-version 5 -target "$(uname -m)-apple-macosx13.0" \
  -module-cache-path "$LUMAVIEW_WORK_ROOT/build/swift-module-cache" \
  -import-objc-header "$ROOT/QuickLook/Decode.h" "$TMP/decoder-$ARCH.a" \
  "$ROOT/QuickLook/JBIG2PreviewDocument.swift" "$ROOT/Tests/QuickLookTests.swift" -o "$TMP/test"
"$TMP/test" "$TMP/annex-h.jbig2"
