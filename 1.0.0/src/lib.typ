#import "helper.typ": *
#import "pages/title.typ": report-title
#import "pages/abstract.typ": report-abstract
#import "references.typ": references

#let report(
  title: [],
  author: [],
  course: [Introduction to Scientific Working],
  year: none,
  supervisor: none,
  institute: [Institute of Information Security],
  university: [Graz University of Technology],
  abstract: none,
  keywords: (),
  body,
) = {
  set document(title: title, author: plain-text(author), keywords: keywords.map(plain-text))
  // KOMA-Script DIV=10 gives a 147 mm text area on A4, 44 lines high.
  set page(
    paper: "a4",
    margin: (
      x: 31.5mm,
      top: 29.7mm + first-baseline - ascent,
      bottom: 267.3mm - first-baseline - 43 * line-height,
    ),
    numbering: "1",
    footer-descent: 47.6 * tex-pt - ascent,
  )
  set text(
    font: "New Computer Modern",
    lang: "en",
    size: body-size,
    top-edge: ascent,
    bottom-edge: -depth,
  )
  set par(
    justify: true,
    justification-limits: (
      spacing: (min: 60%, max: 160%),
      tracking: (min: -0.006em, max: 0.01em),
    ),
    leading: gap(line-height),
    spacing: gap(line-height),
    first-line-indent: 1em,
  )
  show raw: set text(font: "DejaVu Sans Mono", size: 0.87 * body-size)
  show math.equation: set text(font: "New Computer Modern Math", weight: 400)
  show math.equation.where(block: true): set block(above: 7pt, below: 7pt, inset: (bottom: 5pt))

  set heading(numbering: "1.1", supplement: [Section])
  // Tighten the larger sizes to match Computer Modern's 12 pt optical cut.
  show heading: set text(weight: "bold", size: body-size)
  show heading: set block(above: gap(29.215pt), below: gap(20.595pt))
  show heading.where(level: 1): set text(size: 14.4 * tex-pt, tracking: -0.012em)
  show heading.where(level: 1): set block(above: gap(34.37pt), below: gap(24.355pt))
  show heading.where(level: 2): set text(size: 12 * tex-pt, tracking: -0.012em)
  show heading: it => block(sticky: true, breakable: false, {
    set par(
      justify: false,
      first-line-indent: 0pt,
      leading: if it.level == 1 { gap(18 * tex-pt) } else { gap(14 * tex-pt) },
    )
    if it.numbering == none {
      it.body
    } else {
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.55em,
        counter(heading).display(it.numbering),
        it.body,
      )
    }
  })

  let list-gap = gap(22.515pt)
  let bullet = box(width: 0.5em, baseline: -0.08em, inset: (left: 0.08em),
                   circle(radius: 0.17em, fill: black))
  set list(
    marker: bullet,
    indent: 1.5em,
    body-indent: 0.5em,
    spacing: list-gap,
  )
  show list: set block(spacing: list-gap)
  set enum(indent: 1em, body-indent: 0.5em, spacing: list-gap)
  show enum: set block(spacing: list-gap)

  set figure(gap: 10 * tex-pt)
  show figure.caption: set text(overhang: false)
  show figure.where(placement: none): set block(above: 12.55 * tex-pt - depth, below: 0pt)
  show figure.where(placement: none): it => {
    it
    v(13.2pt)
  }
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set figure(gap: 1.5 * tex-pt)
  show table: set text(top-edge: 0.7em, bottom-edge: -0.2em)
  set table(stroke: none, inset: (x: 6 * tex-pt, top: 0.3em, bottom: 1.4 * tex-pt))

  show: references
  report-title(title, author, course, year, supervisor, institute, university)
  report-abstract(abstract, keywords)
  pagebreak(weak: true)
  body
}
