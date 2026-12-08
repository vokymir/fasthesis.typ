// Small semantic helpers used by the original class and mirrored here.

#import "defs.typ": colors

// Lets helpers follow choices made in thesis.with(...).
#let mode = state("unofficial-fasthesis-mode", "pdf")
#let set-mode(value) = mode.update(value)
#let mono-font = state("unofficial-fasthesis-mono", "DejaVu Sans Mono")
#let set-mono-font(value) = mono-font.update(value)

// The LaTeX environment is a blank breakable box with coloured side bars.
#let important(body) = context {
  let print = mode.get() == "prn"
  let bar-color = if print { black } else { colors.red }
  let bar-width = if print { 1mm } else { 1.5mm }
  block(
    width: 100%,
    stroke: (left: bar-width + bar-color, right: bar-width + bar-color),
    inset: (x: 4mm, y: 2mm),
    breakable: true,
    above: 0.8em,
    below: 1.2em,
  )[#body]
}

// The class sets terms in bold italic; filenames and commands in monospace.
#let term(body) = strong(emph(body))

#let filename(path) = context text(
  font: mono-font.get(),
  size: 0.92em,
)[#path]

#let command(name) = context text(
  font: mono-font.get(),
  size: 0.92em,
)[#name]
