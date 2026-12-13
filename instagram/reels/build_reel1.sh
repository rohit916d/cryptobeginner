#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$(ls $DIR/media-generation-reel-bg-bitcoin-*.webp | head -1)
VO=$DIR/vo1.mp3
OUT=$DIR/reel1-bitcoin-kya-hai.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=24.3

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.5 "बिटकॉइन क्या है?" "30 सेकंड में समझो" "#C8F169")
FILTER+=$(slide 4.5 9 "एक डिजिटल पैसा" "न बैंक का, न सरकार का कंट्रोल")
FILTER+=$(slide 9 13.5 "ब्लॉकचेन पर चलता है" "हज़ारों कंप्यूटरों का पब्लिक हिसाब")
FILTER+=$(slide 13.5 18 "इसे कोई बंद नहीं कर सकता" "नकली बनाना लगभग नामुमकिन")
FILTER+=$(slide 18 $DUR "क़ीमत ऊपर-नीचे होती है" "पहले सीखो, फिर फ़ैसला करो")
FILTER+="drawtext=fontfile=$SUB:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,18,$DUR)',"
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
