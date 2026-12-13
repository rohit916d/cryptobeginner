#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-governance-tokens.webp
VO=$DIR/vo-what-are-governance-tokens-india-guide.mp3
OUT=$DIR/reel-what-are-governance-tokens-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.87
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.37 "गवर्नेंस टोकन क्या है?" "वोट देने का अधिकार देने वाला टोकन" "#C8F169")
FILTER+=$(slide 5.37 10.75 "फ़ैसलों पर वोट" "प्रोटोकॉल बदलाव पर कम्युनिटी वोट")
FILTER+=$(slide 10.75 16.12 "एक टोकन, एक वोट" "फ़ीस और नई सुविधाओं पर राय")
FILTER+=$(slide 16.12 21.49 "बड़े होल्डर, ज़्यादा ताक़त" "हर वोट बराबर नहीं होता")
FILTER+=$(slide 21.49 $DUR "पहले समझो, फिर हिस्सा लो" "पहले सीखो, फिर फ़ैसला करो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21.49,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
