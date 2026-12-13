#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-oracle.webp
VO=$DIR/vo-what-is-a-crypto-oracle-india-guide.mp3
OUT=$DIR/reel-what-is-a-crypto-oracle-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=24.78
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.96 "क्रिप्टो ओरेकल क्या है?" "बंद कमरे तक डेटा" "#C8F169")
FILTER+=$(slide 4.96 9.91 "ब्लॉकचेन बंद सिस्टम है" "ख़ुद क़ीमत नहीं देख सकता")
FILTER+=$(slide 9.91 14.87 "ओरेकल बाहर से डेटा लाता है" "प्राइस स्मार्ट कॉन्ट्रैक्ट तक")
FILTER+=$(slide 14.87 19.83 "ग़लत डेटा, बड़ा नुक़सान" "लोन लिक्विडेट हो सकता है")
FILTER+=$(slide 19.83 $DUR "कई स्रोत, ज़्यादा भरोसा" "स्कैम से बचकर रहो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.83,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
