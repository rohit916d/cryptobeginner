#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-is-bitcoin-going-to-zero-0-221e8ce1-685e-4b1f-b2a0-1f8d8ac9a501.webp
VO=$DIR/vo-is-bitcoin-going-to-zero-india-guide.mp3
OUT=$DIR/reel-is-bitcoin-going-to-zero-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=28.26
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.5 "बिटकॉइन खत्म हो गया?" "ऐसे सर्च अचानक क्यों बढ़ते हैं" "#C8F169")
FILTER+=$(slide 4.5 9 "कीमत गिरना अलग है" "ज़ीरो होना अलग बात है")
FILTER+=$(slide 9 13.5 "ज़ीरो का मतलब क्या है" "नेटवर्क का पूरा बंद होना")
FILTER+=$(slide 13.5 18 "न लेनदेन न नेटवर्क" "तब ही ज़ीरो की बात बनेगी")
FILTER+=$(slide 18 22.5 "घबराहट में सावधान रहो" "नकली रिकवरी मैसेज से बचो")
FILTER+=$(slide 22.5 $DUR "पहले सीखो फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
