#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-what-are-crypto-futures-explained-india-guide.webp
VO=$DIR/vo-what-are-crypto-futures-explained-india-guide.mp3
OUT=$DIR/reel-what-are-crypto-futures-explained-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=30.7
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5 "क्रिप्टो फ्यूचर्स क्या हैं?" "अनुबंध, बिना कॉइन खरीदे" "#C8F169")
FILTER+=$(slide 5 10 "दोनों दिशाओं में पोज़िशन" "बढ़ती या गिरती कीमत पर")
FILTER+=$(slide 10 15.5 "लीवरेज का खतरा" "छोटा उल्टा मूव, पूरा मार्जिन खत्म")
FILTER+=$(slide 15.5 20.5 "लिक्विडेशन क्या है?" "मार्जिन खत्म होने पर पोज़िशन बंद")
FILTER+=$(slide 20.5 25.5 "परपेचुअल अनुबंध" "कोई समाप्ति नहीं, फंडिंग फीस लगती है")
FILTER+=$(slide 25.5 $DUR "पहले समझो, फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
