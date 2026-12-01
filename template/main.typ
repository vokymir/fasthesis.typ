#import "@preview/unofficial-fasthesis:0.1.0": thesis

#show: thesis.with(
  title: "Example thesis title: a study of nothing in particular",
  author: (
    first: "Jan",
    last: "Novák",
    front-degrees: "Bc.",
    behind-degrees: "",
  ),
  department: "kiv",
  work-type: "bc",
  language: "cs",
  sex: "he",
  mode: "pdf",
  supervisor: "doc. Ing. Karel Jestřáb, Ph.D.",
  date: datetime(day: 31, month: 12, year: 2026),
  abstract: [
    Tato práce se zabývá vývojem šablon pro sazbu kvalifikačních prací
    v systému Typst. Cílem je přenést funkčnost původní třídy FASThesis
    do moderního typografického systému.
  ],
  abstract-secondary: [
    This thesis explores the development of thesis templates in Typst.
    The goal is to port the functionality of the original FASThesis class
    to a modern typesetting system.
  ],
  keywords: ("Typst", "šablona", "FAS", "kvalifikační práce"),
  acknowledgement: [
    Děkuji vedoucímu práce za cenné připomínky a podněty.
  ],
)

= Úvod

Toto je ukázková práce vytvořená pomocí šablony #emph[unofficial-fasthesis].
Šablona se přizpůsobuje běžné syntaxi Typstu, takže můžete psát normálně
pomocí nadpisů, odstavců, seznamů, tabulek a rovnic.

== Cíle práce

- Seznamte se s typografickými pravidly Fakulty aplikovaných věd.
- Naučte se používat šablonu v systému Typst.
- Ověřte, že výsledek odpovídá požadavkům na kvalifikační práce.

== Metodika

Text odstavců je zarovnán do bloku a používá zvýšené řádkování,
jak je v této fakultní šabloně zvykem. Nadpisy jsou barevně
odlišeny a číslovány.

#figure(
  image("figure-placeholder.svg", width: 60%),
  caption: [Ukázkový obrázek. Popisek je pod obrázkem.],
) <fig-example>

Tabulky mají popisek nad tabulkou a jemné vodorovné linky:

#figure(
  table(
    columns: (auto, auto),
    [*Parametr*, *Hodnota*],
    [Jazyk, "cs"],
    [Strany, "A4"],
  ),
  caption: [Ukázková tabulka.],
)

= Závěr

Šablona pokrývá titulní strany, prohlášení, abstrakt a základní
typografii těla práce. Více informací naleznete v souboru `README.md`.

#bibliography("references.bib")
