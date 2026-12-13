#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-ed-crypto-searches-fema-ind-0-fbe8adcf-c6b1-4bc8-baf4-d2d9c3b47c4b.webp
VO=$DIR/vo-ed-crypto-searches-fema-india-guide.mp3
OUT=$DIR/reel-ed-crypto-searches-fema-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.8
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.5 "ईडी की छापेमारी?" "घबराएँ नहीं पहले समझें" "#C8F169")
FILTER+=$(slide 4.5 9 "आरोप क्या है?" "बिना अनुमति विदेश में पैसा भेजना")
FILTER+=$(slide 9 13.5 "छापा लगना ही दोष नहीं" "आरोप अभी सिर्फ आरोप है")
FILTER+=$(slide 13.5 18 "दो अलग बातें" "रजिस्टर्ड एक्सचेंज पर सामान्य खरीद-बिक्री")
FILTER+=$(slide 18 22.5 "विदेशी ट्रांसफर से पहले" "नियम और अधिकृत रास्ता ज़रूर जाँचें")
FILTER+=$(slide 22.5 $DUR "सीखो फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
