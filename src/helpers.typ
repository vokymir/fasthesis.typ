// Small semantic helpers used by the original class and mirrored here.

#import "defs.typ": colors
#import "lists.typ": language

#let important(title: auto, body) = {
  let label = if title == auto {
    context {
      if language.get() == "cs" { "Důležité" } else { "Important" }
    }
  } else {
    title
  }
  block(
    width: 100%,
    fill: colors.fas.lighten(93%),
    stroke: 0.6pt + colors.fas,
    inset: 10pt,
    radius: 2pt,
    breakable: true,
    above: 1em,
    below: 1em,
  )[
    #set text(size: 11pt)
    *#label:* #body
  ]
}

#let term(body) = strong(body)

#let filename(path) = text(
  font: ("GT America Mono", "DejaVu Sans Mono", "Libertinus Mono"),
  size: 0.92em,
)[#path]

#let command(name) = text(
  font: ("GT America Mono", "DejaVu Sans Mono", "Libertinus Mono"),
  size: 0.92em,
)[#name]
