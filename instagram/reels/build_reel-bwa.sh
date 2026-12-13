#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-bwa-crypto-self-regulatory-0-8adcbc9f-b4cd-4e78-a1d5-b713e6544fb3.webp
VO=$DIR/vo-bwa-crypto-self-regulatory-body-india-guide.mp3
OUT=$DIR/reel-bwa-crypto-self-regulatory-body-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=39.1

slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 6.5 "भारत में क्रिप्टो का अपना नियम-संस्था?" "बीडब्ल्यूए-एसआरबी क्या है?" "#C8F169")
FILTER+=$(slide 6.5 13 "ये सरकारी रेगुलेटर नहीं है" "इंडस्ट्री का खुद का नियम-ढाँचा")
FILTER+=$(slide 13 19.5 "क्या करेगा ये बॉडी?" "सुरक्षा, फेयर लिस्टिंग, शिकायत निवारण")
FILTER+=$(slide 19.5 26 "क्या नहीं करेगा?" "न टैक्स बदलेगा, न लाइसेंस देगा")
FILTER+=$(slide 26 32.5 "फंड की गारंटी भी नहीं" "भरोसा करने से पहले नियम जाँचो")
FILTER+=$(slide 32.5 $DUR "सीखने के लिए विज़िट करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
