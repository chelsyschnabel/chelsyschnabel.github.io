#!/usr/bin/env bash
# Renders the Learning Product Sample and puts the PDF and page images where
# the portfolio page expects them. GitHub Actions runs this on every push
# (see .github/workflows/deploy.yml). You can also run it yourself from the
# top of the repo:  bash files/learning-product-sample/scripts/build-for-site.sh
# Needs: quarto, pdftoppm (poppler-utils), cwebp (webp).
set -euo pipefail

root="$(cd "$(dirname "$0")/../../.." && pwd)"
src="$root/files/learning-product-sample"
pdf="$root/files/Schnabel_Learning_Product_Sample.pdf"
thumbs="$root/assets/sample"

# 1. Render the PDF from the Quarto source.
(cd "$src" && quarto render product-sample.qmd)
mv "$src/product-sample.pdf" "$pdf"
rm -rf "$src/.quarto"

# 2. Draw one image per page: page-1 is the large cover, the rest are thumbnails.
work="$(mktemp -d)"
pdftoppm -r 110 -png "$pdf" "$work/p"
mkdir -p "$thumbs"
rm -f "$thumbs"/page-*.webp
for png in "$work"/p-*.png; do
  n=$((10#$(basename "$png" .png | sed 's/^p-//')))   # p-01 or p-1 -> 1
  width=480; [ "$n" -eq 1 ] && width=720
  cwebp -quiet -q 82 -resize "$width" 0 "$png" -o "$thumbs/page-$n.webp"
done
rm -rf "$work"

echo "Built $(basename "$pdf") with $(ls "$thumbs" | wc -l) page images."