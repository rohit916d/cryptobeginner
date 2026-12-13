#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-fiu-registered-exchange-0-e1285503-f9a6-46c7-b277-baa3176107fd.webp
VO=$DIR/vo-how-to-check-if-exchange-is-fiu-registered-india-guide.mp3
OUT=$DIR/reel-how-to-check-if-exchange-is-fiu-registered-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=27.9

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=84:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=46:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.6 "एफ़आईयू रजिस्टर्ड?" "एक्सचेंज जाँचने के पाँच कदम" "#C8F169")
FILTER+=$(slide 4.6 9.2 "दावा मत मानिए" "खुद जाँचिए, पाँच कदम")
FILTER+=$(slide 9.2 13.8 "लीगल नाम खोजिए" "कंप्लायंस पेज ध्यान से पढ़िए")
FILTER+=$(slide 13.8 18.4 "आधिकारिक घोषणा से मिलान" "केवाईसी और टीडीएस संकेत देखिए")
FILTER+=$(slide 18.4 23.0 "रजिस्ट्रेशन गारंटी नहीं" "न सुरक्षा, न जमा बीमा")
FILTER+=$(slide 23.0 $DUR "सीखने के लिए विज़िट कीजिए" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
