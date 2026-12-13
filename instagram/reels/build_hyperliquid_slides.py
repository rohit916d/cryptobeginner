from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
SLUG = "hyperliquid-cftc-us-route-hong-kong-flag-india-guide"
slides = [
    ("हाइपरलिक्विड पर दोहरा दबाव", "हॉन्ग कॉन्ग और अमेरिका — एक ही हफ़्ते", (200, 241, 105)),
    ("हॉन्ग कॉन्ग ने सूची में डाला", "बिना लाइसेंस वाला संदिग्ध प्लेटफ़ॉर्म", (255, 255, 255)),
    ("अमेरिका में सीएफ़टीसी की शर्त", "रजिस्टर करो या पार्टनर के साथ आओ", (255, 255, 255)),
    ("कोई फ्रॉड का आरोप नहीं", "प्लेटफ़ॉर्म बंद भी नहीं हुआ", (255, 255, 255)),
    ("भारतीय यूज़र्स के लिए", "फेमा और तीस प्रतिशत टैक्स मायने रखते हैं", (255, 255, 255)),
    ("पूरी कहानी के लिए", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
