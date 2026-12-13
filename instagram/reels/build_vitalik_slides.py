from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
SLUG = "vitalik-buterin"
slides = [
    ("विटालिक ब्यूटेरिन की चेतावनी", "ईथेरियम के को-फ़ाउंडर, देवकॉन मुंबई से", (200, 241, 105)),
    ("तीस प्रतिशत टैक्स, एक प्रतिशत टीडीएस", "छोटे डेवलपर्स पर सबसे ज़्यादा बोझ", (255, 255, 255)),
    ("इनोवेशन रुक सकता है", "ब्लॉकचेन बनाने वाले परेशान", (255, 255, 255)),
    ("छोटे लेन-देन पर छूट का सुझाव", "छोटे ट्रांज़ैक्शन टैक्स-फ़्री हों", (255, 255, 255)),
    ("लेकिन क़ानून अभी भी वही है", "कुछ बदला नहीं है", (255, 255, 255)),
    ("टैक्स से डरो नहीं, समझो", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
    im.save(f"{OUTDIR}/slide-{SLUG}-{i}.png")
    print(f"slide {i} ok")
