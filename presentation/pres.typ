#import "@preview/touying:0.5.3": *

// Title slide
#let slide-meta = state("slide-meta", (title: none, author: none))
#let title-slide(
  // extra: none,
  title: none,
  subtitle: none,
  author: none,
  group: none,
  supervisor: none,
  consultant: none,
  event: none,
  date: none,
  institution: none,
  extra: none,
  ..args,
) = touying-slide-wrapper(self => {
  // let info = self.info + args.named()
  let passed = (
    title: title,
    subtitle: subtitle,
    author: author,
    group: group,
    supervisor: supervisor,
    consultant: consultant,
    event: event,
    date: date,
    institution: institution,
  )
  // Оставляем только те, что явно передали (не none)
  let overrides = (:)
  for (k, v) in passed {
    if v != none {
      overrides.insert(k, v)
    }
  }

  let info = passed + self.info + overrides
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
        v(0.1em)
        if info.event != none {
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
#let fit-text(body, max-size: 1em, min-size: 0.55em, step: 0.05em) = {
  layout(avail => {
    let s = max-size
    while s > min-size {
      let measured = measure(
        width: avail.width,
        text(size: s, body),
      )
      if measured.height <= avail.height {
        break
      }
      s -= step
    }
    text(size: s, body)
  })
}
#let slide(
  config: (:),
  repeat: auto,
  setting: body => {
    v(20pt)
    body
  },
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
        size: 1.5em,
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
      dx: -0.5em,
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
  header: text(size: 30pt, weight: "bold", utils.display-current-heading(level: 2)),
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      paper: "presentation-" + aspect-ratio,
      margin: (
        top: 40pt,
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
        let defaultFontSize = 24pt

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
  textSize: 20pt,
  cells: (),
) = {
  let headers = ([Проблема], [Следствие], [Узкое место])

  let body = touying-fn-wrapper((self: none) => {
    show table.cell.where(y: 0): set text(
      fill: self.colors.secondary,
      weight: "bold",
      size: 1.25em,
    )
    //show table.cell.where(y: 0): set align(center + horizon)
    show table.cell: c => {
      if c.y > 0 {
        return text(textSize, c)
      }
      c
    }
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
  textSize: 20pt,
) = {
  let body = touying-fn-wrapper((self: none) => {
    show table.cell.where(y: 0): set text(
      fill: self.colors.secondary,
      weight: "bold",
      size: 1.25em,
    )
    show table.cell: c => {
      if c.y > 0 {
        return text(textSize, c)
      }
      c
    }
    table(
      align: center,
      inset: 15pt,
      stroke: none,
      columns: (1fr, 1fr),
      [Объект исследования],
      [Предмет исследования],
      [#object],
      table.vline(start: 0, stroke: (paint: self.colors.primary, thickness: 2pt, dash: (20pt, 20pt))),
      [#subject],
    )
  })
  slide(body)
}

// 1. Функция автоподбора размера текста
#let fit-text(body, max-size: 0.95em, min-size: 0.55em, step: 0.05em) = {
  layout(avail => {
    let s = max-size
    while s > min-size {
      let measured = measure(
        width: avail.width,
        text(size: s, body),
      )
      if measured.height <= avail.height {
        break
      }
      s -= step
    }
    text(size: s, body)
  })
}

// 2. Блок-стрелка для одной задачи (принимает self напрямую, без touying-fn-wrapper)
#let task-row(self, label, body, height: 48pt) = {
  let tip = 14pt

  grid(
    columns: (110pt, 1fr),
    column-gutter: 5pt,
    block(
      width: 100%,
      height: height,
      fill: self.colors.primary,
      inset: 8pt,
      align(
        center + horizon,
        text(
          fill: self.colors.neutral-lightest,
          weight: "bold",
          size: 0.8em,
          label,
        ),
      ),
    ),
    layout(avail => {
      let w = avail.width
      let h = height
      box(
        width: w,
        height: h,
        {
          place(
            top + left,
            polygon(
              fill: self.colors.neutral-light,
              (0pt, 0pt),
              (w - tip, 0pt),
              (w, h / 2),
              (w - tip, h),
              (0pt, h),
            ),
          )
          block(
            width: w - tip - 16pt,
            height: h,
            inset: (left: 14pt, right: 4pt, y: 6pt),
            align(
              left + horizon,
              fit-text(body),
            ),
          )
        },
      )
    }),
  )
}

// 3. Слайд с целью и списком задач
#let goal-slide(
  config: (:),
  goal: "",
  tasks: (),
) = {
  let body = touying-fn-wrapper((self: none) => {
    block(
      width: 100%,
      align(
        center,
        text(size: 1.1em, weight: "bold", fill: self.colors.secondary)[Цель: ] + goal,
      ),
    )

    if tasks.len() > 0 {
      layout(avail => {
        let gap = 0.65em.to-absolute()
        let count = tasks.len()
        let raw-h = (avail.height - gap * (count - 1)) / count
        let row-h = calc.min(raw-h, 60pt)

        stack(
          dir: ttb,
          spacing: gap,
          ..tasks
            .enumerate()
            .map(((i, item)) => {
              let label = if i == count - 1 and item == [...] { [...] } else { [#(i + 1) задача] }
              let task-body = if item == [...] { [] } else { item }
              task-row(self, label, task-body, height: row-h)
            }),
        )
      })
    }
  })

  slide(config: config, body)
}

#let tools-slide(
  config: (:),
  headers: (),
  textSz: 20pt,
  ..cells,
) = {
  let body = touying-fn-wrapper((self: none) => {
    // Количество столбцов определяется автоматически по числу заголовков
    let cols-count = if headers.len() > 0 { headers.len() } else { 1 }
    let line-style = 1pt + self.colors.tertiary

    // Стиль первой строки (заголовков)
    show table.cell.where(y: 0): set align(center + horizon)
    show table.cell.where(y: 0): set text(
      fill: self.colors.neutral-lightest,
      weight: "bold",
    )
    show table.cell: it => {
      if it.x >= 1 and it.y >= 1 {
        set text(size: textSz)
        it
      } else {
        it
      }
    }
    set table(
      fill: (_, y) => if calc.odd(y) { self.colors.neutral-light } else if y == 0 { self.colors.primary },
      stroke: 1pt + self.colors.primary,
    )
    block(
      width: 100%,
      inset: (bottom: 40pt),
      align(
        center + horizon,
        table(
          columns: (auto, 1fr),
          //* cols-count,
          rows: (auto, ..(1fr,) * calc.max(1, int(cells.pos().len() / cols-count))),
          inset: 12pt,
          stroke: 0.5pt,
          align: left + top,
          table.header(..headers),
          // Вертикальные разделители между всеми столбцами, начиная со 2-й строки
          // ..range(1, cols-count).map(x => table.vline(x: x, start: 1, stroke: line-style)),
          ..cells.pos(),
        ),
      ),
    )
  })

  slide(config: config, body)
}
