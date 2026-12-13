#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-crypto-etf.webp
VO=$DIR/vo-what-is-a-crypto-etf.mp3
OUT=$DIR/reel-what-is-a-crypto-etf.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=34.5
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 6.9 "क्रिप्टो ईटीएफ क्या है?" "फंड से क्रिप्टो एक्सपोज़र" "#C8F169")
FILTER+=$(slide 6.9 13.8 "फंड कॉइन स्टोर करता है" "आप सिर्फ़ यूनिट्स खरीदते हो")
FILTER+=$(slide 13.8 20.7 "असली कॉइन आपके पास नहीं" "ब्रोकर अकाउंट से ट्रेडिंग")
FILTER+=$(slide 20.7 27.6 "भारत में अभी कोई ईटीएफ नहीं" "सेबी अप्रूव्ड कोई नहीं है")
FILTER+=$(slide 27.6 $DUR "पहले सीखो, फिर फ़ैसला करो" "")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,27.6,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
