#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-fud-fomo.webp
VO=$DIR/vo-how-to-read-crypto-news-without-fud-fomo-india-guide.mp3
OUT=$DIR/reel-how-to-read-crypto-news-without-fud-fomo-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.94
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.39 "फ़ड और फ़ोमो क्या है?" "क्रिप्टो न्यूज़ का सच समझो" "#C8F169")
FILTER+=$(slide 5.39 10.78 "फ़ड = डर फैलाना" "डर और शक वाली ख़बरें")
FILTER+=$(slide 10.78 16.16 "फ़ोमो = छूटने का डर" "जल्दबाज़ी में ग़लत फ़ैसला")
FILTER+=$(slide 16.16 21.55 "पहले चेक करो" "सोर्स, तारीख़, पूरी ख़बर पढ़ो")
FILTER+=$(slide 21.55 $DUR "हेडलाइन पर भरोसा नहीं" "पहले सीखो, फिर फ़ैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.55,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
