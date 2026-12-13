from PIL import Image, ImageDraw, ImageFont
HEAD="/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB="/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR="/home/hatch/workspace/cryptobeginner/instagram/reels"
SLUG="ledger-nano-gen5-india-launch-price-guide"
slides=[
 ("लेजर नैनो जेन फ़ाइव","भारत में लॉन्च हुआ",(200,241,105)),
 ("कीमत तेईस हज़ार","चार सौ निन्यानवे रुपये",(255,255,255)),
 ("टचस्क्रीन और","क्लियर साइनिंग सुविधा",(255,255,255)),
 ("प्राइवेट कीज़ रहती हैं","ऑफ़लाइन और सुरक्षित",(255,255,255)),
 ("सीड फ़्रेज़ संभालो","डिवाइस सब नहीं बचाता",(255,255,255)),
 ("पहले सीखिए, फिर फ़ैसला कीजिए","क्रिप्टोबिगिनर डॉट इन",(255,255,255)),
]
def wrap(d,t,f,mw):
 words,lines,cur=t.split(),[],""
 for w in words:
  trial=(cur+" "+w).strip()
  if d.textbbox((0,0),trial,font=f)[2]<=mw or not cur: cur=trial
  else: lines.append(cur); cur=w
 if cur: lines.append(cur)
 return lines
for i,(h,s,hc) in enumerate(slides,1):
 im=Image.new("RGBA",(1080,1920),(0,0,0,0)); d=ImageDraw.Draw(im)
 hf=ImageFont.truetype(HEAD,92,layout_engine=ImageFont.Layout.RAQM)
 sf=ImageFont.truetype(SUB,48,layout_engine=ImageFont.Layout.RAQM)
 y=840
 for line in wrap(d,h,hf,980):
  bb=d.textbbox((0,0),line,font=hf); d.text(((1080-(bb[2]-bb[0]))/2-bb[0],y-bb[1]),line,font=hf,fill=hc+(255,)); y+=(bb[3]-bb[1])+10
 y+=40
 for line in wrap(d,s,sf,980):
  bb=d.textbbox((0,0),line,font=sf); d.text(((1080-(bb[2]-bb[0]))/2-bb[0],y-bb[1]),line,font=sf,fill=(255,255,255,255)); y+=(bb[3]-bb[1])+8
 im.save(f"{OUTDIR}/slide-{SLUG}-{i}.png"); print(i,"ok")
