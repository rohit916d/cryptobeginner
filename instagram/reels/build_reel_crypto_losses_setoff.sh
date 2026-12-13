#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-crypto-losses-setoff.webp
VO=$DIR/vo-can-you-set-off-crypto-losses-india-guide.mp3
OUT=$DIR/reel-can-you-set-off-crypto-losses-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=24.71
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.94 "क्रिप्टो लॉस सेट ऑफ़ होगा?" "प्रॉफ़िट से लॉस काट सकते हैं?" "#C8F169")
FILTER+=$(slide 4.94 9.88 "भारत में जवाब है नहीं" "लॉस से गेन कैंसल नहीं होता")
FILTER+=$(slide 9.88 14.82 "कैरी फ़ॉरवर्ड भी नहीं" "अगले साल भी नहीं मिलेगा फ़ायदा")
FILTER+=$(slide 14.82 19.76 "हर गेन पर अलग टैक्स" "तीस प्रतिशत टैक्स अलग से लगेगा")
FILTER+=$(slide 19.76 $DUR "लॉस भी रिपोर्ट करो" "शेड्यूल वीडीए में हर ट्रेड लिखो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.76,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
