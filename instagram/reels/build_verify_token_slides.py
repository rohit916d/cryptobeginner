from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
slides = [
    ("नकली टोकन से कैसे बचें?", "नाम और लोगो एक जैसे हो सकते हैं", (200, 241, 105)),
    ("असली पहचान क्या है?", "सिर्फ कॉन्ट्रैक्ट एड्रेस", (255, 255, 255)),
    ("पहला कदम", "ऑफिशियल सोर्स से एड्रेस लें", (255, 255, 255)),
    ("दूसरा कदम", "ब्लॉक एक्सप्लोरर पर अक्षर-अक्षर मिलाएँ", (255, 255, 255)),
    ("रेड फ्लैग", "ओनर कंट्रोल और अनलॉक लिक्विडिटी से सावधान", (255, 255, 255)),
    ("पाँच मिनट की जाँच", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
]
def wrap(draw, text, font, max_w):
    words, lines, cur = text.split(), [], ""
    for w in words:
        trial = (cur + " " + w).strip()
        if draw.textbbox((0, 0), trial, font=font)[2] <= max_w or not cur:
            cur = trial
        else:
            lines.append(cur); cur = w
    if cur: lines.append(cur)
    return lines
for i, (h, s, hc) in enumerate(slides, 1):
    im = Image.new("RGBA", (1080, 1920), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    hf = ImageFont.truetype(HEAD, 92, layout_engine=ImageFont.Layout.RAQM)
    sf = ImageFont.truetype(SUB, 48, layout_engine=ImageFont.Layout.RAQM)
    hl = wrap(d, h, hf, 980); sl = wrap(d, s, sf, 980)
    y = 840
    for line in hl:
        bb = d.textbbox((0, 0), line, font=hf)
        d.text(((1080 - (bb[2] - bb[0])) / 2 - bb[0], y - bb[1]), line, font=hf, fill=hc + (255,))
        y += (bb[3] - bb[1]) + 10
    y += 40
    for line in sl:
        bb = d.textbbox((0, 0), line, font=sf)
        d.text(((1080 - (bb[2] - bb[0])) / 2 - bb[0], y - bb[1]), line, font=sf, fill=(255, 255, 255, 255))
        y += (bb[3] - bb[1]) + 8
    im.save(f"{OUTDIR}/slide-verify-token-{i}.png")
    print(f"slide {i} ok")
