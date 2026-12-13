#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-coindcx-hack-explained-0-0fbc9ef8-df23-40da-ae44-84c806c4760f.webp
VO=$DIR/vo-coindcx-hack-explained-what-happened-india-guide.mp3
OUT=$DIR/reel-coindcx-hack-explained-what-happened-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=$1
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5 "कॉइनडीसीएक्स हैक क्या हुआ?" "खबर के पीछे की सच्चाई" "#C8F169")
FILTER+=$(slide 5 10 "पुराने वॉलेट से रकम निकली" "करीब सोलह मिलियन यूएसडीटी का नुकसान")
FILTER+=$(slide 10 15 "पहले इनकार, फिर पुष्टि" "एक्सचेंज ने बाद में माना")
FILTER+=$(slide 15 20 "यूज़र फंड सुरक्षित, दावा है" "फिर भी सवाल बाकी हैं")
FILTER+=$(slide 20 25 "नकली रिफंड मैसेज से बचो" "हैक के बाद स्कैम बढ़ते हैं")
FILTER+=$(slide 25 $DUR "पहले सीखो, फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
