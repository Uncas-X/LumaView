#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/tools/work-paths.sh"
TMP="$(mktemp -d "$LUMAVIEW_WORK_ROOT/tmp/jbig2-tests.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
tar -xOf "$ROOT/ThirdParty/sources/ghostscript-10.08.0.tar.xz" \
  ghostscript-10.08.0/jbig2dec/annex-h.jbig2 > "$TMP/annex-h.jbig2"
xcrun swiftc -swift-version 5 -target "$(uname -m)-apple-macosx13.0" \
  -module-cache-path "$LUMAVIEW_WORK_ROOT/build/swift-module-cache" \
  "$ROOT"/Sources/{Localization,MediaFormats,ThumbnailRequest,AudioWaveform,AudioArtwork,CompatibilityMedia,PhotoshopImage,PostScriptDocument,VectorRenderer,JBIG2Document,DocumentMedia,ImageLibrary,MediaCopy}.swift \
  "$ROOT/Tests/JBIG2Tests.swift" -o "$TMP/test"
"$TMP/test" "$TMP/annex-h.jbig2"
