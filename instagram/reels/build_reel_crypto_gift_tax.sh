#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-crypto-gift-tax-india-rules-0-3ea3c1ca-b48f-4365-bc96-359004b12953.webp
VO=$DIR/vo-crypto-gift-tax-india-rules-beginners.mp3
OUT=$DIR/reel-crypto-gift-tax-india-rules-beginners.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=26.2

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.5 "क्रिप्टो गिफ्ट पर टैक्स?" "भारत के नियम आसान भाषा में" "#C8F169")
FILTER+=$(slide 4.5 9 "गिफ्ट देना कानूनी है" "लेकिन टैक्स नियम जानना ज़रूरी है")
FILTER+=$(slide 9 13.5 "पचास हज़ार से ज़्यादा गिफ्ट" "गैर-रिश्तेदार से हो तो टैक्स लगेगा")
FILTER+=$(slide 13.5 18 "रिश्तेदारों के गिफ्ट छूटे हुए" "शादी के गिफ्ट भी छूटे हुए हैं")
FILTER+=$(slide 18 22.5 "गिफ्ट पर टीडीएस नहीं लगता" "टीडीएस सिर्फ बेचने पर लगता है")
FILTER+=$(slide 22.5 $DUR "पहले सीखो फिर फ़ैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
