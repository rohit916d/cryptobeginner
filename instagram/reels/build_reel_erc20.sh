#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-erc20.webp
VO=$DIR/vo-what-is-erc-20-token-standards-india-guide.mp3
OUT=$DIR/reel-what-is-erc-20-token-standards-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.99
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.40 "ईआरसी ट्वेंटी क्या है?" "एक साझा नियम पुस्तिका" "#C8F169")
FILTER+=$(slide 5.40 10.80 "हज़ारों टोकन, एक वॉलेट" "एथेरियम का साझा स्टैंडर्ड")
FILTER+=$(slide 10.80 16.19 "नाम कॉपी हो सकता है" "कॉन्ट्रैक्ट एड्रेस नहीं")
FILTER+=$(slide 16.19 21.59 "नेटवर्क ज़रूर मिलाओ" "ग़लत नेटवर्क, टोकन फँसेगा")
FILTER+=$(slide 21.59 $DUR "अप्रूव ध्यान से पढ़ो" "भेजने से पहले दोबारा चेक")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.59,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
