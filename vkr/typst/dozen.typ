#import "@preview/touying:0.5.3": *

#import "@preview/headcount:0.1.1": dependent-numbering, reset-counter
#import "@preview/modern-g7-32:0.2.0": gost

#let dozen-theme = {
  set page(
    paper: "us-letter",
    numbering: "1",
    margin: (
      top: 2cm,
      bottom: 2cm,
      left: 3cm,
      right: 1.5cm,
    ),
  )

  set text(
    font: "Times New Roman",
    size: 14pt,
  )

  // set par(
  //   leading: 1.5em,
  //   // justify: true,
  // )
}

#let vkr-title-page(
  type: "",
  student: "",
  student-short: "",
  group: "",
  supervisor-short: "",
  title: "",
  year: "",
) = {
  align(center)[
    #text(size: 12pt)[
      МИНИСТЕРСТВО НАУКИ И ВЫСШЕГО ОБРАЗОВАНИЯ
      РОССИЙСКОЙ ФЕДЕРАЦИИ
    ]
    #v(1.5mm)
    #text(size: 10pt)[
      ФЕДЕРАЛЬНОЕ ГОСУДАРСТВЕННОЕ АВТОНОМНОЕ
      ОБРАЗОВАТЕЛЬНОЕ УЧРЕЖДЕНИЕ ВЫСШЕГО ОБРАЗОВАНИЯ
    ]
    #v(2mm)
    #text(weight: "bold")[
      «Национальный исследовательский ядерный университет "МИФИ"»

      (НИЯУ МИФИ)
    ]
  ]

  v(38mm)
  align(center)[
    #text(weight: "bold")[#type]
    #v(9mm)
    по теме выпускной квалификационной работы:
    #v(4mm)
    #text(weight: "bold")[«#title»]
  ]

  v(12mm)
  grid(
    columns: (36fr, 22fr, 36fr),
    // stroke: 1pt,
    column-gutter: 1.5mm,
    row-gutter: 6mm,
    align: bottom,

    align(horizon)[#text(size: 12pt)[Студент группы #group]],
    align(center)[
      #box(height: 12mm, width: 100%)[
        #place(center + bottom)[
          // #if include-signatures { image("signatureTI.png", width: 90%, height: 12mm, fit: "contain") }
        ]
      ]
      #line(length: 100%, stroke: 0.5pt)
      #text(size: 8pt, style: "italic")[(подпись)]
    ],
    align(center + horizon)[#text(size: 12pt, "/ " + student-short + " /")],

    align(horizon)[#text(size: 12pt)[Руководитель]],
    align(center)[
      #box(height: 12mm, width: 100%)[
        #place(center + bottom)[
          // #if include-signatures { image("signatureUA.png", width: 90%, height: 12mm, fit: "contain") }
        ]
      ]
      #line(length: 100%, stroke: 0.5pt)
      #text(size: 8pt, style: "italic")[(подпись)]
    ],
    align(center + horizon)[#text(size: 12pt, "/ " + supervisor-short + " /")],
  )

  align(
    center + bottom,
    [Москва -- #year],
  )
  pagebreak()
}

#let dozen-vkr(
  type: "",
  student: "",
  student-short: "",
  group: "",
  supervisor-short: "",
  title: "",
  year: "",
  // heading-style: "default",
  content,
) = {
  // set outline(title: [Оглавление])
  show heading: set text(size: 14pt)
  set par(
    first-line-indent: (amount: 1.5cm, all: true),
    leading: 1.5em,
    // spacing: 1em,
    justify: true,
  )
  set heading(
    numbering: "1.1",
  )
  show heading: it => {
    pad(left: 1.5cm, it)
    v(1em)
  }
  set outline(
    title: "Содержание",
    indent: 1.25em,
  )

  set enum(
    indent: 1.5em,
  )
  set figure(numbering: dependent-numbering("1.1"))

  vkr-title-page(
    type: type,
    student: student,
    student-short: student-short,
    group: group,
    supervisor-short: supervisor-short,
    title: title,
    year: year,
  )
  set page(
    numbering: "1",
  )
  set table(
    // Функция проверяет координаты ячейки (y — это индекс строки)
    align: (col, row) => {
      if row == 0 { center + horizon } // Для первой строки (заголовка) — по центру
      else { left + horizon } // Для всех остальных строк — по левому краю
    },
  )
  show raw.where(block: false): box.with(
    fill: rgb("#E8F2FF"),
    inset: (x: 3pt),
    outset: (y: 3pt),
    radius: 2pt,
  )

  counter(page).update(2)

  // set figure(numbering: dependent-numbering("1.1"))
  // show heading: reset-counter(counter(figure.where(kind: image)), levels: 1)
  // show heading: reset-counter(counter(figure.where(kind: table)), levels: 1)
  // show heading: reset-counter(counter(figure.where(kind: raw)), levels: 1)

  show figure.caption: set block(sticky: true)
  content
}

#let dozen-image(
  file,
  height: auto,
  width: auto,
  caption: [],
  textSz: 12pt,
  label: none,
) = {
  set text(textSz)
  set figure.caption(
    separator: [ -- ],
  )
  [#figure(
      supplement: "Рисунок",
      numbering: "1",
      caption: caption,
      image(
        file,
        height: height,
        width: width,
      ),
    ) #label]
  // label
  set text(1pt)
  linebreak()
  set text(textSz)
}





#let dozen-table(
  body,
  label: none,
  caption: [],
) = {
  set figure.caption(
    separator: [ -- ],
    position: top,
  )
  [#figure(
      supplement: "Таблица",
      numbering: "1",
      caption: caption,
      body,
    )#label]
  set text(1pt)
  linebreak()
  set text(12pt)
}






#let dozen-code(
  caption: [],
  label: none,
  body,
) = {
  set raw(
    tab-size: 4,
  )
  show raw.where(block: true): it => block(
    fill: rgb("#E8F2FF"),
    inset: 10pt,
    outset: (x: 1pt, y: 1pt),
    radius: 5pt,
    it,
  )
  set figure.caption(
    separator: [ -- ],
    position: top,
  )
  show figure: set block(breakable: true)
  [#figure(
      kind: raw,
      supplement: "Листинг",
      numbering: "1",
      caption: caption,
      table(
        columns: 1fr,
        stroke: none,
        align: left,
        [#body]
      ),
    )#label]
  set text(1pt)
  linebreak()
  set text(12pt)
}

// #let callout(body) = block(
//   fill: rgb("#E8F2FF"),
//   stroke: (left: 3pt + rgb("#004098")),
//   inset: (x: 12pt, y: 9pt),
//   radius: 4pt,
//   width: 100%,
// )[
//   #body
// ]

// #let warning(body) = block(
//   fill: rgb("#FBE6ED"),
//   stroke: (left: 3pt + rgb("#D60047")),
//   inset: 10pt,
//   radius: 4pt,
// )[
//   #body
// ]

// #let notebox(body) = box(
//   fill: rgb("#E8F2FF"),
//   inset: 4pt,
// )[
//   #body
// ]

// #let errorbox(body) = box(
//   fill: rgb("#FBE6ED"),
//   inset: 4pt,
// )[
//   #body
// ]

// #let structural-heading(body, outlined: true) = heading(
//   body,
//   level: 1,
//   numbering: none,
//   outlined: outlined,
// )



#let structural-heading = it => {
  align(center)[#upper(it)]
}
