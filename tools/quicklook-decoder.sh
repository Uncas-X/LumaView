#!/bin/bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Build the sandboxed Quick Look providers from the same bundled source as the CLI.
# Caller supplies a private temporary directory and one or more architectures.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$1"
shift
cd "$ROOT/ThirdParty/sources"
shasum -a 256 -c SHA256SUMS-Ghostscript
tar -xf ghostscript-10.08.0.tar.xz -C "$OUT" ghostscript-10.08.0/jbig2dec
SRC="$OUT/ghostscript-10.08.0/jbig2dec"
for ARCH in "$@"; do
    mkdir -p "$OUT/$ARCH"
    cd "$OUT/$ARCH"
    xcrun clang -O2 -fapplication-extension -target "$ARCH-apple-macosx13.0" -I"$SRC" -c \
        "$ROOT/QuickLook/Decode.c" "$SRC"/{jbig2,jbig2_arith,jbig2_arith_iaid,jbig2_arith_int,jbig2_generic,jbig2_halftone,jbig2_huffman,jbig2_hufftab,jbig2_image,jbig2_mmr,jbig2_page,jbig2_refinement,jbig2_segment,jbig2_symbol_dict,jbig2_text}.c
    xcrun libtool -static -o "$OUT/decoder-$ARCH.a" ./*.o
done
