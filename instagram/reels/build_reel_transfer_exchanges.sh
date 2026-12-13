#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-transfer-exchanges.webp
VO=$DIR/vo-how-to-transfer-crypto-between-exchanges-india-guide.mp3
OUT=$DIR/reel-how-to-transfer-crypto-between-exchanges-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.05
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.21 "एक्सचेंज से एक्सचेंज ट्रांसफर?" "एक गलत नेटवर्क, पैसा गायब" "#C8F169")
FILTER+=$(slide 5.21 10.42 "दोनों तरफ एक ही नेटवर्क चुनो" "एड्रेस और मेमो ध्यान से डालो")
FILTER+=$(slide 10.42 15.63 "पहले छोटा टेस्ट ट्रांसफर करो" "पहुँचने पर ही बड़ी रकम भेजो")
FILTER+=$(slide 15.63 20.84 "विड्रॉल फीस जाँच लो" "ट्रांज़ैक्शन आईडी संभाल कर रखो")
FILTER+=$(slide 20.84 $DUR "अपने खातों में ट्रांसफर बिक्री नहीं" "पहले सीखो, फिर भेजो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,20.84,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
