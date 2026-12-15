#!/bin/zsh
# Walks Leah through the help book's screenshots (FR-14.6, Docs/HELP-PLAN.md). For each scene it opens Colorbee
# set up for that picture, she takes it with macOS's own screenshot keys, presses Return, and the picture is filed
# in the help book: a picture copied to the clipboard (⌃⇧4 on Leah's Mac) or a new screenshot file. No Screen
# Recording permission is needed. Brings Colorbee to the front; run it when the Mac is free.
set -euo pipefail
cd "${0:A:h}/.."

app="build/Build/Products/Release/Colorbee Paint.app/Contents/MacOS/Colorbee"
images=Help/Colorbee.help/Contents/Resources/en.lproj/images
sample="TestImages/Help/Sample Screenshot.png"
raw="TestImages/Stage 12/Test Camera.dng"
mkdir -p "$images"

# Where macOS saves screenshots (the Desktop unless changed in the Screenshot app's Options).
shots=$(defaults read com.apple.screencapture location 2>/dev/null || true)
shots=${shots/#\~/$HOME}
[[ -d "$shots" ]] || shots="$HOME/Desktop"

# Leah's Mac copies a selected area to the clipboard with ⌃⇧4 (saving to a file, ⇧⌘4, is turned off there).
key="${HELP_SHOT_KEY:-⌃⇧4}"
window="press $key, then Space, then Option-click the Colorbee Paint window"
region="press $key, then drag a box around"
# Number | file name | file to open | what to do
scenes=(
    "1|window|$sample|The whole window. $window."
    "2|toolbar|$sample|The toolbar. $region the toolbar (the row of tool buttons along the top)."
    "3|palette-bar|$sample|The palette bar. $region the row of colors under the toolbar."
    "4|auto-redact|$sample|The Auto-Redact sheet. Wait until it lists what it found, then $window."
    "5|before-after|$sample|Before/After. Wait until the black boxes show on the right side, then $window."
    "6|layers|$sample|The Layers panel. $window."
    "7|export-presets|$sample|Settings ▸ Export Presets. Press $key, then Space, then Option-click the Settings window."
    "8|shortcuts|$sample|Settings ▸ Shortcuts. Press $key, then Space, then Option-click the Settings window."
    "9|develop|$raw|The Develop window. Wait for the photo to show, then press $key, then Space, then Option-click the Develop window."
)

# `make help-shots SCENES="5 6"` takes only those; all of them by default.
only=(${=SCENES:-})
# Each scene opens a copy, in a scratch folder: Colorbee autosaves, and a scene that edits (Before/After redacts)
# would otherwise write into the sample itself.
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

echo "Colorbee Paint help screenshots: ${#scenes} pictures, about five minutes."
echo "For each one, Colorbee Paint opens set up for the picture. Take it as described, then come back here and press Return."
echo

for entry in "${scenes[@]}"; do
    IFS='|' read -r number name file instructions <<< "$entry"
    if (( ${#only} )) && (( ! ${only[(Ie)$number]} )); then continue; fi
    copy="$scratch/$number/${file:t}"
    mkdir -p "${copy:h}"
    cp "$file" "$copy"
    file=$copy
    marker=$(mktemp)
    # Something else on the clipboard first, so an old picture there isn't taken for the new one.
    print -n "" | pbcopy
    "$app" "$file" -ColorbeeHelpShot "$number" -Appearance light -ApplePersistenceIgnoreState YES >/dev/null 2>&1 &
    pid=$!
    echo "[$number of ${#scenes}] $instructions"
    while true; do
        read -r "?Press Return once you've taken it (or type s and Return to skip): " answer
        [[ "$answer" == s ]] && break
        # Only a macOS screenshot taken since this scene opened, copied (not moved), and named, so nothing else from
        # the folder can end up in the help book (review P, finding 9).
        picture=$(find "$shots" -maxdepth 1 -name 'Screenshot *.png' -newer "$marker" -print 2>/dev/null | head -1)
        if [[ -n "$picture" ]]; then
            cp "$picture" "$images/$name.png"
            echo "  Copied \"${picture:t}\" as $name.png"
            break
        fi
        # Otherwise a picture copied to the clipboard.
        if osascript -e "set png to (the clipboard as «class PNGf»)" \
                     -e "set f to open for access POSIX file \"$PWD/$images/$name.png\" with write permission" \
                     -e "set eof f to 0" -e "write png to f" -e "close access f" >/dev/null 2>&1; then
            echo "  Saved as $name.png"
            break
        fi
        echo "  No new picture on the clipboard or in $shots yet. Take it, then press Return."
    done
    rm -f "$marker"
    # This copy was started by the script, so closing it can't touch the Colorbee you're using.
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
    echo
done
echo "Done. The pictures are in $images."
