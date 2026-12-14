// The 11 pt KOMA-Script class uses TeX points (72.27 per inch).
#let tex-pt = 1in / 72.27
#let body-size = 10.95 * tex-pt
#let line-height = 13.6 * tex-pt
#let first-baseline = 11 * tex-pt

// Reserve room for inline fractions. gap converts baseline distances
// measured in the ISW report to Typst's edge-to-edge spacing.
#let ascent = 9.5 * tex-pt
#let depth = 4 * tex-pt
#let gap(baselines) = baselines - ascent - depth

// Run-in heading, e.g. #partitle[Outline.][The next section ...]
#let partitle(title, body) = block(above: gap(28.81pt))[
  #strong(title)#h(1em)#body
]

// Extra space above and below horizontal rules in a booktabs-style table.
// The first body row follows the header rule. Other body rows are unruled.
#let booktabs-inset(rows, header-rows: 1) = (x, y) => (
  x: 6 * tex-pt,
  top: if y <= header-rows { 5.34pt } else { 3.27pt },
  bottom: if y == rows - 1 { 4.65pt } else if y < header-rows { 3.8pt } else { 0.46pt },
)

// Document metadata accepts strings even when the visible byline uses markup.
#let plain-text(value) = {
  if type(value) == str { value }
  else if value.has("text") { value.text }
  else if value.has("children") { value.children.map(plain-text).join() }
  else if value.has("body") { plain-text(value.body) }
  else { " " }
}
