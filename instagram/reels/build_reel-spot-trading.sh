#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-spot-trading-explained-indi-0-4b725c94-828a-408c-8b59-68e0cc678b36.webp
VO=$DIR/vo-spot-trading-explained-india-guide.mp3
OUT=$DIR/reel-spot-trading-explained-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.53

slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.5 "स्पॉट ट्रेडिंग क्या है?" "आज की कीमत, असली सिक्के" "#C8F169")
FILTER+=$(slide 4.5 9 "कोई उधार नहीं" "पूरा पैसा, कोई लीवरेज नहीं")
FILTER+=$(slide 9 13.5 "कोई लिक्विडेशन नहीं" "सिक्के सच में आपके होते हैं")
FILTER+=$(slide 13.5 18 "एक्सचेंज या वॉलेट" "रखें जहाँ आप चाहें")
FILTER+=$(slide 18 22.5 "असली लागत जानो" "फीस, स्प्रेड और एक प्रतिशत टीडीएस")
FILTER+=$(slide 22.5 $DUR "पहले सीखो" "फिर समझदारी से फैसला करो")
FILTER+="drawtext=fontfile=$SUB:text='क्रिप्टोबिगिनर डॉट इन':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,22.5,$DUR)',"
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
