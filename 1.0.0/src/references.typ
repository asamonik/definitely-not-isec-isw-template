#import "helper.typ": gap

// The CSL style provides surnames delimited by |. BibLaTeX alphabetic
// uses up to four initials, then the first three followed by a raised +.
#let author-label(it) = {
  let names = it.text.trim("ISW‹", at: start).trim("›", at: end).split("|")
  if names.len() == 1 {
    let letters = names.first().clusters()
    letters.slice(0, calc.min(3, letters.len())).join()
  } else if names.len() <= 4 {
    names.map(n => n.first()).join()
  } else {
    names.slice(0, 3).map(n => n.first()).join()
    super[+]
  }
}

#let references(body) = {
  set bibliography(style: read("assets/isw.csl", encoding: none), title: [References])
  show regex("ISW‹[^›]+›"): author-label
  show cite.where(form: "author"): set cite(style: "chicago-author-date")
  show cite.where(form: "prose"): it => {
    [#cite(it.key, form: "author")~#cite(it.key, supplement: it.supplement)]
  }
  show bibliography: set par(
    spacing: gap(18.03pt),
    justification-limits: (
      spacing: (min: 60%, max: 150%),
      tracking: (min: -0.008em, max: 0.008em),
    ),
  )
  show bibliography: it => {
    show link: set text(font: "DejaVu Sans Mono", size: 0.87em)
    show link: it => {
      // Allow long URLs and DOIs to wrap without changing the link target.
      show "://": ":\u{200b}//"
      show "-": "-\u{200b}"
      it
    }
    it
  }
  body
}
