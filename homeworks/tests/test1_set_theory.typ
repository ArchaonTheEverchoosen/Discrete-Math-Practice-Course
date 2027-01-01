#import "../common.typ": *

#show: template

#set page(
  paper: "a4",
  margin: (top: 1cm, rest: 1cm),
)
#align(center)[== Контрольная работа I. Теория множеств | (вариант 1)]

#show heading.where(level: 3): set text(
    size: 12pt,
    weight: "regular",
  )

#let nA = $overline(A)$
#let nB = $overline(B)$
#let nC = $overline(C)$
#let nD = $overline(D)$

=== *I.* Упростите выражение:
#taskList("task1", format: "(a)")[
+
  $ P = (nA inter nB inter nC inter nD) union (nA inter nC) union (nA inter B inter nC) union (nA inter nB inter C) union (A inter nB inter nC) $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {0,1}, B = {0,1,2,3},$ \ $ C = {0,1,2,3,4,5}, D = {0,1,2,3,4,5,6,7}.$
]
// 4,5,6,7,8,9 |  U\B
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = ((A inter C) triangle (B triangle C)) union overline(A union C) $

=== *III.* Задайте множество $A = {1,4,9,16,25,36,...}$ при помощи:
#taskList("Itask3", format: "(a)")[
+ Порождающей процедуры.
+ Диаграммы Эйлера-Венна
]
#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("Itask5", format: "(a)")[
  + $A\\(B\\C) = (A\\B) union (A inter C)$
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarI", width: 55%)
]
]

\

#align(center)[== Контрольная работа I. Теория множеств | (вариант 2)]
=== *I.* Упростите выражение:
#taskList("task1", format: "(a)")[
+ 
  $ P = (nA inter nB inter D) union (nB inter C) union (nA inter B inter nD) union (A inter B inter C) union (B inter nC inter nD) $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {0,1}, B = {0,1,2,4},$ \ $ C = {0,1,2,4,5,7}, D = {0,1,2,4,5,7,8}.$
]
// 0,1,5,7,8 A union (D\B)
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = ((A triangle B) inter (B union nC)) union (C\\A)$
=== *III.* Задайте множество $A = {x in NN | A eq.triple 0 space (mod 2) or A eq.triple 0 space (mod 3)}$ при помощи:
#taskList("task3", format: "(a)")[
+ Порождающей процедуры.
+ Выражения, использующего известные вам операции над множествами.
]

Hint: $X eq.triple 0 space (mod n)$ означает, что число X делится на n без остатка (кратно ему).

#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("IItask5", format: "(a)")[
  + $(nA union B) inter A   = A inter B$
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarII")
]
]
#pagebreak()

#align(center)[== Контрольная работа I. Теория множеств | (вариант 3)]
=== *I.* Упростите выражение:
#taskList("task1", format: "(a)")[
+ 
  $ P = (nB inter nD) union (A inter nB inter nC) union (nA inter C inter nD) union (nA inter nB inter D) union (A inter B inter D)

 $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {2,3}, B = {1,2,3,6},$ \ $ C = {1,2,3,5,6,9}, D = {1,2,3,5,6,7,9}.$
]
// ​0,4,5,7,8,9 | U\B
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = ((A triangle B) \\ (B triangle C)) union overline(A union B)$
=== *III.* Задайте множество $A = B \\ C$, если $B = {2,4,6,8,10,...}$ и $C = {3,6,9,12,15,...}, $ при помощи:
#taskList("task3", format: "(a)")[
+ Порождающей процедуры
+ Диаграммы Эйлера-Венна
]
#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("IIItask5", format: "(a)")[
  + $A inter (B\\C) = (A inter B inter C) triangle (A inter B)$
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarIII", width: 55%)
]
]
\

#align(center)[== Контрольная работа I. Теория множеств | (вариант 4)]
=== *I.* Упростите выражение:
#taskList("task1", format: "(a)")[
+ 
  $ P = (nA inter nB inter C) union (B inter nC inter nD) union (A inter nD) union (nA inter nB inter nC inter D) union (nA inter B inter nD)

 $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {4}, B = {0,4,6},$ \ $ C = {0,2,4,6,8}, D = {0,2,4,6,8,9}.$
]
// 2, 8, 9; D\B
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = ((A \\ C) triangle (nB inter nC)) union (B inter C)$
=== *III.* Задайте множество $A = {2,3,4,8,9,10,14,15,16,...}$ при помощи:
#taskList("task3", format: "(a)")[
+ Характеристического правила.
+ Выражения, использующего известные вам операции над множествами.
]
Hint: Рассмотрите кратность чисел на 2 и 3.
#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("IVtask5", format: "(a)")[
  + $overline(A triangle B) = (A inter B) union (nA inter nB)$
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarIV", width: 55%)
]
]
#pagebreak()

#align(center)[== Контрольная работа I. Теория множеств | (вариант 5)]
=== *I.* Упростите выражение:
#taskList("task1", format: "(a)")[
+ 
  $ P = (nA inter nB inter nC inter nD) union (nA inter nB) union (nA inter B inter nC) union (nA inter B inter C) union (A inter nB inter nC)

 $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {1,3,5}, B = {1,3,5,6},$ \ $ C = {1,3,5,6,7,8}, D = {1,3,5,6,7,8,9}.$
]
// 0,2,4,6,7,8,9 | notA
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = (A triangle C) triangle (B triangle C)$
=== *III.* Задайте множество $A,$ у которого $a_1 = 1, a_(n+1) = (n+1)a_n$,  при помощи:

#taskList("task3", format: "(a)")[
+ Характеристического правила.
+ Диаграммы Эйлера-Венна
]

Hint: Диаграмму можно построить на конечной части последовательности. За  универсум возьмите $U = NN.$
#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("Vtask5", format: "(a)")[
  + $(nA inter B) union A = A union B $
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarV", width: 55%)
  ]
]

\

#align(center)[== Контрольная работа I. Теория множеств | (вариант 6)]
=== *I.* Упростите выражение:
#taskList("VItask1", format: "(a)")[
+ 
  $ P = (A inter nB inter nD) union (nB inter nC inter D) union (nA inter B inter C) union (A inter B inter nC) union (A inter B inter C)
 $

  Если известно, что $ A subset B subset C subset D subset U,$ где $U$ -- универсальное множество.
+ Постройте диаграмму Эйлера-Венна для пункта (a) и отметьте на ней множество $P$. Перечислите элементы множества $P$, если: $U = {0,1,2,3,4,5,6,7,8,9}, A = {0,9}, B = {0,2,9},$ \ $ C = {0,2,4,9}, D = {0,2,4,5,9}.$
]
// 0,2,5,9 | B union (D\C)
=== *II.* Постройте диаграмму Венна на универсуме $U$ для множества $P = ((A triangle B) \\ (B inter nA)) union (A\\C)$
=== *III.* Задайте множество $A = overline(3NN union 5NN),$ если $U = NN$, при помощи:
#taskList("VItask3", format: "(a)")[
+ Характеристического правила.
+ Диаграммы Эйлера-Венна
]
#columns(2, gutter: 1em)[
=== *IV.* Задайте аналитически множество,  заданное \
 закрашенной областью на диаграмме Венна (рис.1)

=== *V.* Докажите тождество:
#let power(x) = $scr(P)(#x)$
#taskList("VItask5", format: "(a)")[
  + $(A union B) \\ C = (A \\ C) union (B \\ C) $
  + $A subset.eq B <=> power(A) subset.eq power(B) $
]
#colbreak()
#align(center+horizon)[
  #image("sources/Task4_VarVI")
]
]

