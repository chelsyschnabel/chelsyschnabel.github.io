# Learning Product Sample

A 7-page landscape PDF that presents two learning products I managed from the curriculum side:

- **AI Literacy: Learning With AI, Not From It** (2026), a self-paced Canvas course: product brief, roadmap, decision log, and measurement plan.
- **Developmental Math Redesign, Indiana State University** (2018 to 2023): needs analysis, course and materials iterations, a vendor partnership, and results.

The design matches my portfolio site, [chelsyschnabel.github.io](https://chelsyschnabel.github.io): Catppuccin Latte colors, Architects Daughter headings, Atkinson Hyperlegible Next body text, pastel folder tabs, dot-grid paper, and sticky notes.

## Accessibility

The PDF is a tagged PDF/UA-1 document. Every screenshot has alt text, headings and tables are tagged, the document language and title are set, and every text color meets WCAG AA contrast. The build stops if an image is missing alt text.

## Build it yourself

1. Install [Quarto](https://quarto.org) 1.10 or newer. It bundles Typst 0.14, which writes tagged PDFs.
2. From this folder, run:

   ```
   quarto render product-sample.qmd
   ```

3. The output is `product-sample.pdf`.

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

## Tailoring for a specific application

Copy this folder, then edit the first raw Typst block in `product-sample.qmd`:

- the folder tab text (`#eyebrow[Learning product sample]`), for example to add "for [organization]"
- the "Where to look" table, to use the posting's own responsibilities

Page 6 ("What I took from it") and page 7 ("What I bring") are the two other sections worth retitling for a specific role.

## License

Text © Chelsy Schnabel. The AI Literacy course shown in the screenshots is licensed CC BY 4.0, and the Canvas interface belongs to Instructure. Fonts are under the SIL Open Font License 1.1.
