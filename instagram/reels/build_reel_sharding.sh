#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-what-is-sharding-blockchain-scaling-explained.webp
VO=$DIR/vo-what-is-sharding-blockchain-scaling-explained.mp3
OUT=$DIR/reel-what-is-sharding-blockchain-scaling-explained.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=28.0

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.5 "यू पी आई बनाम बिटकॉइन" "हज़ारों बनाम सिर्फ़ सात" "#C8F169")
FILTER+=$(slide 4.5 9.5 "ब्लॉकचैन की एक ही लेन" "सब कुछ एक के बाद एक")
FILTER+=$(slide 9.5 14.5 "शार्डिंग क्या है?" "ब्लॉकचैन के कई समानांतर टुकड़े")
FILTER+=$(slide 14.5 19.5 "हर टुकड़ा खुद काम करे" "ज़्यादा स्पीड, कम फीस")
FILTER+=$(slide 19.5 23.5 "अपग्रेड-स्कैम से सावधान" "सिर्फ़ भरोसेमंद स्रोत पर भरोसा")
FILTER+=$(slide 23.5 $DUR "पूरी गाइड पढ़ो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
