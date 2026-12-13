#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-crypto-wallet.webp
VO=$DIR/vo-crypto-wallet-kya-hai.mp3
OUT=$DIR/reel-crypto-wallet-kya-hai.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=27.4

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 5 "क्रिप्टो वॉलेट क्या होता है?" "डिजिटल तिजोरी समझो" "#C8F169")
FILTER+=$(slide 5 10 "प्राइवेट की और सीड फ्रेज़" "वॉलेट इन्हें स्टोर करता है")
FILTER+=$(slide 10 15.5 "दो तरह के वॉलेट" "हॉट - ऑनलाइन, कोल्ड - ऑफ़लाइन")
FILTER+=$(slide 15.5 21 "सीड फ्रेज़ किसी को मत बताओ" "जिसे सीड मिला, उसे कॉइन मिला")
FILTER+=$(slide 21 $DUR "पहले सीखो, फिर फ़ैसला करो" "")
FILTER+="drawtext=fontfile=$SUB:text='cryptobeginner.in':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,21,$DUR)',"
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
