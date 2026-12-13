#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-dusting-attack.webp
VO=$DIR/vo-what-is-a-dusting-attack-india-guide.mp3
OUT=$DIR/reel-what-is-a-dusting-attack-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=25.8
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.16 "डस्टिंग अटैक क्या है?" "वॉलेट में अनजान छोटा डिपॉज़िट" "#C8F169")
FILTER+=$(slide 5.16 10.32 "अटैकर छोटी रकम भेजता है" "आपके एड्रेस जोड़ने के लिए")
FILTER+=$(slide 10.32 15.48 "मकसद ट्रैकिंग है" "होल्डिंग्स और पहचान जानना")
FILTER+=$(slide 15.48 20.64 "इस डस्ट को खर्च मत करो" "किसी लिंक पर क्लिक मत करो")
FILTER+=$(slide 20.64 $DUR "छोड़ देना ही सुरक्षित है" "यही सबसे सही कदम है")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,20.64,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
