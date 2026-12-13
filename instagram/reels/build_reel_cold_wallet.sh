#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-cold-wallet.webp
VO=$DIR/vo-cold-wallet-setup-guide-first-hardware-wallet.mp3
OUT=$DIR/reel-cold-wallet-setup-guide-first-hardware-wallet.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=32.22
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 6.44 "कोल्ड वॉलेट क्या है?" "इंटरनेट से दूर, सबसे सुरक्षित" "#C8F169")
FILTER+=$(slide 6.44 12.88 "सिर्फ़ ऑफ़िशियल से खरीदो" "नकली डिवाइस से बचो")
FILTER+=$(slide 12.88 19.32 "रिकवरी फ्रेज़ ऑफ़लाइन रखो" "फ़ोटो कभी मत लो")
FILTER+=$(slide 19.32 25.76 "एड्रेस स्क्रीन पर देखो" "पहले छोटा टेस्ट ट्रांसफ़र")
FILTER+=$(slide 25.76 $DUR "मज़बूत पिन रखो" "सुरक्षा आपकी ज़िम्मेदारी")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,25.76,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
