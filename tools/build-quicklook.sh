#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/tools/work-paths.sh"
APP="$1"
shift
TEMP="$(mktemp -d "$LUMAVIEW_WORK_ROOT/tmp/quicklook.XXXXXX")"
trap 'rm -rf "$TEMP"' EXIT
"$ROOT/tools/quicklook-decoder.sh" "$TEMP" "$@"
for KIND in Thumbnail Preview; do
    NAME="JBIG2$KIND"
    PLUGIN="$APP/Contents/PlugIns/$NAME.appex"
    mkdir -p "$PLUGIN/Contents/MacOS"
    python3 - "$APP/Contents/Info.plist" "$PLUGIN/Contents/Info.plist" "$KIND" <<'PY'
import plistlib, sys
from pathlib import Path
host=plistlib.loads(Path(sys.argv[1]).read_bytes())
kind=sys.argv[3]
name='JBIG2'+kind
types=host['LumaViewFormatAssociations']
attrs={'QLSupportedContentTypes':sorted({types[s] for s in ('jbig2','jb2','jb2e')})}
if kind=='Thumbnail':
    attrs['QLThumbnailMinimumDimension']=0
else:
    attrs.update(QLIsDataBasedPreview=True,QLSupportsSearchableItems=False)
info={k:host[k] for k in ('CFBundleShortVersionString','CFBundleVersion','LSMinimumSystemVersion')}
info.update(CFBundleIdentifier=host['CFBundleIdentifier']+'.'+name, CFBundleExecutable=name,
            CFBundleDisplayName='LumaView JBIG2 '+kind, CFBundleName=name, CFBundlePackageType='XPC!',
            CFBundleInfoDictionaryVersion='6.0', CFBundleDevelopmentRegion='en',
            NSExtension=dict(NSExtensionPointIdentifier='com.apple.quicklook.'+kind.lower(),
                             NSExtensionPrincipalClass=name+'.'+kind+'Provider',NSExtensionAttributes=attrs))
Path(sys.argv[2]).write_bytes(plistlib.dumps(info))
PY
    BINS=()
    for ARCH in "$@"; do
        OUTPUT="$TEMP/$NAME-$ARCH"
        xcrun swiftc -swift-version 5 -O -parse-as-library -application-extension -target "$ARCH-apple-macosx13.0" \
            -module-cache-path "$LUMAVIEW_WORK_ROOT/build/swift-module-cache" -module-name "$NAME" \
            -D "$(echo "$KIND" | tr '[:lower:]' '[:upper:]')" \
            -import-objc-header "$ROOT/QuickLook/Decode.h" "$TEMP/decoder-$ARCH.a" \
            -Xlinker -e -Xlinker _NSExtensionMain -lextension \
            "$ROOT"/QuickLook/{JBIG2PreviewDocument,Provider}.swift -o "$OUTPUT"
        BINS+=("$OUTPUT")
    done
    xcrun lipo -create "${BINS[@]}" -output "$PLUGIN/Contents/MacOS/$NAME"
    codesign --force --sign - --entitlements "$ROOT/QuickLook/Extension.entitlements" "$PLUGIN"
    codesign --verify --strict --deep "$PLUGIN"
done
