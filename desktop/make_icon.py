"""Génère l'icône 256x256 de la fenêtre RUSH 32 (fond nuit, anneau néon, « 32 »)."""
import sys
from PIL import Image, ImageDraw, ImageFont

out = sys.argv[1] if len(sys.argv) > 1 else 'icon.png'
S = 256
img = Image.new('RGBA', (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(img)
d.rounded_rectangle([8, 8, S - 8, S - 8], radius=48, fill=(14, 8, 34, 255))
for w, col in ((14, (255, 43, 214, 255)), (6, (25, 240, 255, 255))):
    d.ellipse([40, 40, S - 40, S - 40], outline=col, width=w)
try:
    font = ImageFont.truetype('DejaVuSans-Bold.ttf', 92)
except OSError:
    font = ImageFont.load_default()
d.text((S / 2 + 4, S / 2 + 6), '32', font=font, fill=(255, 43, 214, 255), anchor='mm')
d.text((S / 2, S / 2), '32', font=font, fill=(255, 226, 58, 255), anchor='mm')
img.save(out)
print('icône :', out)
