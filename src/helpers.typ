// Small semantic helpers used by the original class and mirrored here.

#import "defs.typ": colors

// Lets helpers follow choices made in thesis.with(...).
#let mode = state("unofficial-fasthesis-mode", "pdf")
#let set-mode(value) = mode.update(value)
#let mono-font = state("unofficial-fasthesis-mono", "DejaVu Sans Mono")
#let set-mono-font(value) = mono-font.update(value)

// The LaTeX environment is a blank breakable box with coloured side bars.
#let important(body) = context {
  let bar-color = if mode.get() == "prn" { black } else { colors.red }
  block(
    width: 100%,
    stroke: (left: 1.5mm + bar-color, right: 1.5mm + bar-color),
    inset: (x: 4mm, y: 2mm),
    breakable: true,
    above: 0.8em,
    below: 1.2em,
  )[#body]
}

#let term(body) = strong(body)

#let filename(path) = context text(
  font: mono-font.get(),
  size: 0.92em,
)[#path]

#let command(name) = context text(
  font: mono-font.get(),
  size: 0.92em,
)[#name]
