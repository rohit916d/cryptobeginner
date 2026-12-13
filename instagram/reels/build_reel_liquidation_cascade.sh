#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-crypto-liquidation-cascade-0-3420c65c-f1bb-4ab9-9ab2-158f41b884ef.webp
VO=$DIR/vo-crypto-liquidation-cascade-explained-india-guide.mp3
OUT=$DIR/reel-crypto-liquidation-cascade-explained-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=27.0
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.5 "लिक्विडेशन कैस्केड क्या है?" "छोटी गिरावट, बड़ी गिरावट कैसे बनती है" "#C8F169")
FILTER+=$(slide 4.5 9 "उधार पर ट्रेड" "पोज़िशन जबरदस्ती बंद होती है")
FILTER+=$(slide 9 13 "बिकवाली बढ़ती है" "दाम और गिरता है, सिलसिला चलता है")
FILTER+=$(slide 13 17.5 "लिवरेज मतलब उधार पर ट्रेड" "छोटा उल्टा मूव, पूरी पोज़िशन खत्म")
FILTER+=$(slide 17.5 22 "नियम सरल है" "समझ के, धीरे, बिना उधार के सीखो")
FILTER+=$(slide 22 $DUR "पहले सीखो, फिर फ़ैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
