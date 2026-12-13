#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-optimjack-optimizely-malware-178-sites-india-guide.webp
VO=$DIR/vo-optimjack-optimizely-malware-178-sites-india-guide.mp3
OUT=$DIR/reel-optimjack-optimizely-malware-178-sites-india-guide.mp4
DUR=26.51
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-1.png -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-2.png \
  -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-3.png -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-4.png \
  -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-5.png -i $DIR/slide-optimjack-optimizely-malware-178-sites-india-guide-6.png \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30[base];[base][2:v]overlay=0:0:enable='between(t,0,4.42)'[v1];[v1][3:v]overlay=0:0:enable='between(t,4.42,8.84)'[v2];[v2][4:v]overlay=0:0:enable='between(t,8.84,13.26)'[v3];[v3][5:v]overlay=0:0:enable='between(t,13.26,17.68)'[v4];[v4][6:v]overlay=0:0:enable='between(t,17.68,22.10)'[v5];[v5][7:v]overlay=0:0:enable='between(t,22.10,26.51)'[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
ffprobe -v error -show_entries format=duration,size -show_entries stream=width,height,codec_type -of default=noprint_wrappers=1 "$OUT"
