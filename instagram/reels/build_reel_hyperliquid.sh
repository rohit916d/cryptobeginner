#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-hyperliquid-cftc-us-route-hong-kong-flag-india-guide.webp
VO=$DIR/vo-hyperliquid-cftc-us-route-hong-kong-flag-india-guide.mp3
OUT=$DIR/reel-hyperliquid-cftc-us-route-hong-kong-flag-india-guide.mp4
DUR=33.6
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-1.png -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-2.png \
  -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-3.png -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-4.png \
  -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-5.png -i $DIR/slide-hyperliquid-cftc-us-route-hong-kong-flag-india-guide-6.png \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30[base];[base][2:v]overlay=0:0:enable='between(t,0,5.6)'[v1];[v1][3:v]overlay=0:0:enable='between(t,5.6,11.2)'[v2];[v2][4:v]overlay=0:0:enable='between(t,11.2,16.8)'[v3];[v3][5:v]overlay=0:0:enable='between(t,16.8,22.4)'[v4];[v4][6:v]overlay=0:0:enable='between(t,22.4,28.0)'[v5];[v5][7:v]overlay=0:0:enable='between(t,28.0,33.6)'[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
ffprobe -v error -show_entries format=duration,size -show_entries stream=width,height,codec_type -of default=noprint_wrappers=1 "$OUT"
