#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/bg-secure-exchange-2fa.webp
VO=$DIR/vo-how-to-secure-crypto-exchange-account-india-guide.mp3
OUT=$DIR/reel-how-to-secure-crypto-exchange-account-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=30.7

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 5 "सिर्फ़ पासवर्ड काफ़ी नहीं!" "एक्सचेंज अकाउंट की सुरक्षा" "#C8F169")
FILTER+=$(slide 5 10.2 "मज़बूत, अनोखा पासवर्ड" "हर साइट के लिए अलग")
FILTER+=$(slide 10.2 15.4 "ऑथेंटिकेटर ऐप चालू करो" "एसएमएस कोड से ज़्यादा सुरक्षित")
FILTER+=$(slide 15.4 20.6 "बैकअप कोड्स ऑफ़लाइन रखो" "कागज़ पर लिखकर सुरक्षित जगह")
FILTER+=$(slide 20.6 25.8 "विदड्रॉल लिस्ट + अलर्ट्स" "अनजान लेन-देन पर तुरंत खबर")
FILTER+=$(slide 25.8 $DUR "पूरी चेकलिस्ट पढ़ें" "cryptobeginner.in" "#C8F169")
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
