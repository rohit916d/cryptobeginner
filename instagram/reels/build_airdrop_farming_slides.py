from PIL import Image, ImageDraw, ImageFont
HEAD = "/usr/share/fonts/truetype/noto/NotoSerifDevanagari-CondensedBold.ttf"
SUB = "/usr/share/fonts/truetype/noto/NotoSansDevanagari-SemiBold.ttf"
OUTDIR = "/home/hatch/workspace/cryptobeginner/instagram/reels"
SLUG = "airdrop-farming"
slides = [
    ("एयरड्रॉप फ़ार्मिंग क्या है?", "मुफ़्त टोकन पाने की कोशिश", (200, 241, 105)),
    ("नए प्रोजेक्ट जल्दी इस्तेमाल करो", "टास्क पूरे करो, वॉलेट कनेक्ट करो", (255, 255, 255)),
    ("लेकिन रिस्क भी है", "गैस फ़ीस, समय और स्कैम", (255, 255, 255)),
    ("नकली क्लेम पेज से बचो", "एक क्लिक में वॉलेट खाली", (255, 255, 255)),
    ("सीड फ़्रेज़ कभी मत दो", "वॉलेट की चाबी सिर्फ तुम्हारी है", (255, 255, 255)),
    ("मुफ़्त टोकन पर भी टैक्स", "क्रिप्टोबिगिनर डॉट इन", (255, 255, 255)),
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
