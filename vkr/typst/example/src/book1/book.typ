// #import "/templates/book/typst/dozen.typ": *
#import "../../../dozen.typ": *

#dozen-theme
// Установить true только при наличии оригинальных файлов подписей.
// #let include-signatures = false

#show: dozen-vkr.with(
  type: "Отчет по учебной практику",
  title: "Модуль для бебебебебе",
  student: "Студентиков Студент Иванович",
  student-short: "Студентиков С.И.",
  group: "Б99-999",
  supervisor-short: "Доцентиков А.А.",
  year: 2026,
)

// #heading(numbering: none)[Введение]
#structural-heading[Введение]

#lorem(200)

#lorem(50)


#pagebreak()
#outline()
#pagebreak()

= Анализ предметной области

#lorem(50)

#dozen-table(
  caption: [
    Название таблицы
  ],
  table(
    columns: 3,
    table.header([Название], [Название], [Название]),
    [1], [2], [3],
  ),
)

// commented because of no file
// #dozen-image(
//   "/img/path.png", // path to file
//   height: 30%,
//   caption: [
//     Название рисунка
//   ],
// )

#lorem(50)

#dozen-code(
  caption: [
    Название
  ],
  ```c
  int main() {
    return 0;
  }

  ```,
)

== Раз

#lorem(50)

@cat представляет изображение котика.

#dozen-image(
  "img/cat.jpg",
  width: 50%,
  // height: 50%,
  caption: [Котик],
  label: <cat>,
)

#lorem(50)

=== Раз-раз

#lorem(50)
== Два

#lorem(50)

#pagebreak()
= Проектирование

#pagebreak()
= Реализация

#lorem(50)

#pagebreak()
#structural-heading[Заключение]
#lorem(50)

Пример использования ссылки на источник @petrov2021analiz. Источники автоматически нумеруются в соотсетствии с порядком их упоминания в тексте.

#pagebreak()

#bibliography("references.bib", title: [СПИСОК ИСПОЛЬЗОВАННЫХ ИСТОЧНИКОВ], full: true) // без full: true выводятся только упомянутые в тексте источниики
