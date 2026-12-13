#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-bitcoin-backed-loans-india-0-9c0eac4e-f3e8-4f1e-bc94-26dbc244d638.webp
VO=$DIR/vo-bitcoin-backed-loans-india-guide.mp3
OUT=$DIR/reel-bitcoin-backed-loans-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=28.6
slide() {
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}
FILTER=""
FILTER+=$(slide 0 4.8 "बिटकॉइन बेचे बिना लोन?" "गिरवी रखकर रुपये लेने का तरीका" "#C8F169")
FILTER+=$(slide 4.8 9.6 "बिटकॉइन गिरवी रुपये उधार" "एनबीएफसी से लोन मिलता है")
FILTER+=$(slide 9.6 14.4 "मल्टीसिग वॉलेट में सुरक्षित" "कीमत के पचास प्रतिशत तक")
FILTER+=$(slide 14.4 19.2 "लोन चुकाओ बिटकॉइन वापस" "बेचना ज़रूरी नहीं")
FILTER+=$(slide 19.2 24.0 "कीमत गिरे तो सावधान" "टॉप-अप या फ़ोर्स्ड सेलिंग हो सकती है")
FILTER+=$(slide 24.0 $DUR "पहले शर्तें समझो" "क्रिप्टोबिगिनर डॉट इन")
FILTER=${FILTER%,}
ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
