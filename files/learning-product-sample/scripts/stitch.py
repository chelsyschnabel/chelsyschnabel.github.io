import sys
from PIL import Image
# usage: stitch.py out.png offset crop_bottom img1 img2  (img2 starts `offset` px below img1 top)
out, off, bottom, a, b = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], sys.argv[5]
A, B = Image.open(a).convert("RGB"), Image.open(b).convert("RGB")
h = off + bottom
C = Image.new("RGB", (A.width, h), "white")
C.paste(A, (0, 0))
C.paste(B.crop((0, A.height - off, B.width, bottom)), (0, A.height))
C.save(out)
print(C.size)
