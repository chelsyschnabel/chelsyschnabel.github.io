// Learning product sample template.
// Matches the design of chelsyschnabel.github.io: Catppuccin Latte colors,
// Architects Daughter only for the name, page titles, and sticky-note numbers,
// Atkinson Hyperlegible Next for everything else,
// pastel folder tabs, dot-grid paper, sticky notes, and striped cards.
// Every text color below meets WCAG AA (4.5:1) on the page background.

// ---------- Colors (from the site's style.css) ----------
#let paper = rgb("#faf5fa")     // page background
#let card = rgb("#fffbfe")      // panels and cards
#let ink = rgb("#4a3d5c")       // body text, 9.2:1
#let plum = rgb("#4a4178")      // header color from the AI Literacy Canvas course, 8.4:1
#let muted = rgb("#6a5b7b")     // captions and labels, 5.8:1
#let accent = rgb("#8a3fd1")    // links and callout badges, 5.3:1
#let amber = accent             // older name kept so existing source still compiles
#let rule-color = rgb("#e3d3e6")
#let dot = rgb(138, 63, 209, 26)
#let on-pastel = rgb("#1e1e2e")
#let pastels = (
  rgb("#f5c2e7"), // pink
  rgb("#cba6f7"), // mauve
  rgb("#89b4fa"), // blue
  rgb("#a6e3a1"), // green
  rgb("#fab387"), // peach
)
#let lavender = rgb("#b4befe")

// ---------- Fonts ----------
#let heading-font = ("Architects Daughter",)
#let body-font = ("Atkinson Hyperlegible Next",)

// The current page's tab color, so the title rule can match its tab.
#let tab-index = counter("tab-index")

// Numbered badge that matches the circles drawn on the screenshots.
#let badge(n) = box(
  baseline: 22%,
  circle(radius: 0.62em, fill: accent, stroke: none,
    align(center + horizon, text(fill: white, weight: "bold", size: 0.82em)[#n]))
)

// Folder tab above each page title, naming the project. Colors cycle like the site's tabs.
#let eyebrow(body) = {
  tab-index.step()
  context {
    let c = pastels.at(calc.rem(tab-index.get().first() - 1, pastels.len()))
    block(below: 0pt,
      box(fill: c, inset: (x: 10pt, top: 5pt, bottom: 4pt), radius: (top-left: 8pt, top-right: 8pt),
        text(size: 8.5pt, weight: "bold", tracking: 0.08em, fill: on-pastel, upper(body))))
  }
}

// Card with a pastel stripe on the left, like the Experience entries.
#let factbox(body) = block(fill: card, inset: (left: 14pt, rest: 12pt), radius: 10pt, width: 100%,
  stroke: (left: 6pt + pastels.at(2), rest: 0.75pt + rule-color), body)

// Work-sample card with a pastel stripe on top, used on the cover.
#let card-count = counter("card-count")
#let project-card(name, url, label, summary, tags) = {
  card-count.step()
  context {
    let c = pastels.at(calc.rem(card-count.get().first() + 1, pastels.len()))
    block(fill: card, inset: (x: 14pt, top: 12pt, bottom: 13pt), radius: 12pt, width: 100%,
      stroke: (top: 6pt + c, rest: 0.75pt + rule-color),
      {
        text(weight: "bold", size: 12.5pt, fill: ink, name)
        linebreak()
        text(size: 9.5pt, if url == none { text(fill: muted, label) } else { link(url, label) })
        v(0.35em)
        summary
        v(0.3em)
        text(size: 9pt, fill: muted, tags)
      })
  }
}

// Sticky note for a headline number. Colors and tilt alternate.
#let note-count = counter("note-count")
#let stat(num, label) = {
  note-count.step()
  context {
    let i = note-count.get().first()
    let c = (pastels.at(1), pastels.at(3), lavender, pastels.at(0)).at(calc.rem(i, 4))
    let tilt = (-1.2deg, 0.8deg, -0.5deg, 1deg).at(calc.rem(i, 4))
    rotate(tilt, reflow: false,
      block(fill: c, inset: 11pt, radius: (top-left: 5pt, top-right: 5pt, bottom-left: 5pt, bottom-right: 12pt),
        width: 100%, height: 100%, {
          // bottom-edge: "descender" keeps letters like the p in "up" clear of the label.
          block(below: 0.5em, text(font: heading-font, size: 23pt, fill: on-pastel, bottom-edge: "descender", num))
          text(size: 9.5pt, fill: on-pastel, label)
        }))
  }
}

// Left-to-right sequence of steps joined by arrows. `steps` is an array of (title, detail).
#let flow(steps, height: 0.95in) = {
  let cells = ()
  for (i, s) in steps.enumerate() {
    if i > 0 { cells.push(align(center + horizon, text(size: 15pt, fill: plum)[→])) }
    cells.push(block(fill: card, inset: 8pt, radius: 8pt, width: 100%, height: height,
      stroke: (top: 4pt + pastels.at(calc.rem(i, pastels.len())), rest: 0.75pt + rule-color),
      [#text(weight: "bold", fill: ink, s.at(0)) \ #text(size: 9pt, s.at(1))]))
  }
  let cols = ()
  for i in range(steps.len()) {
    if i > 0 { cols.push(auto) }
    cols.push(1fr)
  }
  grid(columns: cols, column-gutter: 5pt, align: horizon, ..cells)
}

#let article(
  title: none,
  authors: none,
  lang: "en",
  region: "US",
  footer-text: none,
  doc,
) = {
  set document(title: title)
  set document(
    author: authors.map(a => content-to-string(a.name)).join(", "),
  ) if authors != none and authors != ()

  set page(
    paper: "us-letter",
    flipped: true,
    margin: (x: 0.6in, top: 0.55in, bottom: 0.7in),
    fill: paper,
    // Bullet-journal dot grid, as on the site. Decoration only.
    background: rect(width: 100%, height: 100%, stroke: none,
      fill: tiling(size: (18pt, 18pt), place(dx: 9pt, dy: 9pt, circle(radius: 0.8pt, fill: dot)))),
    footer: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.5pt, fill: muted)
        line(length: 100%, stroke: 0.75pt + rule-color)
        v(-0.35em)
        grid(columns: (1fr, auto),
          footer-text,
          [Page #counter(page).display() of #counter(page).final().first()])
      }
    },
  )

  set text(lang: lang, region: region, font: body-font, size: 10.5pt, fill: ink)
  set par(justify: false, leading: 0.62em, spacing: 0.95em)

  show link: it => text(fill: accent, underline(offset: 2pt, stroke: 0.6pt + accent, it))

  // Quarto shifts "##" page titles to level 1 and "###" subheads to level 2.
  show heading.where(level: 1): it => context {
    let c = pastels.at(calc.rem(tab-index.get().first() - 1, pastels.len()))
    block(above: 0pt, below: 0.8em, width: 100%, inset: (top: 6pt, bottom: 8pt),
      stroke: (top: 2.5pt + c),
      text(font: heading-font, size: 25pt, fill: plum, it.body))
  }
  // Subheads use the body font in bold, like the card titles on the site.
  show heading.where(level: 2): it => block(above: 1.1em, below: 0.45em,
    text(size: 12.5pt, weight: "bold", fill: plum, it.body))

  // Numbered lists become callout keys that match the screenshot badges.
  set enum(numbering: n => badge(n), body-indent: 0.6em, spacing: 0.75em)
  set list(marker: text(fill: accent)[•], body-indent: 0.5em)

  // Thin frame around every screenshot so it reads as a screenshot.
  show image: it => box(stroke: 0.75pt + rule-color, radius: 4pt, clip: true, it)

  show raw: set text(font: ("Atkinson Hyperlegible Mono",), size: 8.5pt)
  show raw.where(block: true): it => block(fill: card, inset: 10pt, radius: 8pt, width: 100%,
    stroke: 0.75pt + rule-color, it)

  set table(stroke: (x, y) => (bottom: 0.75pt + rule-color), inset: (x: 6pt, y: 5pt))
  show table.cell.where(y: 0): set text(weight: "bold", fill: plum)

  doc
}
