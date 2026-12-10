#!/usr/bin/env bash
set -uo pipefail
OUT=/tmp/opencode/font-issue/font-comparison/specimens
mkdir -p "$OUT"
F=/tmp/cockatrice-fonts/fonts

specimen() {
  slug="$1"; label="$2"; font="$3"
  magick -size 1500x360 xc:'#1b1b1b' -depth 8 \
    -font "$font" -fill '#f2f2f2' -pointsize 46 -annotate +44+78 "$label" \
    -fill '#e2e2e2' -pointsize 34 -annotate +44+150 'The quick brown fox jumps over the lazy dog.' \
    -fill '#c4c4c4' -pointsize 23 -annotate +44+212 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' \
    -pointsize 23 -annotate +44+248 'abcdefghijklmnopqrstuvwxyz' \
    -pointsize 23 -annotate +44+284 '0123456789  !?@&%%$#*()[]{}<>/–—' \
    -fill '#8a8a8a' -pointsize 17 -annotate +44+334 'Regular · Cockatrice UI specimen · 10 pt interface size' \
    "$OUT/$slug.png"
}

specimen Alegreya-Sans "Alegreya Sans" "$F/alegreya-sans/AlegreyaSans-Regular.ttf"
specimen Fira-Sans "Fira Sans" "$F/fira-sans/fira-sans-v18-latin-regular.ttf"
specimen Geist "Geist" "$F/geist/Geist-Regular.ttf"
specimen IBM-Plex-Sans "IBM Plex Sans" "$F/ibm-plex-sans/ibm-plex-sans-v23-latin-regular.ttf"
specimen Inter "Inter" "$F/inter/inter-v20-latin-regular.ttf"
specimen Noto-Sans "Noto Sans" "$F/noto-sans/NotoSans-VF.ttf"
specimen Overpass "Overpass" "$F/overpass/Overpass-VF.ttf"
specimen Public-Sans "Public Sans" "$F/public-sans/PublicSans.ttf"
specimen Recursive "Recursive Sans" "$F/recursive/RecursiveSansLnrSt-Regular.ttf"
specimen Roboto "Roboto" "$F/roboto/Roboto-Regular.ttf"
specimen Source-Sans-3 "Source Sans 3" "$F/source-sans-3/SourceSans3.ttf"
specimen Ubuntu-Sans "Ubuntu Sans" "$F/ubuntu-sans/UbuntuSans-VF.ttf"
specimen Work-Sans "Work Sans" "$F/work-sans/work-sans-v24-latin-regular.ttf"

ls -l "$OUT" | awk 'NR>1 {printf "%-28s %5.0f KB\n",$9,$5/1024}'
