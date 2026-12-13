#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-address-poisoning.webp
VO=$DIR/vo-what-is-address-poisoning-india-guide.mp3
OUT=$DIR/reel-what-is-address-poisoning-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=23.82
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.76 "एड्रेस पॉइज़निंग क्या है?" "कॉपी-पेस्ट की एक गलती" "#C8F169")
FILTER+=$(slide 4.76 9.53 "स्कैमर नकली एड्रेस छिपाता है" "हिस्ट्री में मिलता-जुलता पता")
FILTER+=$(slide 9.53 14.29 "अगला ट्रांसफर ग़लत वॉलेट में" "पैसा सीधा स्कैमर के पास")
FILTER+=$(slide 14.29 19.06 "हमेशा एड्रेस बुक इस्तेमाल करो" "पूरा एड्रेस ध्यान से जाँचो")
FILTER+=$(slide 19.06 $DUR "पहले छोटा टेस्ट ट्रांसफर करो" "बड़ी रक़म बाद में भेजो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.06,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
