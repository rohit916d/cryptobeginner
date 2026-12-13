from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
slides = [
    ("सेफू फंड क्या है?", "बायनांस का इमरजेंसी फंड", (200, 241, 105)),
    ("फीस से बना फंड", "2018 से ट्रेडिंग फीस से जमा", (255, 255, 255)),
    ("2019 में काम आया", "हैक के बाद यूज़र्स को भरपाई मिली", (255, 255, 255)),
    ("पर यह बीमा नहीं है", "कोई कानूनी गारंटी नहीं", (255, 255, 255)),
    ("सिर्फ बायनांस पर", "दूसरे एक्सचेंज पर लागू नहीं", (255, 255, 255)),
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
    im.save(f"/home/hatch/workspace/cryptobeginner/instagram/reels/slide-safu-{i}.png")
    print(f"slide {i} ok")
