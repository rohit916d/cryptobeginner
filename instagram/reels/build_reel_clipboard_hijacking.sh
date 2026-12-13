#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-clipboard-hijacking-0-704dac14-092d-4ec7-b7f3-cc4bb474d7f4.webp
VO=$DIR/vo-clipboard-hijacking-crypto-malware-swaps-addresses.mp3
OUT=$DIR/reel-clipboard-hijacking-crypto-malware-swaps-addresses.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=$1
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5 "क्लिपबोर्ड हाइजैकिंग क्या है?" "कॉपी-पेस्ट में छिपा खतरा" "#C8F169")
FILTER+=$(slide 5 10 "मैलवेयर एड्रेस बदल देता है" "गलत जगह पहुँचती है रकम")
FILTER+=$(slide 10 15 "पहले और आखिरी अक्षर मिलाओ" "भेजने से पहले खुद जाँचो")
FILTER+=$(slide 15 20 "भरोसेमंद डिवाइस ही इस्तेमाल करो" "अनजान ऐप से बचो")
FILTER+=$(slide 20 25 "छोटा टेस्ट ट्रांसफर करो" "पहले थोड़ी रकम भेजकर देखो")
FILTER+=$(slide 25 $DUR "पहले सीखो, फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
