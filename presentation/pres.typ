#import "@preview/touying:0.5.3": *

// Title slide
#let slide-meta = state("slide-meta", (title: none, author: none))
#let title-slide(
  extra: none,
  ..args,
) = touying-slide-wrapper(self => {
  let info = self.info + args.named()

  let body = {
    place(
      left,
      image("img/logo-white.svg", width: 30%),
    )

    align(
      left + bottom,
      {
        block(
          inset: 0em,
          breakable: false,
          {
            text(
              size: 2.5em,
              fill: self.colors.neutral-lightest,
              strong(info.title),
            )
            slide-meta.update(old => old + (title: info.title))
            if info.subtitle != none {
              linebreak()
              text(
                size: 1.5em,
                fill: self.colors.neutral-lightest,
                strong(info.subtitle),
              )
            }
          },
        )
        if info.author == none or info.group == none {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 1.2em,
            //weight: "bold",
            "Студент или группа не определён",
          )
        } else {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 1.2em,
            //weight: "bold",
            info.author + ", " + info.group,
          )
          slide-meta.update(old => old + (author: info.author))
        }
        //  else {
        //   linebreak()
        //   text(
        //     fill: self.colors.neutral-lightest,
        //     size: 1.2em,
        //     //weight: "bold",
        //     "Студент или группа не определён",
        //   )
        // }
        if info.supervisor != none {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 1.2em,
            //weight: "bold",
            "Руководитель: " + info.supervisor,
          )
        }
        if info.consultant != none {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 1.2em,
            //weight: "bold",
            "Консультант: " + info.consultant,
          )
        }
        if info.event != none {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 0.9em,
            // weight: "bold",
            info.event,
          )
        }
        if info.date != none {
          linebreak()
          text(
            fill: self.colors.neutral-lightest,
            size: 0.9em,
            // weight: "bold",
            info.date,
          )
        }
      },
    )
  }
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: self.colors.primary,
      margin: (
        top: 30pt,
        bottom: 30pt,
        left: 30pt,
        right: 10pt,
      ),
    ),
  )
  touying-slide(self: self, body)
})

#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let header(self) = {
    set align(top)
    block(
      inset: (
        top: 25pt,
        bottom: 25pt,
        left: 25pt,
        right: 60pt,
      ),
      text(
        fill: self.colors.primary,
        weight: "bold",
        size: 1.3em,
        utils.call-or-display(self, self.store.header),
      ),
    )
  }

  let footer(self) = {
    set align(bottom + right)
    image("img/pattern-blue.svg", height: 500pt)
    v(40pt)
    place(
      top + right,
      dx: -0.8em,
      dy: -400pt,
      align(
        center + horizon,
        grid(
          gutter: 1em,
          rows: (1fr, 1fr, 1fr),
          text(
            fill: self.colors.neutral-lightest,
            weight: "bold",
            size: 1.3em,
            context utils.slide-counter.display(),
          ),
          line(
            length: 1.5em,
            stroke: (
              paint: self.colors.neutral-lightest,
              thickness: 0.2em,
            ),
          ),
          text(
            fill: self.colors.neutral-lightest,
            weight: "bold",
            size: 1.3em,
            context utils.last-slide-number,
          ),
        ),
      ),
    )
    place(
      bottom + left,
      dx: 25pt,
      dy: -10pt,
      block(
        width: 100% - 105pt, // 25pt отступ слева + 80pt зона под правый паттерн
        text(
          size: 0.65em,
          // fill: self.colors.tertiary,
          context {
            let meta = slide-meta.get()
            let title = meta.at("title", default: none)
            let author = meta.at("author", default: none)
            grid(
              columns: (1fr, 1fr, 1fr),
              align: (left + horizon, center + horizon, right + horizon),
              // Слева: тема (title)
              if meta.title != none { meta.title }, if meta.author != none { meta.author }, [],
            )
          },
        ),
      ),
    )
  }

  let self = utils.merge-dicts(
    self,
    config-page(
      header: header,
      footer: footer,
    ),
  )

  touying-slide(self: self, config: config, repeat: repeat, setting: setting, composer: composer, ..bodies)
})

#let cblock(type: "", title, body) = {
  touying-fn-wrapper((self: none) => {
    let inset = 0.5em

    let accent = self.colors.primary
    if type == "alert" {
      accent = self.colors.secondary
    } else {
      if type == "definition" {
        accent = self.colors.primary-dark
      } else {
        if type == "example" {
          accent = self.colors.neutral-dark
        }
      }
    }

    block(
      grid(
        gutter: 4pt,
        block(
          width: 100%,
          fill: accent,
          inset: inset,
          text(
            fill: self.colors.neutral-lightest,
            weight: "bold",
            size: 1.3em,
            title,
          ),
        ),
        block(
          width: 100%,
          fill: self.colors.neutral-light,
          inset: inset,
          body,
        ),
      ),
    )
  })
}


#let dozen-theme(
  aspect-ratio: "16-9",
  header: utils.display-current-heading(level: 2),
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      paper: "presentation-" + aspect-ratio,
      margin: (
        top: 60pt,
        bottom: 25pt,
        left: 25pt,
        right: 80pt,
      ),
    ),

    config-common(
      slide-fn: slide,
    ),
    config-methods(
      init: (self: none, body) => {
        let defaultFontSize = 20pt

        set strong(delta: 0)

        set text(font: "Montserrat", size: defaultFontSize)

        set list(
          marker: (
            text(
              defaultFontSize,
              self.colors.primary,
              [■],
              baseline: -0.03em,
            ),
            text(
              defaultFontSize * 0.85,
              self.colors.primary,
              [■],
              baseline: -0.03em,
            ),
            text(
              defaultFontSize * 0.7,
              self.colors.primary,
              [■],
              baseline: -0.03em,
            ),
          ),
        )

        let numSize = 14pt
        set enum(
          numbering: n => block(
            fill: self.colors.primary,
            height: numSize * 1.25,
            width: numSize * 1.25,
            align(
              center + horizon,
              text(
                fill: self.colors.neutral-lightest,
                weight: "bold",
                size: numSize,
                baseline: -0.03em,
                [#n],
              ),
            ),
          ),
        )
        body
      },
    ),

    config-colors(
      neutral-lightest: rgb("#FFFFFF"),
      neutral-light: rgb("#E8F2FF"),
      tertiary: rgb("#809FCB"),
      secondary: rgb("#D60047"),
      primary: rgb("#0953BA"),
      primary-dark: rgb("#004098"),
      neutral-dark: rgb("#00004F"),
      neutral-darkest: rgb("#000000"),
    ),
    config-store(
      header: header,
    ),
    ..args,
  )

  body
}


#let relevance-slide(
  cells: (),
) = {
  let headers = ([Проблема], [Следствие], [Узкое место])

  let body = touying-fn-wrapper((self: none) => {
    show table.cell.where(y: 0): set text(
      fill: self.colors.secondary,
      weight: "bold",
      size: 1.25em,
    )
    show table.cell.where(y: 0): set align(center + horizon)
    align(
      table(
        columns: (1fr, 1fr, 1fr),
        // rows: (auto, 1fr),
        inset: 15pt,
        stroke: none,
        table.header(..headers),
        table.vline(x: 1, start: 1, stroke: 0.2pt),
        table.vline(x: 2, start: 1, stroke: 0.2pt),
        ..cells,
      ),
    )
  })

  // Вызываем стандартный slide, чтобы сохранить header, footer и отступы
  slide(body)
}


#let object-subject-slide(
  object: "",
  subject: "",
) = {
  let body = touying-fn-wrapper((self: none) => {
    show table.cell.where(y: 0): set text(
      fill: self.colors.secondary,
      weight: "bold",
      size: 1.25em,
    )
    table(
      align: center,
      inset: 15pt,
      stroke: none,
      columns: (1fr, 1fr),
      [Объект исследования], [Предмет исследования],
      [object], [subject],
    )
  })
  slide(body)
}



// Вспомогательная функция для одной строки (синий блок + длинная стрелка)
#let task-row(num-label, content, primary-color: rgb("#0a58ca"), arrow-color: rgb("#d8dce8")) = {
  // Ширина наконечника стрелки
  let tip-width = 1.2em

  grid(
    columns: (7.5em, 1fr),
    column-gutter: 0.4em,
    align: horizon,

    // 1. Левый синий скругленный блок
    box(
      width: 100%,
      height: 3.2em,
      fill: primary-color,
      radius: 0.45em,
      align(center + horizon, text(fill: white, size: 0.95em, num-label)),
    ),

    // 2. Правая фоновая стрелка с наложенным текстом
    layout(size => {
      let w = size.width
      let h = 3.2em
      let shaft-h = 2.4em // высота «тела» стрелки (меньше высоты наконечника)
      let indent = (h - shaft-h) / 2

      block(width: w, height: h)[
        // Рисуем фигуру стрелки через полигон
        #place(top + left, polygon(
          fill: arrow-color,
          (0pt, indent),
          (w - tip-width, indent),
          (w - tip-width, 0pt),
          (w, h / 2),
          (w - tip-width, h),
          (w - tip-width, h - indent),
          (0pt, h - indent),
        ))
        // Размещаем текст внутри стрелки
        #place(horizon + left, pad(left: 1em, right: tip-width + 0.5em, content))
      ]
    }),
  )
}

#let goal-slide(
  goal: "",
  tasks: (),
) = {
  let body = touying-fn-wrapper((self: none) => {
    align(center)[
      #text(size: 1.25em)[
        #text(weight: "bold", fill: self.colors.secondary)[Цель:] #goal
      ]
    ]
    stack(
      dir: ttb,
      spacing: 0.65em,
      ..tasks
        .enumerate()
        .map(((i, item)) => {
          let label = if i == tasks.len() - 1 and item == [...] { [...] } else { [#(i + 1) задача] }
          let body = if item == [...] { [] } else { item }
          task-row(label, body)
        }),
    )
  })

  slide(body)
}
