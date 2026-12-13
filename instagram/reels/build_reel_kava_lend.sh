#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-kava-lend-exploit-3-76-million-drained-india-guide.webp
VO=$DIR/vo-kava-lend-exploit-3-76-million-drained-india-guide.mp3
OUT=$DIR/reel-kava-lend-exploit-3-76-million-drained-india-guide.mp4
DUR=31.26
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-1.png -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-2.png \
  -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-3.png -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-4.png \
  -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-5.png -i $DIR/slide-kava-lend-exploit-3-76-million-drained-india-guide-6.png \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30[base];[base][2:v]overlay=0:0:enable='between(t,0,5.21)'[v1];[v1][3:v]overlay=0:0:enable='between(t,5.21,10.42)'[v2];[v2][4:v]overlay=0:0:enable='between(t,10.42,15.63)'[v3];[v3][5:v]overlay=0:0:enable='between(t,15.63,20.84)'[v4];[v4][6:v]overlay=0:0:enable='between(t,20.84,26.05)'[v5];[v5][7:v]overlay=0:0:enable='between(t,26.05,31.26)'[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
ffprobe -v error -show_entries format=duration,size -show_entries stream=width,height,codec_type -of default=noprint_wrappers=1 "$OUT"
