#import "../helper.typ": tex-pt, first-baseline, ascent

// Keep the title in flow so additional lines move the byline and abstract down.
#let report-title(title, author, course, year, supervisor, institute, university) = {
  set align(center)
  set text(bottom-edge: "baseline")
  set par(justify: false, first-line-indent: 0pt)
  let line(body, size, baseline, skip, bold: false) = {
    set text(
      size: size * tex-pt,
      top-edge: size * tex-pt,
      weight: if bold { "bold" } else { "regular" },
      tracking: if size >= 12 { -0.012em } else { 0em },
    )
    set par(leading: (baseline - size) * tex-pt)
    v(skip - size * tex-pt)
    block(spacing: 0pt, body)
  }

  line(title, 20.74, 25, 57.68pt - first-baseline + ascent, bold: true)
  line(author, 14.4, 18, 34.30pt)
  line([#course#if year != none [ #year]], 14.4, 18, 28.84pt)
  if supervisor != none {
    line([Supervisor:#h(4em / 9)#supervisor#h(1em / 3)], 10.95, 13.6, 37.46pt)
  }
  line(institute, 10.95, 13.6, 19.53pt)
  line(university, 10.95, 13.6, 13.55pt)
}
