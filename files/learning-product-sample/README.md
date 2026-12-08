# Learning Product Sample

A 7-page landscape PDF that presents two learning products I managed from the curriculum side:

- **AI Literacy: Learning With AI, Not From It** (2026), a self-paced Canvas course: product brief, roadmap, decision log, and measurement plan.
- **Developmental Math Redesign, Indiana State University** (2018 to 2023): needs analysis, course and materials iterations, a vendor partnership, and results.

The design matches my portfolio site, [chelsyschnabel.github.io](https://chelsyschnabel.github.io): Catppuccin Latte colors, Architects Daughter headings, Atkinson Hyperlegible Next body text, pastel folder tabs, dot-grid paper, and sticky notes.

## Accessibility

The PDF is a tagged PDF/UA-1 document. Every screenshot has alt text, headings and tables are tagged, the document language and title are set, and every text color meets WCAG AA contrast. The build stops if an image is missing alt text.

## How it gets built

You don't need to build it. On every push to `main`, the site's GitHub Actions workflow runs `scripts/build-for-site.sh`, which renders this folder's Quarto source to `files/Schnabel_Learning_Product_Sample.pdf` and draws the page images in `assets/sample/`. The portfolio's download link always serves that build.

To check a change before pushing, from the top of the repo run:

```
bash files/learning-product-sample/scripts/build-for-site.sh
```

It needs [Quarto](https://quarto.org) 1.10 or newer (it bundles Typst 0.14, which writes tagged PDFs), `pdftoppm` from poppler-utils, and `cwebp` from webp. To render only the PDF, run `quarto render product-sample.qmd` in this folder; the output is `product-sample.pdf`.

The portfolio card shows one image per page for 7 pages. If the PDF gains or loses a page, update the "Page by page" list in `index.html` to match.

## What's where

| Path | Purpose |
| --- | --- |
| `product-sample.qmd` | All page text. Each `##` heading starts a page. |
| `template/typst-template.typ` | Colors, fonts, folder tabs, sticky notes, cards, and callout badges |
| `template/typst-show.typ` | Passes the title, author, and footer into the template |
| `images/` | Original screenshots from the Canvas course |
| `images/annotated/` | Screenshots with numbered callout circles, used in the PDF |
| `scripts/annotate.py` | Redraws the callout circles. Edit the coordinates, then run `python3 scripts/annotate.py` (needs Pillow). |
| `scripts/stitch.py` | Joins two scrolled screenshots into one tall image |
| `fonts/` | Architects Daughter, Atkinson Hyperlegible Next, and Atkinson Hyperlegible Mono, all under the SIL Open Font License (see `fonts/licenses/`) |
| `scripts/build-for-site.sh` | Renders the PDF and page images for the portfolio site (run by GitHub Actions) |

## Tailoring for a specific application

Copy this folder, then edit the first raw Typst block in `product-sample.qmd`:

- the folder tab text (`#eyebrow[Learning product sample]`), for example to add "for [organization]"
- the "Where to look" table, to use the posting's own responsibilities

Page 6 ("What I took from it") and page 7 ("What I bring") are the two other sections worth retitling for a specific role.

## License

Text © Chelsy Schnabel. The AI Literacy course shown in the screenshots is licensed CC BY 4.0, and the Canvas interface belongs to Instructure. Fonts are under the SIL Open Font License 1.1.
