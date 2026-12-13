from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
slides = [
    ("रिड्यूस-ओनली मोड क्या है?", "नई पोज़िशन नहीं, पुरानी बंद कर सकते हो", (200, 241, 105)),
    ("क्यों लगा यह मोड?", "बायनांस घटना से लिक्विडिटी रुकी", (255, 255, 255)),
    ("दोपहर तक बहाली", "ज़्यादातर ट्रेडिंग फिर शुरू हुई", (255, 255, 255)),
    ("चार कॉन्ट्रैक्ट अब भी सीमित", "एक्सचेंज का स्टेटस पहले देखें", (255, 255, 255)),
    ("ट्रेडर क्या देखें?", "मार्जिन और लिक्विडेशन प्राइस चेक करें", (255, 255, 255)),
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
    im.save(f"/home/hatch/workspace/cryptobeginner/instagram/reels/slide-reduce-only-{i}.png")
    print(f"slide {i} ok")
