#import "../helper.typ": tex-pt, body-size

#let report-abstract(abstract, keywords) = {
  let has-abstract = abstract not in (none, [], "")
  if not has-abstract and keywords.len() == 0 { return }

  let ascent = 8.55 * tex-pt
  set text(size: 10 * tex-pt, top-edge: ascent, bottom-edge: ascent - 12 * tex-pt)
  set par(
    leading: 0pt,
    spacing: 0pt,
    first-line-indent: 9.6pt,
    justification-limits: (
      spacing: (min: 60%, max: 150%),
      tracking: (min: -0.008em, max: 0.008em),
    ),
  )
  block(width: 100%, inset: (x: 2.5 * body-size), spacing: 0pt, {
    v(45.73pt - ascent)
    if has-abstract {
      align(center, block(spacing: 0pt)[*Abstract*])
      v(18.14pt - 12 * tex-pt)
      abstract
    }
    if keywords.len() > 0 {
      block(above: 14 * tex-pt)[
        #text(size: body-size, weight: "bold")[Keywords:]#h(1em)#keywords.join([ $dot.c$ ])
      ]
    }
  })
}
