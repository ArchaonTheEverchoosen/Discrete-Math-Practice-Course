#import "../common.typ": *

#show: template

#set page(
  paper: "a4",
  flipped: true,
  columns: 2,
  margin: (top: 1cm, rest: 1cm),
)
#show heading.where(level: 2): set text(
    size: 13pt,
  )
#show heading.where(level: 3): set text(
    size: 11pt,
    weight: "regular",
  )

#let NA = $overline(A) thin$
#let NB = $overline(B) thin$
#let NC = $overline(C) thin$
#let ND = $overline(D) thin$
#let NE = $overline(E) thin$
#let NF = $overline(F) thin$
#let SA = $ A thin$
#let SB = $ B thin$
#let SC = $ C thin$
#let SD = $ D thin$
#let SE = $ E thin$
#let SF = $ F thin$
#let c1 = $bold(1)$
#let c0 = $bold(0)$
#let DontCareCond = text(font: "Libertinus Serif", style: "italic", "don't care") 
#let NF(expr) = $overline(expr)$

#set text(size: 11pt)
#align(center)[== Контрольная работа III. Булева Алгебра | (вариант 1)]
=== *I.*  Является ли функция (если нет, почему):
#taskList("prob1Stat", cols: 2, format: "a)")[
  + СДНФ 
  #colbreak()
  + КНФ
]
#taskList("prob1" )[
  + $f(A,B,C,D) = SA NB SC + SA NB SD; $
  + $f(A,B,C,D) = NA + SB NC + SD;$
  + $f(A,B,C,D) = (NA + ND)(SB + NC + SD)(SD + SA SC);$

  + $f(A,B,C,N) = NA SB SC N + SA SB SC N + SA NB SC N ;$
]
// For each:
/* 
  a) Не СДНФ, не все аргументы. Не КНФ, дизъюнкция конъюнкций
  b) Не СДНФ, не все аргументы. Не КНФ, дизъюнкция конъюнкций. 
  с) Не СДНФ, не все аргументы. Не КНФ, есть сложный дизъюнкт в последней скобке.
  d) СДНФ. Не КНФ.

*/ 
=== *II.* Решите систему булевых уравнений методом Гаусса
#block( $ quad quad quad quad quad quad quad cases(
                      x xor y xor z xor x z &= 0,
                      x xor x z &= 1,
                      y xor z &= 1
                      ) $ )
// (1,1,0)
=== *III.* Найдите Минимальную ДНФ при помощи K-Map (карта Карно):
#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  [$ or.big_(i=0)^7 A_i implies (B impliesBoth C) $],
  [$f(A,B,C)$ --- недоопределенная]
)
где $f(0,0,1) = DontCareCond, space f(1,0,1) = DontCareCond.$ $A_i - $ значение $A$ на наборе $i$.
/*
  nB or C
*/
=== *IV.* Найдите #text(font: "Libertinus Serif", style: "italic", "ANF") (полином Жегалкина):
$ f =   (0011 space 0101 space 0011 space 1011) $

/*
  0010 0110 0000 1001
  
  x_3 xor x_2 x_4 xor x_2 x_3 xor x_1 x_2 xor x_1 x_2 x_3 x_4 | C xor BD xor BC xor AB xor ABCD
*/

=== *V.* Найдите Сокращенную ДНФ при помощи метода Q-M:
#taskList("prob1", cols :2)[
  $ f_m = (0,1,2,3,6,7) $
  #colbreak()
  $ f(x,y,z)$
]

/*
  nx or y
*/

=== *VI.* Найдите Мин. ДНФ по таблице покрытия $f(x,y,z,w)$
#block[
  - Выпишите Сокращенную ДНФ.
  - Укажите ядерные импликанты (EPI).
]
#align(center)[
#table(
  columns: 9,
  rows: 5, 
  [],[*$m_4$*],[*$m_8$*],[*$m_9$*],[*$m_10$*],[*$m_11$*],[*$m_12$*],[*$m_14$*],[*$m_15$*],
  [$P I_1$ = \_100],[$ checkmark $],[],[],[],[],[$ checkmark $],[],[],
  [$P I_2$ = 10\_ \_],[],[$ checkmark $],[$ checkmark $],[$ checkmark $],[$ checkmark $],[],[],[],
  [$P I_3$ = 1\_ \_0],[],[$ checkmark $],[],[$ checkmark $],[],[$ checkmark $],[$ checkmark $],[],
  [$P I_4$ = 1\_1\_],[],[],[],[$ checkmark $],[$ checkmark $],[],[$ checkmark $],[$ checkmark $],
  )
]
/*
  1,2,4.  y nz nw or x ny or xz
*/

#colbreak()

#align(center)[== Контрольная работа III. Булева Алгебра | (вариант 2)]
=== *I.*  Является ли функция (если нет, почему):
#taskList("prob1Stat", cols: 2, format: "a)")[
  + ДНФ
  #colbreak()
  + СКНФ
]
#taskList("prob1" )[
  + $f(A,B,C) = (A + B + C)(NA + B + NC)(A + NB + C) ; $
  + $f(A,B,C,D) = A B + C D + A D;$
  + $f(A,B,C,D) = (NB + D)(B + C + D)(NB + SA SC);$

  + $f(A,B,C,D) = A + B NF(C D)(C+D);$
]
/*
  a) Не ДНФ, конъюнкция дизъюнкций. СКНФ.
  b) ДНФ. Не СКНФ, дизъюнкция конъюнкций.
  c) Не ДНФ, конъюнкция дизъюнкций. Не СКНФ, не все аргументы присутствуют в каждой скобке, в последней скобке есть конъюнкция.
  d) Не ДНФ, есть отрицание конъюнкции и дизъюнкция внутри конъюнкции. Не СКНФ, выражение не является конъюнкцией элементарных дизъюнкций.
*/

=== *II.* Решите систему булевых уравнений через ТИ:
#block( $ quad quad quad quad quad quad quad cases(
                      (x implies overline(y)) arrow.b z  &= 1,
                      NF(x+ y)xor z &= 0,
  
                      ) $ )
/*
  1,1,0
*/
#v(1.25em)
=== *III.* Найдите Минимальную ДНФ при помощи K-Map (карта Карно):
#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon, 
  [$ C xor \(and.big_(i=0)^7 B_i implies A\) $],
  [$f(A,B,C)$ --- недоопределенная]
)
где $f(1,1,0) = DontCareCond, space f(0,1,1) = DontCareCond.$ $B_i - $ значение $B$ на наборе $i$.
/*
  nC
*/
=== *IV.* Найдите #text(font: "Libertinus Serif", style: "italic", "ANF") (полином Жегалкина):
$ f = (1001 space 1101 space 0010 space 0010) $
/*
  1 xor w xor z xor yw xor yzw xor x xor xw xor xzw xor xyw xor xyzw
*/
=== *V.* Найдите Сокращенную ДНФ при помощи метода Q-M:
#taskList("prob1", cols :2)[
  $ f_m = (0,1,2,3,6) $
  #colbreak()
  $ f(x,y,z)$
]
/*
  nx or y nz
*/

=== *VI.* Найдите Мин. ДНФ по таблице покрытия $f(x,y,z,w)$
#block[
  - Выпишите Сокращенную ДНФ.
  - Укажите ядерные импликанты (EPI).
]
#align(center)[
#table(
  columns: 8,
  rows: 5, 
  [],[*$m_4$*],[*$m_8$*],[*$m_9$*],[*$m_11$*],[*$m_12$*],[*$m_14$*],[*$m_15$*],
  [$P I_1$ = \_100],[$ checkmark $],[],[],[],[$ checkmark $ ],[],[],
  [$P I_2$ = 10\_ \_],[],[$ checkmark $],[$ checkmark $],[$ checkmark $],[],[],[],
  [$P I_3$ = 1\_ \_0],[],[$ checkmark $],[],[],[$ checkmark $],[$ checkmark $],[],
  [$P I_4$ = 1\_1\_],[],[],[],[$ checkmark $],[],[$ checkmark $],[$ checkmark $],
  )
]
/*
  (1,2,4): y nz nw + x ny + x nw + x z
  Min: y nz nw + x ny + x z
*/