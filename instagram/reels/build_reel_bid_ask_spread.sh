#!/bin/bash
set -e
DIR=~/workspace/cryptobeginner/instagram/reels
BG=$DIR/media-generation-bg-what-is-a-bid-ask-spread-in-0-c3c875a6-45df-4644-9154-1034a3d70849.webp
VO=$DIR/vo-what-is-a-bid-ask-spread-india-guide.mp3
OUT=$DIR/reel-what-is-a-bid-ask-spread-india-guide.mp4
HEAD=/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf
SUB=/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf
DUR=29.3

slide() { # $1=start $2=end $3=headline $4=subline $5=headcolor
  local s=$1 e=$2 h="$3" sub="$4" hc=${5:-white}
  echo -n "drawtext=fontfile=$HEAD:text='$h':fontcolor=$hc:fontsize=92:x=(w-text_w)/2:y=(h-text_h)/2-120:enable='between(t,$s,$e)',"
  echo -n "drawtext=fontfile=$SUB:text='$sub':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=(h-text_h)/2+40:enable='between(t,$s,$e)',"
}

FILTER=""
FILTER+=$(slide 0 4.8 "हर ट्रेड में छिपी लागत" "बिड-आस्क स्प्रेड क्या है?" "#C8F169")
FILTER+=$(slide 4.8 9.6 "बिड क्या है?" "खरीदार जो कीमत देने को तैयार है")
FILTER+=$(slide 9.6 14.4 "आस्क क्या है?" "विक्रेता जो कीमत मांग रहा है")
FILTER+=$(slide 14.4 19.2 "बीच का अंतर ही स्प्रेड है" "हर खरीद-बिक्री पर यही लागत लगती है")
FILTER+=$(slide 19.2 24.1 "स्प्रेड कब चौड़ा होता है?" "जब खरीदार-बिक्रेता कम हों")
FILTER+=$(slide 24.1 $DUR "लागत कम कैसे करें?" "लिक्विड पेयर चुनो, स्प्रेड पहले देखो")
FILTER+="drawtext=fontfile=$SUB:text='क्रिप्टोबिगिनर डॉट इन':fontcolor=#C8F169:fontsize=56:x=(w-text_w)/2:y=h-320:enable='between(t,24.1,$DUR)',"
FILTER=${FILTER%,}

ffmpeg -y -loop 1 -i "$BG" -i "$VO" \
  -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,$FILTER[v];[1:a]apad=whole_dur=$DUR[a]" \
  -map "[v]" -map "[a]" -t $DUR -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -c:a aac -b:a 128k -movflags +faststart "$OUT"
echo "DONE: $OUT"
