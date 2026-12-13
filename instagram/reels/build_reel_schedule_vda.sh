#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-schedule-vda.webp
VO=$DIR/vo-schedule-vda-explained-india-itr-guide.mp3
OUT=$DIR/reel-schedule-vda-explained-india-itr-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.64
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.33 "शेड्यूल वीडीए क्या है?" "आईटीआर में क्रिप्टो कहाँ जाता है" "#C8F169")
FILTER+=$(slide 5.33 10.66 "हर ट्रांसफर एक रो में" "तारीख, लागत और पूरी कीमत भरो")
FILTER+=$(slide 10.66 15.99 "टीडीएस क्रेडिट मैच करो" "एक प्रतिशत टीडीएस ध्यान से देखो")
FILTER+=$(slide 15.99 21.32 "लॉस से प्रॉफ़िट कैंसल नहीं" "हर ट्रेड का रिकॉर्ड अलग रखो")
FILTER+=$(slide 21.32 $DUR "रिकॉर्ड पहले से तैयार रखो" "पहले सीखो, फिर फाइल करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.32,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
