#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-inheritance.webp
VO=$DIR/vo-crypto-inheritance-india-guide.mp3
OUT=$DIR/reel-crypto-inheritance-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=28.07
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.61 "क्रिप्टो विरासत क्या है?" "आपके बाद परिवार का हक़" "#C8F169")
FILTER+=$(slide 5.61 11.23 "बैंक जैसा नॉमिनी नहीं" "वॉलेट में नियम अलग है")
FILTER+=$(slide 11.23 16.84 "वसीयत हक़ देती है" "एक्सेस की चाबी अलग है")
FILTER+=$(slide 16.84 22.46 "लिस्ट बनाओ, सीक्रेट नहीं" "भरोसेमंद व्यक्ति को बताओ")
FILTER+=$(slide 22.46 $DUR "फ्रेज़ वसीयत में मत लिखो" "टैक्स रिकॉर्ड साफ़ रखो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,22.46,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
