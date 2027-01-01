#!/usr/bin/env python3
"""Check deployment targets and, optionally, imports against a Monterey SDK.

Set LUMAVIEW_MONTEREY_SDK to a MacOSX12.x.sdk directory when building to
also catch APIs without availability annotations in more recent SDKs.
"""
import os
import plistlib
import subprocess
import sys
import tempfile
from pathlib import Path


def output(*args):
    return subprocess.check_output(args, text=True).strip()


def require(valid, detail):
    if not valid:
        raise SystemExit(detail)


def check_imports(path, arch, sdk, minimum):
    # Link a table of strong imports against the SDK's original library stubs.
    # Weak imports can be absent when guarded by runtime availability checks.
    stubs = []
    for line in output("xcrun", "otool", "-arch", arch, "-L", path).splitlines()[1:]:
        if not line.startswith("\t") or ", weak)" in line:
            continue
        library = line.strip().split(" (compatibility")[0]
        require(library.startswith(("/System/Library/", "/usr/lib/")), f"Unexpected library: {library}")
        name = library[1:-6] if library.endswith(".dylib") else library[1:]
        stub = sdk / (name + ".tbd")
        require(stub.is_file(), f"{path} ({arch}): missing SDK stub {stub}")
        stubs.append(stub)
    symbols = set()
    for line in output("xcrun", "nm", "-arch", arch, "-m", "-u", path).splitlines():
        if "weak external" in line:
            continue
        require("(undefined) external " in line, f"Unexpected nm output: {line}")
        symbols.add(line.split(" external ", 1)[1].split(" (from ")[0])
    require(stubs and symbols, f"Could not inspect imports for {path} ({arch})")
    with tempfile.TemporaryDirectory() as temp:
        probe = Path(temp) / "imports.s"
        probe.write_text(".data\n.p2align 3\n" + "".join(f'.quad "{s}"\n' for s in sorted(symbols)))
        subprocess.run(["xcrun", "clang", "-isysroot", sdk, "-arch", arch,
                        f"-mmacosx-version-min={minimum}", "-dynamiclib", probe, *stubs,
                        "-o", Path(temp) / "imports.dylib"], check=True)
    print(f"  {path.name} ({arch}): {len(symbols)} strong imports verified against {sdk.name}")


def inspect(app, architectures):
    sdk = os.environ.get("LUMAVIEW_MONTEREY_SDK")
    if sdk:
        sdk = Path(sdk).resolve()
        version = plistlib.loads((sdk / "SDKSettings.plist").read_bytes())["Version"]
        require(version.startswith("12."), f"Expected a macOS 12 SDK, got {version}")
    contents = app / "Contents"
    info = plistlib.loads((contents / "Info.plist").read_bytes())
    minimum = info["LSMinimumSystemVersion"]
    require(minimum == "12.0", f"Expected Monterey 12.0, got {minimum}")
    files = [contents / "MacOS" / info["CFBundleExecutable"]]
    for tool in ("MediaTools/ffmpeg", "MediaTools/ffprobe", "DocumentTools/gs", "DocumentTools/jbig2dec"):
        files.append(contents / "Resources" / tool)
    if info["CFBundleIdentifier"] == "io.local.lumaview":
        for role in ("Thumbnail", "Preview"):
            plugin = contents / "PlugIns" / f"JBIG2{role}.appex" / "Contents"
            meta = plistlib.loads((plugin / "Info.plist").read_bytes())
            for key in ("LSMinimumSystemVersion", "CFBundleVersion", "CFBundleShortVersionString"):
                require(meta[key] == info[key], f"{plugin}: inconsistent {key}")
            files.append(plugin / "MacOS" / meta["CFBundleExecutable"])
    for path in files:
        present = set(output("xcrun", "lipo", "-archs", path).split())
        require(architectures <= present, f"Missing architecture in {path}: {architectures - present}")
        for arch in sorted(present):
            load = output("xcrun", "vtool", "-arch", arch, "-show-build", path).splitlines()
            targets = [line.split()[1] for line in load if line.strip().startswith("minos ")]
            require(targets == [minimum], f"{path} ({arch}): expected {minimum}, got {targets}")
            if sdk:
                check_imports(path, arch, sdk, minimum)
        print(f"PASS {path.name} ({', '.join(sorted(present))}) macOS {minimum}")


if __name__ == "__main__":
    inspect(Path(sys.argv[1]), set(sys.argv[2:] or ["arm64", "x86_64"]))
