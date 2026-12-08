// Auto-generated text, copied verbatim from the FASThesis LaTeX class.
//
// All languages live in this one dictionary. To add a language, copy the
// `cs` block, translate its strings (including `months`), and add the code
// and any aliases to `aliases` below. Missing top-level keys fall back to
// Czech, so a partial translation is still usable.

#let default-language = "cs"

#let strings = (
  cs: (
    university: "Západočeská univerzita v Plzni",
    faculty: "Fakulta aplikovaných věd",
    departments: (
      kfy: "Katedra fyziky",
      kgm: "Katedra geomatiky",
      kiv: "Katedra informatiky a výpočetní techniky",
      kky: "Katedra kybernetiky",
      kma: "Katedra matematiky",
      kme: "Katedra mechaniky",
    ),
    months: (
      "ledna", "února", "března", "dubna", "května", "června",
      "července", "srpna", "září", "října", "listopadu", "prosince",
    ),
    supervisor: "Vedoucí práce",
    supervisor-project: "Vedoucí projektu",
    supervisor-default: "neuveden.",
    place: "Plzeň",
    types: (
      sem: "Semestrální práce",
      ba: "Bakalářská práce",
      bpr: "Bakalářský projekt",
      ma: "Diplomová práce",
      rig: "Teze disertační práce",
      phd: "Disertační práce",
      hab: "Habilitační práce",
      oth: "Práce",
    ),
    type-acc: (
      sem: "semestrální práci",
      ba: "bakalářskou práci",
      bpr: "bakalářský projekt",
      ma: "diplomovou práci",
      rig: "tezi disertační práce",
      phd: "disertační práci",
      hab: "habilitační práci",
      oth: "práci",
    ),
    determiner: (sem: "tuto", ba: "tuto", bpr: "tento", ma: "tuto", rig: "tuto", phd: "tuto", hab: "tuto", oth: "tuto"),
    wrote: (he: "vypracoval", she: "vypracovala"),
    copyright-disclaimer: "Všechna práva vyhrazena. Žádná část tohoto dokumentu nesmí být reprodukována ani rozšiřována jakoukoli formou, elektronicky či mechanicky, fotokopírováním, nahráváním nebo jiným způsobem, nebo uložena v systému pro ukládání a vyhledávání informací bez písemného souhlasu držitelů autorských práv.",
    citation-label: "Citace v seznamu literatury:",
    declaration-label: "Prohlášení",
    declaration-a: "Prohlašuji, že jsem",
    declaration-b: "samostatně a výhradně s použitím citovaných pramenů, literatury a dalších odborných zdrojů. Tato práce nebyla využita k získání jiného nebo stejného akademického titulu.",
    declaration-c: "Beru na vědomí, že se na moji práci vztahují práva a povinnosti vyplývající ze zákona č. 121/2000 Sb., zákon o právu autorském, o právech souvisejících s právem autorským a o změně některých zákonů (autorský zákon) v platném znění, a zejména skutečnost, že Západočeská univerzita v Plzni má právo na uzavření licenční smlouvy o užití této práce jako školního díla podle § 60 odst. 1 autorského zákona.",
    trademark: "V textu jsou použity názvy produktů, technologií, služeb, aplikací, společností apod., které mohou být ochrannými známkami nebo registrovanými ochrannými známkami příslušných vlastníků.",
    signature-prefix: "dne",
    signature-place: "V Plzni",
    abstract-primary: "Abstrakt",
    abstract-secondary: "Abstract",
    abstract-missing: "Není k dispozici.",
    abstract-missing-secondary: "Not available at the moment.",
    keywords: "Klíčová slova",
    keywords-missing: "Žádná nebyla uvedena.",
    acknowledgement: "Poděkování",
    toc: "Obsah",
    bibliography: "Bibliografie",
    appendix: "Přílohy",
    list-of-figures: "Seznam obrázků",
    list-of-tables: "Seznam tabulek",
    list-of-listings: "Seznam výpisů",
    table-continuation: "(tabulka pokračuje na další stránce)",
    assignment-front: "Místo této strany bude přední strana zadání vaší kvalifikační práce.",
    assignment-back: "Místo této strany bude zadní strana zadání vaší kvalifikační práce.",
    missing-title: "[Název práce]",
    missing-author: "[Autor]",
    author-fallback-first: "Autor",
    author-fallback-last: "Příjmení",
    template-warnings: "Upozornění šablony",
    help: (
      title: "Nápověda k šabloně",
      intro: "Tato stránka shrnuje použití šablony. Stejné informace najdete v komentářích zdrojových souborů.",
      usage-title: "Použití",
      usage: "#import \"@preview/unofficial-fasthesis:0.1.0\": thesis\n\n#show: thesis.with(\n  title: \"Název práce\",\n  author: \"Jan Novák\",\n  department: \"kiv\",\n  work-type: \"bc\",\n)",
      work-types-title: "Typy prací",
      work-types-note: "Hodnota argumentu work-type. Aliasy zachovávají názvy z LaTeXové třídy.",
      options-title: "Hlavní volby",
      options: (
        ("language", "cs nebo en"),
        ("department", "kfy, kgm, kiv, kky, kma, kme"),
        ("mode", "pdf (barvy), prn (černobíle), nobggfx (bez pozadí)"),
        ("font", "free, fas, název písma nebo slovník body/heading/mono"),
        ("two-sided", "zrcadlení záhlaví a zápatí"),
      ),
      functions-title: "Dostupné funkce",
      functions: (
        ("#important[text]", "zvýrazněný blok s barevnými pruhy"),
        ("#term[text]", "odborný termín (tučně kurzívou)"),
        ("#filename[soubor]", "název souboru v monospace"),
        ("#command[příkaz]", "příkaz v monospace"),
        ("#unnumbered-chapter[text]", "nečíslovaná kapitola, např. předmluva"),
        ("#appendix[...]", "přílohy s písmeny A, B, …"),
        ("#bibliography(...)", "seznam literatury z jednoho či více .bib souborů"),
        ("#contents()", "obsah; #list-of-figures(), #list-of-tables(), #list-of-listings()"),
        ("#info()", "tato nápověda"),
      ),
      typst-title: "Základy Typstu",
      typst: (
        ("= Kapitola", "== sekce, === podsekce, ==== podpodsekce"),
        ("- položka", "odrážkový seznam; + položka je číslovaný seznam"),
        ("/ termín: popis", "seznam termínů"),
        ("*tučně* a _kurzíva_", "běžné zvýraznění"),
        ("$x^2$ a $ x = y $", "vložená a samostatná rovnice"),
        ("@obrazek", "odkaz na figure, tabulku nebo výpis"),
      ),
      notes-title: "Poznámky",
      notes: (
        "Titulní stránky, prohlášení a abstrakty generuje šablona podle work-type.",
        "Obsah se vkládá před text, seznamy obrázků, tabulek a výpisů za bibliografii.",
        "Bez nainstalovaných komerčních písem použijte font: \"free\"; šablona je výchozí.",
      ),
    ),
  ),
  en: (
    university: "University of West Bohemia",
    faculty: "Faculty of Applied Sciences",
    departments: (
      kfy: "Department of Physics",
      kgm: "Department of Geomatics",
      kiv: "Department of Computer Science and Engineering",
      kky: "Department of Cybernetics",
      kma: "Department of Mathematics",
      kme: "Department of Mechanics",
    ),
    months: (
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December",
    ),
    supervisor: "Thesis advisor",
    supervisor-project: "Project advisor",
    supervisor-default: "not specified.",
    place: "Pilsen, Czech Republic",
    types: (
      sem: "Seminar Work",
      ba: "Bachelor's Thesis",
      bpr: "Bachelor's Project",
      ma: "Master's Thesis",
      rig: "State of the Art and Concepts of Ph.D. Thesis",
      phd: "Doctoral Dissertation",
      hab: "Habilitation Thesis",
      oth: "Thesis",
    ),
    type-acc: (
      sem: "Seminar Work",
      ba: "Bachelor's Thesis",
      bpr: "Bachelor's Project",
      ma: "Master's Thesis",
      rig: "State of the Art and Concepts of Ph.D. Thesis",
      phd: "Doctoral Dissertation",
      hab: "Habilitation Thesis",
      oth: "Thesis",
    ),
    determiner: (sem: "this", ba: "this", bpr: "this", ma: "this", rig: "this", phd: "this", hab: "this", oth: "this"),
    wrote: (he: "", she: ""),
    copyright-disclaimer: "All rights reserved. No part of this document may be reproduced or transmitted in any form by any means, electronic or mechanical including photocopying, recording or by any information storage and retrieval system, without permission from the copyright holder(s) in writing.",
    citation-label: "Citation in the bibliography/reference list:",
    declaration-label: "Declaration",
    declaration-a: "I hereby declare that",
    declaration-b: "is completely my own work and that I used only the cited sources, literature, and other resources. This work has not been used to obtain another or the same academic degree.",
    declaration-c: "I acknowledge that my work is subject to the rights and obligations arising from Act No. 121/2000 Coll., the Copyright Act as amended, in particular the fact that the University of West Bohemia has the right to enter into a licence agreement for the use of this work as a school work pursuant to Section 60(1) of the Copyright Act.",
    trademark: "The names of products, technologies, services, applications, companies, etc. used in the text may be trademarks or registered trademarks of their respective owners.",
    signature-prefix: "on",
    signature-place: "V Plzni",
    abstract-primary: "Abstract",
    abstract-secondary: "Abstrakt",
    abstract-missing: "Not available at the moment.",
    abstract-missing-secondary: "Není k dispozici.",
    keywords: "Keywords",
    keywords-missing: "None were given.",
    acknowledgement: "Acknowledgement",
    toc: "Contents",
    bibliography: "Bibliography",
    appendix: "Appendices",
    list-of-figures: "List of Figures",
    list-of-tables: "List of Tables",
    list-of-listings: "List of Listings",
    table-continuation: "(the table continues on the next page)",
    assignment-front: "This page will be replaced by the front side of your thesis assignment.",
    assignment-back: "This page will be replaced by the back side of your thesis assignment.",
    missing-title: "[Thesis title]",
    missing-author: "[Author]",
    author-fallback-first: "Author",
    author-fallback-last: "Surname",
    template-warnings: "Template warnings",
    help: (
      title: "Template help",
      intro: "This page summarises how to use the template. The same information is available in the source comments.",
      usage-title: "Usage",
      usage: "#import \"@preview/unofficial-fasthesis:0.1.0\": thesis\n\n#show: thesis.with(\n  title: \"Thesis title\",\n  author: \"Jan Novák\",\n  department: \"kiv\",\n  work-type: \"bc\",\n)",
      work-types-title: "Work types",
      work-types-note: "The work-type argument. Aliases keep the names used by the LaTeX class.",
      options-title: "Main options",
      options: (
        ("language", "cs or en"),
        ("department", "kfy, kgm, kiv, kky, kma, kme"),
        ("mode", "pdf (colour), prn (black and white), nobggfx (no background)"),
        ("font", "free, fas, a font name, or a body/heading/mono dictionary"),
        ("two-sided", "mirror running heads and footers"),
      ),
      functions-title: "Available functions",
      functions: (
        ("#important[text]", "highlighted block with coloured side bars"),
        ("#term[text]", "technical term (bold italic)"),
        ("#filename[file]", "file name in monospace"),
        ("#command[command]", "command in monospace"),
        ("#unnumbered-chapter[text]", "unnumbered chapter, e.g. a foreword"),
        ("#appendix[...]", "appendices lettered A, B, …"),
        ("#bibliography(...)", "reference list from one or more .bib files"),
        ("#contents()", "contents; #list-of-figures(), #list-of-tables(), #list-of-listings()"),
        ("#info()", "this help page"),
      ),
      typst-title: "Typst basics",
      typst: (
        ("= Chapter", "== section, === subsection, ==== sub-subsection"),
        ("- item", "bullet list; + item is a numbered list"),
        ("/ term: description", "term list"),
        ("*bold* and _italic_", "ordinary emphasis"),
        ("$x^2$ and $ x = y $", "inline and displayed equation"),
        ("@figure", "reference to a figure, table, or listing"),
      ),
      notes-title: "Notes",
      notes: (
        "The title pages, declaration, and abstracts follow work-type.",
        "The contents page is inserted before the body; the figure, table, and listing lists follow the bibliography.",
        "Without the commercial fonts use font: \"free\", which is the default.",
      ),
    ),
  ),
)

// Accepted spellings for language codes. Add aliases when you add a language.
#let aliases = (
  cs: "cs",
  czech: "cs",
  en: "en",
  english: "en",
)

// Resolve a user-supplied language name to a key in `strings`, or `none`.
#let resolve(name) = {
  let key = lower(str(name).trim())
  if key in aliases {
    aliases.at(key)
  } else if key in strings {
    key
  } else {
    none
  }
}

// Merge `over` into `base` recursively so a partial translation can override
// only the strings it needs and keep nested dictionaries intact.
#let merge(base, over) = {
  let result = (:)
  for (key, value) in base.pairs() {
    result.insert(key, value)
  }
  for (key, value) in over.pairs() {
    if key in result and type(result.at(key)) == dictionary and type(value) == dictionary {
      result.insert(key, merge(result.at(key), value))
    } else {
      result.insert(key, value)
    }
  }
  result
}

// Return a complete language dictionary. Partial translations inherit Czech.
#let get(lang) = if lang in strings {
  merge(strings.at(default-language), strings.at(lang))
} else {
  strings.at(default-language)
}
