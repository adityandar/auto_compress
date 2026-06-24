#!/bin/bash
set -euo pipefail

DIR="${WATCH_DIR:-$HOME/Movies/Screen Recordings}"
INTERVAL=5
FFMPEG=$(command -v ffmpeg || true)

[ -n "$FFMPEG" ] || { echo "ffmpeg not found. Install: brew install ffmpeg"; exit 1; }

mkdir -p "$DIR"

LAST=0
while true; do
    MTIME=$(stat -f %m "$DIR")
    if [ "$MTIME" != "$LAST" ]; then
        LAST=$MTIME
        find "$DIR" -maxdepth 1 \( -name "*.mov" -o -name "*.mp4" \) ! -name "*_compressed.*" -type f -size +1M | while read -r f; do
            lsof "$f" &>/dev/null && continue
            out="${f%.*}_compressed.mp4"
            "$FFMPEG" -y -i "$f" -vcodec libx264 -crf 28 -preset fast -movflags +faststart "$out" 2>/dev/null && rm "$f"
        done
    fi
    sleep "$INTERVAL"
done
