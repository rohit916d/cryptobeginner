#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-proof-of-reserves.webp
VO=$DIR/vo-what-is-proof-of-reserves-india-guide.mp3
OUT=$DIR/reel-what-is-proof-of-reserves-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.4
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.28 "प्रूफ़ ऑफ़ रिज़र्व्स क्या है?" "बैलेंस असली है या नंबर?" "#C8F169")
FILTER+=$(slide 5.28 10.56 "वॉलेट पता पब्लिक होता है" "ब्लॉकचेन पर कॉइन्स देखो")
FILTER+=$(slide 10.56 15.84 "मर्कल ट्री से गिनती" "जानकारी छिपी रहती है")
FILTER+=$(slide 15.84 21.12 "सिर्फ़ एसेट्स काफ़ी नहीं" "देनदारियाँ भी देखो")
FILTER+=$(slide 21.12 $DUR "रिपोर्ट पढ़ना सीखो" "रिकॉर्ड अपने पास रखो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.12,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
