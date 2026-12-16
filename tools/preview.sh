#!/usr/bin/env bash
# Invoked by theme.py with a local .ndtheme file. No connection to a vehicle.
set -euo pipefail
cd "$(dirname "$0")/.."
pkg="$1"
out="$(dirname "$pkg")"
src="$PWD/.local/NinebotDash"
if [[ ! -f "$src/Package.swift" ]]; then
    echo '请先按 docs/guide.md 的预览步骤准备 NinebotDash v1.7.1 源码。' >&2
    exit 1
fi
export AMAP_WEB_KEY=''
swift build --package-path "$src" --product NinebotDashPreview
lib="$(swift build --package-path "$src" --show-bin-path)"
if [[ "$2" == movie ]]; then
    command -v ffmpeg >/dev/null || { echo "请先安装 ffmpeg" >&2; exit 1; }
    swiftc -I "$lib" tools/Simulate.swift "$lib/NinebotDashCore.o" -lz -o "$out/simulate"
    "$out/simulate" "$pkg" 480 | ffmpeg -v error -y -f rawvideo -pixel_format bgra -video_size 848x480 -framerate 15 -i - \
        -c:v libx264 -preset veryfast -crf 14 -pix_fmt yuv420p -movflags +faststart "$out/ride.mp4"
else
    "$lib/NinebotDashPreview" --hot-theme "$pkg" --dump-states "$out/states"
fi
