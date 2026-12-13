from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
slides = [
    ("बिटकॉइन का व्हाइट पेपर", "अठारह साल पहले लिखा गया", (200, 241, 105)),
    ("दो हज़ार आठ का आइडिया", "बिना बैंक, सीधा पैसा भेजना", (255, 255, 255)),
    ("नौ पन्नों का पेपर", "एक नई तरह की मुद्रा की शुरुआत", (255, 255, 255)),
    ("आज यह एक एसेट है", "पेमेंट आइडिया से आगे बढ़ गया", (255, 255, 255)),
    ("भारत में टैक्स", "तीस प्रतिशत टैक्स, एक प्रतिशत टीडीएस", (255, 255, 255)),
    ("स्कैम से बचो", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
    im.save(f"/home/hatch/workspace/cryptobeginner/instagram/reels/slide-btc-whitepaper-{i}.png")
    print(f"slide {i} ok")
