#import "@preview/touying:0.5.2": *

#import "../pres.typ": *

#show: dozen-theme.with(aspect-ratio: "16-9")
#show figure.caption: it => [
  #context it.body
]
#show link: underline
#show link: set text(fill: blue)

#set footnote(numbering: (..nums) => "")

#title-slide(
  title: [Тема ВКP],
  author: [ФИО],
  group: [Б29-999],
  supervisor: [ФИО, должность, учёная степень],
  date: "01.01.2027",
  event: [Защита темы ВКР],
  institution: "кафедра №12 НИЯУ МИФИ",
  consultant: [ФИО], // если консультанта нет, то закомментить строку
)

== Предметная область

#linebreak()
123123

== Актуальность

#relevance-slide(
  textSize: 26pt, // размер по умолчанию -- pt
  cells: (
    [Что-то медленно],
    [Мы не успеваем],
    [Нет ПО],
  ),
)


== Объект и предмет исследования
#object-subject-slide(
  textSize: 30pt, // размер по умолчанию -- pt
  object: [бебебебе \ бебебебе2 \  бебебебе3],
  subject: [бубубубу],
)

== Постановка задачи

#goal-slide(
  goal: "добиться успеха",
  tasks: (
    [1 \
      2],
    [2],
    [3],
    [4],
  ),
)

== Научно-технические положения
#tools-slide(
  textSz: 16pt,
  headers: (
    [Технология],
    [Назначение],
  ),
  [1],
  [2],
  [1],
  [2],
  [1],
  [2],
  [1],
  [2],
  [1],
  [2],
  [1],
  [2],
  [1],
  [2],
)
