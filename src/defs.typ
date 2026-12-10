// Shared values and small defensive helpers for the FASThesis template.

#import "labels.typ"

#let colors = (
  fas: cmyk(6%, 27%, 100%, 12%),
  fas-dark: cmyk(5%, 28%, 100%, 24%),
  gray: cmyk(7%, 4%, 6%, 19%),
  blue: cmyk(96%, 69%, 0%, 0%),
  red: cmyk(0%, 100%, 100%, 0%),
)

#let backgrounds = (
  kfy: "background-kfy.png",
  kgm: "background-kgm.jpg",
  kiv: "background-kiv.svg",
  kky: "background-kky.jpg",
  kma: "background-kma.png",
  kme: "background-kme.jpg",
)

#let departments = ("kfy", "kgm", "kiv", "kky", "kma", "kme")

// Canonical work types, in the order used by the help page and README.
#let work-type-list = ("sem", "ba", "bpr", "ma", "rig", "phd", "hab", "oth")

// LaTeX aliases are kept so existing FASThesis option values keep working.
#let work-types = (
  sem: "sem",
  bc: "ba",
  ba: "ba",
  bpr: "bpr",
  mgr: "ma",
  ing: "ma",
  ma: "ma",
  rig: "rig",
  ddt: "rig",
  phd: "phd",
  hab: "hab",
  oth: "oth",
)

// `mode` keeps the LaTeX option names. `pdf` means full colour with page
// backgrounds, `prn` means print-only black and white, and `nobggfx` means
// full colour without the decorative page backgrounds.
#let modes = (pdf: "pdf", prn: "prn", nobggfx: "nobggfx")
#let sexes = (he: "he", she: "she", male: "he", female: "she")

// Typst bundles ISO 690 author-date and numeric CSL styles, but no
// alphanumeric one. The two alphabetical LaTeX options use author-date.
#let bibliography-styles = (
  iso690alph: "iso-690-author-date",
  iso690auyr: "iso-690-author-date",
  iso690numb: "iso-690-numeric",
  ftalph: "iso-690-author-date",
)

// `free` uses only fonts shipped with Typst, so a fresh install compiles
// without font warnings. `fas`/`zcu` restores the commercial FAS typefaces
// for users who have a licence and installed them (GT America is proprietary).
// Users can also pass a custom font name/array/dict via `font:`.
#let font-presets = (
  free: (
    body: ("Libertinus Serif", "New Computer Modern"),
    heading: ("New Computer Modern", "Libertinus Serif"),
    mono: ("DejaVu Sans Mono",),
  ),
  fas: (
    body: ("Cochineal", "New Computer Modern", "Libertinus Serif"),
    heading: ("GTAmerica", "Inter", "Arial", "New Computer Modern"),
    mono: ("GT America Mono", "DejaVu Sans Mono"),
  ),
  zcu: (
    body: ("Cochineal", "New Computer Modern", "Libertinus Serif"),
    heading: ("GTAmerica", "Inter", "Arial", "New Computer Modern"),
    mono: ("GT America Mono", "DejaVu Sans Mono"),
  ),
)

#let default-fonts = font-presets.free

// Normalise the `font` argument to a `(body, heading, mono)` dictionary.
#let font-list(fonts) = {
  if fonts == none {
    default-fonts
  } else if type(fonts) == str and fonts in font-presets {
    font-presets.at(fonts)
  } else if type(fonts) == str or type(fonts) == array {
    (body: fonts, heading: fonts, mono: fonts)
  } else if type(fonts) == dictionary {
    let merged = (:)
    for (key, value) in default-fonts.pairs() {
      merged.insert(key, fonts.at(key, default: value))
    }
    merged
  } else {
    default-fonts
  }
}

// Split an author name into the fields printed on the title pages.
#let author-parts(author, lang) = {
  let t = labels.get(lang)
  let fallback = (t.author-fallback-first, t.author-fallback-last)
  if author == none {
    (first: fallback.at(0), last: fallback.at(1), front-degrees: "", behind-degrees: "")
  } else if type(author) == str {
    let words = author.trim().split(regex("\\s+"))
    let (first, last) = if words.len() > 1 {
      (words.slice(0, -1).join(" "), words.last())
    } else {
      (words.at(0), fallback.at(1))
    }
    (first: first, last: last, front-degrees: "", behind-degrees: "")
  } else {
    (
      first: str(author.at("first", default: fallback.at(0))),
      last: str(author.at("last", default: fallback.at(1))),
      front-degrees: str(author.at("front-degrees", default: "")),
      behind-degrees: str(author.at("behind-degrees", default: "")),
    )
  }
}

// Format a date with the month names of the selected language.
#let date-parts(date, lang) = {
  let months = labels.get(lang).months
  let source = if type(date) == datetime { date } else { datetime.today() }
  let month = calc.clamp(source.month() - 1, 0, 11)
  (
    year: source.year(),
    day: source.day(),
    month: months.at(month),
  )
}

// Accent colour for headings and rules (black in print-only mode).
#let accent-color(data) = if data.output-mode == "prn" { black } else { colors.fas-dark }

// Colour of the full-width title band (black in print-only mode).
#let band-color(data) = if data.output-mode == "prn" { black } else { colors.fas }

// A compact, visible warning box rendered at the top of the document.
#let warning-box(messages, lang) = {
  if messages.len() == 0 {
    none
  } else {
    block(
      width: 100%,
      fill: colors.gray.lighten(94%),
      inset: 8pt,
      stroke: 0.5pt + colors.gray,
      above: 0pt,
      below: 1em,
    )[
      #set text(size: 9pt, fill: rgb("#664d03"))
      #strong(labels.get(lang).template-warnings) \
      #for message in messages [
        • #message \
      ]
    ]
  }
}
