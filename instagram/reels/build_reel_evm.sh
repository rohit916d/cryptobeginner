#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
SLUG=what-is-ethereum-virtual-machine-india-guide
BG=$(ls $DIR/media-generation-bg-evm-explained-*.webp | head -1)
VO=$DIR/vo-$SLUG.mp3
OUT=$DIR/reel-$SLUG.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=29.82

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.8 "ईवीएम क्या है?" "इथेरियम वर्चुअल मशीन" "#C8F169")
FILTER+=$(slide 4.8 9.5 "एक शेयर्ड वर्ल्ड कंप्यूटर" "हज़ारों कंप्यूटर मिलकर चलाते हैं")
FILTER+=$(slide 9.5 14.5 "गैस फीस क्यों लगती है?" "ईवीएम हर कदम की गिनती करता है")
FILTER+=$(slide 14.5 19.5 "पॉलिगन पर वही ऐप्स" "सस्ती फीस में चलते हैं")
FILTER+=$(slide 19.5 24.5 "ग़लत नेटवर्क = खोए कॉइन्स" "ट्रांसफर से पहले नेटवर्क चुनें")
FILTER+=$(slide 24.5 $DUR "पहले सीखो फिर करो" "पूरी गाइड क्रिप्टोबिगिनर डॉट इन पर")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
ls -la "$OUT"
