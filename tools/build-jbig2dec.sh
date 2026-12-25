#!/bin/bash
# Use the original standalone utility and its PBM writer, with no libpng dependency.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/tools/work-paths.sh"
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
SOURCE="$ROOT/ThirdParty/sources"
VERSION=ghostscript-10.08.0
TEMP="$(mktemp -d "$LUMAVIEW_WORK_ROOT/tmp/jbig2.XXXXXX")"
trap 'rm -rf "$TEMP"' EXIT
cd "$SOURCE"
shasum -a 256 -c SHA256SUMS-Ghostscript
tar -xf "$VERSION.tar.xz" -C "$TEMP" "$VERSION/jbig2dec"
cd "$TEMP/$VERSION/jbig2dec"
SOURCES=(jbig2.c jbig2_arith.c jbig2_arith_iaid.c jbig2_arith_int.c jbig2_generic.c
    jbig2_halftone.c jbig2_huffman.c jbig2_hufftab.c jbig2_image.c jbig2_mmr.c
    jbig2_page.c jbig2_refinement.c jbig2_segment.c jbig2_symbol_dict.c jbig2_text.c
    jbig2_image_pbm.c jbig2dec.c sha1.c)
for ARCH in x86_64 arm64; do
    xcrun clang -O2 -DHAVE_GETOPT_H -target "$ARCH-apple-macosx13.0" \
        "${SOURCES[@]}" -o "$TEMP/jbig2dec-$ARCH"
    xcrun strip -x "$TEMP/jbig2dec-$ARCH"
done
xcrun lipo -create "$TEMP/jbig2dec-x86_64" "$TEMP/jbig2dec-arm64" -output "$TEMP/jbig2dec"
codesign --force --sign - "$TEMP/jbig2dec"
"$TEMP/jbig2dec" --version
"$TEMP/jbig2dec" -q -M 536870912 -o "$TEMP/annex.pbm" -t pbm annex-h.jbig2
test -s "$TEMP/annex.pbm"
mkdir -p "$ROOT/Resources/DocumentTools"
mv -f "$TEMP/jbig2dec" "$ROOT/Resources/DocumentTools/jbig2dec"
