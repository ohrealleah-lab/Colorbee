#!/bin/zsh
# `make sandbox-check` (stage 37a): builds Colorbee sandboxed, as Leah's copies are, and runs its own checks inside the
# sandbox (SandboxCheck.swift) on a copy of a test picture opened the way Finder opens one. Tests stay unsandboxed: a
# sandboxed build signed afresh each time makes macOS ask about the sandbox's data (Leah, 2026-12-03). Each run gets
# a bundle ID of its own, so its sandbox folder is new and macOS has nothing to ask; it's signed only for this Mac,
# with no settings carried over, and Launch Services forgets it afterwards.
set -euo pipefail
cd "${0:A:h}/.."

id="com.leah.Colorbee.SandboxCheck$(date +%s)"
derived=build/SandboxCheck
app="$derived/Build/Products/Release/Colorbee Paint.app"
picture="$PWD/$derived/Sandbox Check Picture.png"
log="$PWD/$derived/Sandbox Check.log"
lsregister=/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister

xcodegen generate --quiet
xcodebuild -project Colorbee.xcodeproj -scheme Colorbee -configuration Release \
    -destination 'platform=macOS,arch=arm64' -derivedDataPath "$derived" -quiet \
    PRODUCT_BUNDLE_IDENTIFIER="$id" CODE_SIGN_IDENTITY=- ENABLE_HARDENED_RUNTIME=YES \
    CODE_SIGN_ENTITLEMENTS=Sources/Colorbee/Colorbee.entitlements build
# Leah's settings stay where they are: this copy starts with none.
rm "$app/Contents/Resources/container-migration.plist"
codesign --force --sign - --options runtime --entitlements Sources/Colorbee/Colorbee.entitlements "$app"

cp "TestImages/Auto-Redact Practice.png" "$picture"
rm -f "$log"
opened=0
open -g -n -W -a "$PWD/$app" --stdout "$log" --stderr "$log" "$picture" \
    --args -ColorbeeSandboxCheck YES -ApplePersistenceIgnoreState YES || opened=$?
"$lsregister" -u "$PWD/$app" 2>/dev/null || true
grep -E "^(Sandboxed|PASS|FAIL|All passed|[0-9]+ failed)" "$log" || { echo "No results; the log:" >&2; cat "$log" >&2; exit 1; }
grep -q "^Sandboxed: true" "$log" || { echo "It didn't run sandboxed." >&2; exit 1; }
grep -q "^All passed." "$log"
