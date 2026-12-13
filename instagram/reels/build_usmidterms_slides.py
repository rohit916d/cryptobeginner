from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
slides = [
    ("तीन नवंबर: अमेरिका में मिडटर्म चुनाव", "क्रिप्टो नियम भी दांव पर हैं", (200, 241, 105)),
    ("क्या तय होगा?", "हाउस की सभी सीटें, सीनेट की पैंतीस सीटें", (255, 255, 255)),
    ("क्लैरिटी एक्ट क्यों अटका है?", "सिक्योरिटी या कमोडिटी — यही सवाल है", (255, 255, 255)),
    ("भारत पर क्या असर?", "तीस प्रतिशत टैक्स, एफ़आईयू नियम वैसे ही रहेंगे", (255, 255, 255)),
    ("चुनाव हफ़्ते में सावधान रहो", "फ़र्ज़ी खबरों और स्कैम से बचो", (255, 255, 255)),
    ("पहले सीखो, फिर फैसला करो", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
    im.save(f"{OUTDIR}/slide-usmidterms-{i}.png")
    print(f"slide {i} ok: {hl} / {sl}")
