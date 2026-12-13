#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-what-is-a-watch-only-wallet-0-170933e8-ea25-4050-95e2-f4296d23e9cb.webp
VO=$DIR/vo-what-is-a-watch-only-wallet-india-guide.mp3
OUT=$DIR/reel-what-is-a-watch-only-wallet-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=$1
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.5 "वॉच-ओनली वॉलेट क्या है?" "बिना खतरे के बैलेंस देखो" "#C8F169")
FILTER+=$(slide 4.5 9.5 "सिर्फ देखने वाला वॉलेट" "बैलेंस और लेनदेन दिखते हैं")
FILTER+=$(slide 9.5 14.5 "खर्च करना नामुमकिन" "प्राइवेट कीज़ इसमें होती ही नहीं")
FILTER+=$(slide 14.5 19.5 "चोरी का खतरा बहुत कम" "हार्डवेयर वॉलेट लॉकर में सुरक्षित")
FILTER+=$(slide 19.5 24.5 "सावधान रहो" "कीज़ माँगने वाला धोखा है")
FILTER+=$(slide 24.5 $DUR "पहले सीखो, फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
