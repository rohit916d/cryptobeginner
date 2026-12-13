#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-faucet-safe.webp
VO=$DIR/vo-how-to-use-crypto-faucet-safely-india-guide.mp3
OUT=$DIR/reel-how-to-use-crypto-faucet-safely-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=25.14
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.03 "फॉसेट सेफ़ली कैसे यूज़ करें?" "फ्री टोकन, बिना रिस्क के" "#C8F169")
FILTER+=$(slide 5.03 10.06 "पहले टेस्टनेट से प्रैक्टिस" "गलती की कोई क़ीमत नहीं")
FILTER+=$(slide 10.06 15.08 "अलग ईमेल, ख़ाली वॉलेट" "असली वॉलेट से दूर रखो")
FILTER+=$(slide 15.08 20.11 "फ्रेज़ कभी मत देना" "अनलॉक फ़ीस कभी मत भरना")
FILTER+=$(slide 20.11 $DUR "एड्रेस दोबारा चेक करो" "नेटवर्क वेरिफ़ाई करके विड्रॉल")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,20.11,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
