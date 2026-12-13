from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
slides = [
    ("चोरी हुआ क्रिप्टो कहाँ छिपता है?", "ब्लॉकचेन पर सब कुछ दिखता है", (200, 241, 105)),
    ("हर ट्रांज़ैक्शन पब्लिक है", "जाँचकर्ता रास्ता फॉलो करते हैं", (255, 255, 255)),
    ("स्टेबलकॉइन फ्रीज़ हो सकते हैं", "इसलिए चोर ईथर में बदलते हैं", (255, 255, 255)),
    ("ऑटोमेटेड लॉन्ड्रिंग", "एक ट्रॉन की क्लू ने पैटर्न खोला", (255, 255, 255)),
    ("अनजान पेमेंट मत लो", "सीड फ्रेज़ किसी को मत दो", (255, 255, 255)),
    ("अपना रिकॉर्ड संभालकर रखो", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
    im.save(f"/home/hatch/workspace/cryptobeginner/instagram/reels/slide-stolen-{i}.png")
    print(f"slide {i} ok")
