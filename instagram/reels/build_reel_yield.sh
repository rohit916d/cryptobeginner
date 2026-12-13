#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-yield-farming.webp
VO=$DIR/vo-what-is-yield-farming.mp3
OUT=$DIR/reel-what-is-yield-farming.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=28.0
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.5 "यील्ड फार्मिंग क्या है?" "डेफ़ाई रिवॉर्ड समझो" "#C8F169")
FILTER+=$(slide 5.5 11 "लिक्विडिटी पूल में क्रिप्टो" "रिवॉर्ड वहीं से आता है")
FILTER+=$(slide 11 16.5 "रिवॉर्ड कहाँ से आता है?" "ट्रेडिंग फीस, इंटरेस्ट, नए टोकन")
FILTER+=$(slide 16.5 22 "बड़ा एपीवाई, बड़ा रिस्क" "लॉस, बग और रग पुल से बचो")
FILTER+=$(slide 22 $DUR "पहले सीखो, फिर फ़ैसला करो" "")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,22,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
