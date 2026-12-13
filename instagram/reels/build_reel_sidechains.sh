#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-sidechains.webp
VO=$DIR/vo-what-are-sidechains-india-guide.mp3
OUT=$DIR/reel-what-are-sidechains-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=27.25
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.45 "साइडचेन क्या है?" "मुख्य चेन के साथ अलग चेन" "#C8F169")
FILTER+=$(slide 5.45 10.90 "ब्रिज कैसे काम करता है?" "कॉइन लॉक, दूसरी तरफ रिलीज़")
FILTER+=$(slide 10.90 16.35 "फ़ीस कम, रफ़्तार तेज़" "अपने नियम, अपने वैलिडेटर")
FILTER+=$(slide 16.35 21.80 "सुरक्षा का बड़ा फ़र्क़" "साइडचेन खुद ज़िम्मेदार")
FILTER+=$(slide 21.80 $DUR "ब्रिज रिस्क समझो" "ग़लत नेटवर्क से बचो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.80,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
