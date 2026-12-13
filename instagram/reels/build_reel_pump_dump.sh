#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-pump-dump.webp
VO=$DIR/vo-what-is-a-pump-and-dump-scheme-india-guide.mp3
OUT=$DIR/reel-what-is-a-pump-and-dump-scheme-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.53
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.31 "पंप एंड डंप क्या है?" "टेलीग्राम सिग्नल का जाल" "#C8F169")
FILTER+=$(slide 5.31 10.61 "ऑर्गनाइज़र पहले ख़रीदते हैं" "सस्ते में चुपचाप जमा करते हैं")
FILTER+=$(slide 10.61 15.92 "आपकी ख़रीद से दाम चढ़ता है" "यही उनका निकलने का रास्ता है")
FILTER+=$(slide 15.92 21.22 "फिर दाम मिनटों में गिरता है" "नुक़सान सिर्फ़ देर वालों का")
FILTER+=$(slide 21.22 $DUR "काउंटडाउन हमेशा रेड फ्लैग है" "गारंटी वाला वादा झूठ है")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.22,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
