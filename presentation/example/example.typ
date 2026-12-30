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
  consultant: [Консультант], // если консультанта нет, закомментить строку
)

== Предметная обаласть

123123

== Актуальность

#relevance-slide(
  cells: (
    [Что-то медленно],
    [Мы не успеваем],
    [Нет ПО],
  ),
)


== Объект и предмет исследования
#object-subject-slide(
  object: "бебебе",
  subject: "бубубу",
)

== Постановка задачи

#goal-slide(
  goal: "добиться успеха",
  tasks: (
    [13234234123421342342342134
      234234234234 \ 234234234234],
    [2],
    [3],
  ),
)
