// Chapter-like contents lists: table of contents, figures, tables, listings.

#import "labels.typ"

// Lets the public functions use the language chosen in thesis.with(...).
#let language = state("unofficial-fasthesis-language", "cs")
#let set-language(lang) = language.update(lang)
#let get-language() = language.get()

// A chapter-style heading without a number for the generated lists.
#let _list-heading(title, outlined: true) = heading(level: 1, numbering: none, outlined: outlined)[#title]

// Resolve `auto` list titles to the selected language, or keep a custom title.
#let _label(key, title) = {
  if title == auto {
    context labels.get(language.get()).at(key)
  } else {
    title
  }
}

// Table of contents. It is not itself listed in the contents.
#let contents(depth: 3, title: auto) = {
  _list-heading(_label("toc", title), outlined: false)
  outline(title: none, depth: depth)
}

// List of figures.
#let figures(title: auto) = {
  _list-heading(_label("list-of-figures", title))
  outline(title: none, target: figure.where(kind: image))
}

// List of tables.
#let tables(title: auto) = {
  _list-heading(_label("list-of-tables", title))
  outline(title: none, target: figure.where(kind: table))
}

// List of source-code listings.
#let listings(title: auto) = {
  _list-heading(_label("list-of-listings", title))
  outline(title: none, target: figure.where(kind: "listing"))
}
