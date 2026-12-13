from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
slides = [
    ("ईडी की छापेमारी?", "घबराएँ नहीं पहले समझें", (200, 241, 105)),
    ("आरोप क्या है?", "बिना अनुमति विदेश में पैसा भेजना", (255, 255, 255)),
    ("छापा लगना ही दोष नहीं", "आरोप अभी सिर्फ आरोप है", (255, 255, 255)),
    ("दो अलग बातें", "रजिस्टर्ड एक्सचेंज पर सामान्य खरीद-बिक्री", (255, 255, 255)),
    ("विदेशी ट्रांसफर से पहले", "नियम और अधिकृत रास्ता ज़रूर जाँचें", (255, 255, 255)),
    ("सीखो फिर फैसला करो", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
]
for i, (h, s, hc) in enumerate(slides, 1):
    im = Image.new("RGBA", (1080, 1920), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    hf = ImageFont.truetype(HEAD, 92, layout_engine=ImageFont.Layout.RAQM)
    sf = ImageFont.truetype(SUB, 48, layout_engine=ImageFont.Layout.RAQM)
    hb = d.textbbox((0, 0), h, font=hf)
    sb = d.textbbox((0, 0), s, font=sf)
    d.text(((1080 - (hb[2] - hb[0])) / 2 - hb[0], 840 - hb[1]), h, font=hf, fill=hc + (255,))
    d.text(((1080 - (sb[2] - sb[0])) / 2 - sb[0], 1000 - sb[1]), s, font=sf, fill=(255, 255, 255, 255))
    im.save(f"/home/hatch/workspace/cryptobeginner/instagram/reels/slide-ed-fema-{i}.png")
    print(f"slide {i} ok")
