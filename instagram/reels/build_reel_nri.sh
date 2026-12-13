#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-nri-crypto-rules-0-e8eccb33-8a9d-40b7-9673-9e8e86ef023b.webp
VO=$DIR/vo-nri-crypto-rules-india-accounts-tax-fema-guide.mp3
OUT=$DIR/reel-nri-crypto-rules-india-accounts-tax-fema-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=30.83
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5 "एनआरआई और क्रिप्टो?" "नियम पहले समझ लो" "#C8F169")
FILTER+=$(slide 5 10 "अकाउंट रेज़िडेंसी पर निर्भर" "बैंक अकाउंट का टाइप मायने रखता है")
FILTER+=$(slide 10 15 "एनआरई बनाम एनआरओ" "फर्क लेनदेन बदलता है")
FILTER+=$(slide 15 20 "तीस प्रतिशत टैक्स" "एक प्रतिशत टीडीएस भी लागू")
FILTER+=$(slide 20 25 "फेमा नियम सीमा पार" "दूसरे के अकाउंट से ट्रेड मत करो")
FILTER+=$(slide 25 $DUR "पहले सीखो फिर फैसला करो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
