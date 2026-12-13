from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
SLUG = "bitcoin-treasury-firms-sell-btc-repay-loans-india-guide"
slides = [
    ("बिटकॉइन गिरा, क़र्ज़ भारी पड़ा", "चार कंपनियों को बेचने पड़े बिटकॉइन", (200, 241, 105)),
    ("स्मार्टर वेब ने बेचे", "आठ सौ पाँच बिटकॉइन", (255, 255, 255)),
    ("लेंडर ने बेच दिए गिरवी बिटकॉइन", "एक सौ चौंसठ, क़र्ज़ घटा", (255, 255, 255)),
    ("मैटाडोर को देने पड़े", "एक सौ उनतालीस बिटकॉइन", (255, 255, 255)),
    ("जबरन बिक्री तभी होती है", "जब क्रिप्टो पर उधार लिया हो", (255, 255, 255)),
    ("पूरी गाइड के लिए", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
