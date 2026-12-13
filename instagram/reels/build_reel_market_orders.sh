#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-market-orders.webp
VO=$DIR/vo-market-order-vs-limit-order-india-guide.mp3
OUT=$DIR/reel-market-order-vs-limit-order-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=25.45
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.09 "मार्केट या लिमिट ऑर्डर?" "फर्क समझो, गलती से बचो" "#C8F169")
FILTER+=$(slide 5.09 10.18 "मार्केट ऑर्डर तुरंत पूरा" "लेकिन अंतिम दाम पक्का नहीं")
FILTER+=$(slide 10.18 15.27 "लिमिट ऑर्डर आपका दाम" "दाम पहुँचे, तभी ट्रेड होगा")
FILTER+=$(slide 15.27 20.36 "स्लिपेज से सावधान रहो" "खुला ऑर्डर अचानक पूरा हो सकता है")
FILTER+=$(slide 20.36 $DUR "फीस का फर्क भी समझो" "पहले सीखो, फिर ऑर्डर लगाओ")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,20.36,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
