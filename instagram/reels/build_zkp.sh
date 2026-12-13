#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
SLUG=what-is-a-zero-knowledge-proof-india-guide
BG=$DIR/bg-zero-knowledge-proof.webp
VO=$DIR/vo-$SLUG.mp3
OUT=$DIR/reel-$SLUG.mp4
COVER=$DIR/cover-$SLUG.jpg
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=25.7

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.8 "ज़ीरो-नॉलेज प्रूफ क्या है?" "30 सेकंड में समझो" "#C8F169")
FILTER+=$(slide 4.8 9.6 "उम्र साबित, कार्ड नहीं दिखाओ" "आधार दिखाए बिना बात साबित")
FILTER+=$(slide 9.6 14.4 "एक खास गणित का तरीका" "सच साबित हो, जानकारी छिपी रहे")
FILTER+=$(slide 14.4 19.2 "ब्लॉकचेन को सस्ता बनाता है" "और आपकी प्राइवेसी बचाता है")
FILTER+=$(slide 19.2 $DUR "पहले सीखो, फिर फ़ैसला करो" "पूरी गाइड cryptobeginner.in पर")
FILTER+="drawtext=fontfile=$SUB:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.2,$DUR)',"
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
ffmpeg -y -ss 2 -i "$OUT" -frames:v 1 "$COVER"
echo "DONE: $OUT"
ffprobe -v error -show_entries stream=width,height,duration -show_entries format=size -of default=noprint_wrappers=1 "$OUT"
