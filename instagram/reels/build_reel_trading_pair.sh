#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-trading-pair.webp
VO=$DIR/vo-what-is-a-trading-pair-india-guide.mp3
OUT=$DIR/reel-what-is-a-trading-pair-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=29.58
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=88:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.92 "ट्रेडिंग पेयर क्या है?" "बीटीसी आईएनआर का मतलब समझो" "#C8F169")
FILTER+=$(slide 5.92 11.83 "बेस और कोट समझो" "पहला बेस, दूसरा कोट होता है")
FILTER+=$(slide 11.83 17.75 "दाम अलग क्यों दिखता है?" "हर बाज़ार का दाम अलग होता है")
FILTER+=$(slide 17.75 23.66 "गलत पेयर महंगा पड़ता है" "स्प्रेड और डबल खर्च बढ़ सकता है")
FILTER+=$(slide 23.66 $DUR "नाम दोबारा पढ़कर ऑर्डर करो" "पहले सीखो, फिर फैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,23.66,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
