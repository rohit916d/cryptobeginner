#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-pow-vs-pos.webp
VO=$DIR/vo-proof-of-work-vs-proof-of-stake-india-guide.mp3
OUT=$DIR/reel-proof-of-work-vs-proof-of-stake-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=24.90
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.98 "प्रूफ़ ऑफ़ वर्क क्या है?" "बनाम प्रूफ़ ऑफ़ स्टेक" "#C8F169")
FILTER+=$(slide 4.98 9.96 "माइनिंग में पहेली सुलझती है" "बिजली ख़र्च, ब्लॉक जुड़ता है")
FILTER+=$(slide 9.96 14.94 "स्टेक में कॉइन्स लॉक होते हैं" "वैलिडेटर नेटवर्क बचाते हैं")
FILTER+=$(slide 14.94 19.92 "ग़लती पर स्टेक कटता है" "ईमानदारी ही सुरक्षा है")
FILTER+=$(slide 19.92 $DUR "ऊर्जा बनाम जमा पूंजी" "दोनों का सुरक्षा मॉडल")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.92,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
