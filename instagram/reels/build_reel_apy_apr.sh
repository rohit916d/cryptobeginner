#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-apy-vs-apr.webp
VO=$DIR/vo-apy-vs-apr-crypto-staking-india-guide.mp3
OUT=$DIR/reel-apy-vs-apr-crypto-staking-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=29.22
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 5.84 "एपीवाई या एपीआर?" "स्टेकिंग नंबर का असली मतलब" "#C8F169")
FILTER+=$(slide 5.84 11.69 "एपीआर साधारण दर" "बिना कंपाउंडिंग के")
FILTER+=$(slide 11.69 17.53 "एपीवाई में कंपाउंडिंग" "रिवॉर्ड पर फिर रिवॉर्ड")
FILTER+=$(slide 17.53 23.38 "दस प्रतिशत का उदाहरण" "मासिक कंपाउंडिंग से बड़ा नंबर")
FILTER+=$(slide 23.38 $DUR "दर बदल सकती है" "लॉक-इन और फ़ीस भी देखो")
FILTER+="drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,23.38,$DUR)',"
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
