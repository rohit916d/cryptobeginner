#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-node-validators.webp
VO=$DIR/vo-what-is-a-node-validators-india-guide.mp3
OUT=$DIR/reel-what-is-a-node-validators-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=24.85
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.97 "नोड क्या होता है?" "ब्लॉकचेन को चलाता कौन है?" "#C8F169")
FILTER+=$(slide 4.97 9.94 "हर नोड के पास कॉपी" "पूरे लेज़र का पूरा हिसाब")
FILTER+=$(slide 9.94 14.91 "हर ट्रांज़ैक्शन की जाँच" "नियमों से वेरिफ़ाई होता है")
FILTER+=$(slide 14.91 19.88 "वैलिडेटर्स ब्लॉक बनाते हैं" "नए ब्लॉक कन्फर्म करते हैं")
FILTER+=$(slide 19.88 $DUR "कोई एक मालिक नहीं" "पहले सीखो, फिर फ़ैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,19.88,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
