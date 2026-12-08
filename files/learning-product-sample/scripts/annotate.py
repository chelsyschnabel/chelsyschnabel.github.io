from PIL import Image, ImageDraw, ImageFont
import json, sys
import os
I=os.path.join(os.path.dirname(__file__), "..", "images") + "/"
F=os.path.join(os.path.dirname(__file__), "..", "fonts", "AtkinsonHyperlegibleNext_700Bold.ttf")
ACCENT=(138,63,209)  # mauve #8a3fd1 from the portfolio site; white text 5.7:1
marks = {
 "course-pacing.png": [(625,205),(585,556),(905,205)],
}
start = {}
font=ImageFont.truetype(F,26)
for name, pts in marks.items():
    im=Image.open(I+name).convert("RGB")
    # light border so screenshots read as screenshots on the page
    d=ImageDraw.Draw(im)
    n0 = start.get(name,1)
    for i,(x,y) in enumerate(pts):
        if n0 is None: continue
        n=n0+i; r=20
        d.ellipse((x-r-3,y-r-3,x+r+3,y+r+3), fill="white")
        d.ellipse((x-r,y-r,x+r,y+r), fill=ACCENT)
        d.text((x,y+1), str(n), font=font, fill="white", anchor="mm")
    im.save(I+"annotated/"+name)
print("ok")
