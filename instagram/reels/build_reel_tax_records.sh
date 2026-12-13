#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-tax-records.webp
VO=$DIR/vo-how-to-keep-crypto-records-india-tax-filing.mp3
OUT=$DIR/reel-how-to-keep-crypto-records-india-tax-filing.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=27.5
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.5 "क्रिप्टो टैक्स रिकॉर्ड कैसे रखें?" "फाइलिंग आसान बनाओ" "#C8F169")
FILTER+=$(slide 5.5 11 "हर ट्रेड नोट करो" "तारीख, मात्रा, रुपये में कीमत")
FILTER+=$(slide 11 16.5 "स्टेटमेंट हर महीने सेव करो" "टीडीएस सर्टिफिकेट भी रखो")
FILTER+=$(slide 16.5 22 "वॉलेट ट्रांसफर का कारण लिखो" "बाद में सवाल नहीं उठेगा")
FILTER+=$(slide 22 $DUR "10 मिनट का मंथली रूटीन" "पहले सीखो, फिर फ़ैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,22,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
