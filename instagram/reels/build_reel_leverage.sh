#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-leverage.webp
VO=$DIR/vo-crypto-leverage-explained-why-beginners-should-avoid-it.mp3
OUT=$DIR/reel-crypto-leverage-explained-why-beginners-should-avoid-it.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=25.9
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.18 "लेवरेज क्या होता है?" "दस गुना ट्रेड का मतलब" "#C8F169")
FILTER+=$(slide 5.18 10.36 "दस हज़ार से लाख की ट्रेड" "उधार की ताकत, बड़ा रिस्क")
FILTER+=$(slide 10.36 15.54 "नुकसान भी दस गुना" "थोड़ा गिरा तो सब खत्म")
FILTER+=$(slide 15.54 20.72 "लिक्विडेशन क्या है?" "एक्सचेंज खुद ट्रेड बंद करता है")
FILTER+=$(slide 20.72 $DUR "बिगिनर्स दूर रहें" "पहले सीखो, फिर फैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,20.72,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
