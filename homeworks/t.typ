
#set text(lang: "Rus")
#set enum(numbering: "1).a)")

#align(center+horizon, text(30pt)[Дискретная Математика | ДЗ-4])
#align(center+horizon, text(25pt)[Демчуков Демид | 465737 | M3112 ])
\
#align(right+horizon,[_Эпиграф_. В тексте могут быть опечатки.])
\
#pagebreak()
#set page(
  paper: "a4",
  margin: (top: 3cm, rest: 2cm),
  header: [
    #set text(10pt)
    #smallcaps[*Домашняя работа \#4*]
    #h(0.5fr)
    *Булева Алгебра *
    #h(0.5fr)
    *Дискретная математика*
    
    #place(bottom, dy: 0.5em)[
      #line(length: 100%, stroke: 0.6pt)
    ]
  ],
)
#let NF(expr) = $overline(expr)$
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

== #underline[Problem 1.]
#h(1em) Исходное выражение: $ ((p -> q) and (r xor overline(s)) or (t and (p <-> r)) $
#h(1em) Преобразуем его, используя:
+ $a and b <=> overline(overline(a) or overline(b))$
+ $a xor b <=> overline(a)b or a overline(b) <=> ( overline(a or overline(b)) ) or ( overline(overline(a) or b) ) $ 
+ $a -> b <=> overline(a) or b$
+ $a <-> b <=> overline(a) overline(b) or a b <=> (overline(a or b)) or (overline(overline(a) or overline(b))) $
#h(1em) Будем преобразовывать выражение поэтапно:
+ $(p -> q) <=> overline(p) or q$

+ $r xor overline(s) <=> ( overline(r or s) ) or ( overline(overline(r) or overline(s)) ) $

+ $(overline(p) or q) and (( overline(r or s) ) or ( overline(overline(r) or overline(s)) )) <=> (overline((overline(overline(p) or q)) or (overline((overline(r or s)) or (overline(overline(r) or overline(s)))))) )$

+ $(p <-> r) <=> (overline(p or r)) or (overline(overline(p) or overline(r)))$

+ $t and ((overline(p or r)) or (overline(overline(p) or overline(r)))) <=> overline(overline(t) or (overline((overline(p or r)) or (overline(overline(p) or overline(r)))))) $

#h(1em) Соответственно, исходное выражение с использованием только операций $or$ и $not$ записывается как:

$ (overline((overline(overline(p) or q)) or (overline((overline(r or s)) or (overline(overline(r) or overline(s)))))) ) or (overline(overline(t) or (overline((overline(p or r)) or (overline(overline(p) or overline(r))))))) $

#h(1em) Какие выводы можно сделать: 
- Любую операцию из предложенных можно выразить используя только $or$ и $not$.
- Более того, наше выражением можно свести к одной единственной операции - стрелке Пирса (она же NOR), записываемой как $arrow.b$. Это выполнимо, так как операция NOR объединяет наши функции $or$ и $not$, например: $X arrow.b X <=> not X, (X arrow.b Y) arrow.b (X arrow.b Y).$
- $r xor overline(s) <=> r <-> s.$ Это можно заметить из раскрытия операций в пунктах 2 и 4. 

#pagebreak()

== #underline[Problem 2.]
#h(1em)Рассмотрим, какие номера функций тождественно равны функции: 
$ f = NA SC ND + SA SD + NA SB NC + NA NC SD $

#h(1em) Для этого, воспользуемся следующим свойством: функции тождественно равны когда их СДНФ/СКНФ равны. Данное утверждение верно так как СДНФ/СКНФ являются каноническим (единственным) видом функции, соответственно у эквивалентных функций они должны совпадать. Найдем СДНФ, домножив каждый из термов на дизъюнкции недостоющих аргументов и их инверсий. Тогда для функции из условия, СДНФ будет:
$ NA SC ND (SB + NB) + SA SD (SB + NB)(SC + NC)  + NA SB NC (SD + ND) + NA NC SD (SB + NB)  \ <=> NA SB SC ND + NA NB SC ND + SA SB SC SD + SA NB SC SD + SA SB NC SD  + \ + SA NB NC SD + NA SB NC SD + NA SB NC ND + NA SB NC SD + NA NB NC SD 
\ <=> NA NB NC  SD + NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD $
Или же, если записывать минтермами: $f(A,B,C,D) = (1,2,4,5,6,9,11,13,15).$ \
#h(1em) Рассмотрим остальные функции:

+ $f = SA SD + NC SD + NA SB ND + NA SC ND.$ СДНФ:
  $ SA SD  (SB + NB)(SC + NC) + NC SD  (SA + NA)(SB + NB) + NA SB ND (SC + NC) + NA SC ND (SB + NB) 
  \ <=> SA SB SC SD + SA SB NC SD +  SA NB SC SD + SA NB NC SD + SA SB NC SD + SA NB NC SD + \ + NA SB NC SD + NA NB NC SD + NA SB SC ND + NA SB NC ND + NA SB SC ND + NA NB SC ND
  \ <=> NA NB NC SD + NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD 
  $ 
  СДНФ cовпадают, следовательно функции *тождественно равны*

+ $f = NA NB SC ND + NA SB  ND + NA NC SD + NC SD + SA SC SD$. СДНФ: 
  $ NA NB SC ND + NA SB ND (SC + NC) + NA NC SD (SB + NB) + NC SD (SA +NA)(SB+NB) + SA SC SD (SB + NB) 
  \ <=> NA NB SC ND + NA SB SC ND + NA SB NC ND + NA SB NC SD + NA NB NC SD + \ + SA SB NC SD + SA NB NC SD + NA SB NC SD + NA NB NC SD + SA SB SC SD + SA NB SC SD
  \ <=> NA NB NC SD + NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD 
  $
  СДНФ cовпадают, следовательно функции *тождественно равны*

+ $f = NA SC ND + SA SD + NA SB NC + NA NC ND$
  $ NA SC ND (SB + NB) + SA SD (SB + NB )(SC + NC) + NA SB NC (SD + ND) + NA NC ND (SB + NB ) 
  \ <=> NA SB SC ND + NA NB SC ND + SA SB SC SD + SA SB NC SD + SA NB SC SD + \ + SA NB NC SD + NA SB NC SD + NA SB NC ND + NA SB NC ND + NA ND NC ND
  \ <=> NA ND NC ND +  NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD 
  $
  СДНФ не совпадают, следовательно функции *не тождественно равны* #v(1fr)

+ $f = SA SD + NC ND + NA NB SD + NA NC SD + NA NB SC ND$
  $ SA SD (SB + NB)(SC + NC) + NC ND (SA + NA)(SB + NB) + NA NB SD (SC + NC) + NA NC SD (SB + NB) + NA NB SC ND 
  \ <=> SA SB SC SD + SA SB NC SD + SA NB SC SD + SA NB NC SD + SA SB NC ND + SA NB NC ND + NA SB NC ND + \ + NA NB NC ND + NA NB SC SD + NA NB NC SD + NA SB NC SD + NA NB NC SD + NA NB SC ND
  \ <=> NA NB NC ND + NA NB NC SD + NA NB SC ND + NA NB SC SD + NA SB NC ND + NA SB NC SD + \ + SA NB NC ND + SA NB NC SD + SA NB SC SD + SA SB NC ND + SA SB NC SD + SA SB SC SD  
  $
  СДНФ не совпадают, следовательно функции *не тождественно равны*
+ $f = NC SD + NA SC ND + SA SC SD + NA NC SD + NA SB NC$
  $ NC SD (SA + NA)(SB + NB) + NA SC ND (SB + NB) + SA SC SD (SB + NB) + NA NC SD (SB + NB) + NA SB NC (SD + ND) 
  \ <=> SA SB NC SD + SA NB NC SD + NA SB NC SD + NA NB NC SD + NA SB SC ND + NA NB SC ND + \ + SA SB SC SD + SA NB SC SD +  NA SB NC SD +  NA NB NC SD + NA SB NC SD + NA SB NC ND
  \ <=> NA NB NC SD + NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD 
  $
  СДНФ cовпадают, следовательно функции *тождественно равны*
+ $f = NA SC ND + SA SD + NA SB NC + NA NC SD + NB NC SD + SA SB SC SD$
  $ NA SC ND (SB + NB) + SA SD (SB + NB)(SC + NC) + NA SB NC (SD + ND) + \ + NA NC SD (SB + NB) + NB NC SD (SA +NA) + SA SB SC SD 
  \ <=> NA SB SC ND + NA NB SC ND + SA SB SC SD + SA SB NC SD + SA NB SC SD + SA NB NC SD + NA SB NC SD + \ + NA SB NC ND + NA SB NC SD + NA NB NC SD + SA NB NC SD + NA NB NC SD + SA SB SC SD    
  \ <=> NA NB NC SD + NA NB SC ND + NA SB NC ND +NA SB NC SD  + NA SB SC ND + SA NB NC SD + SA NB SC SD + SA SB NC SD +  SA SB SC SD 
  $
  СДНФ cовпадают, следовательно функции *тождественно равны*
Получаем, что с нашей исходной функцией тождественно равны функции под номерами: *1,2,5,6*.
#pagebreak()
== #underline[Problem 3.]
#h(1em) Найдем минимальную КНФ предложенных функций:

+ $f = NB NC + SA ND + SA NC + NB ND$. Воспользуемся алгебраическим методом чтобы преобразовать в КНФ: 
  $ NB NC + NB ND  + SA NC  + SA ND
  \ <=>  NB (NC + ND) + SA ( NC + ND) 
  \ <=>  (NC + ND)(SA + NB) $
  Число аргументов: 4 \
  Число инверсий: 3
+ $f = SA SB + NC + SB ND$. Воспользуемся алгебраическим методом чтобы преобразовать в КНФ: 
  $ SA SB + SB ND + NC 
  \ <=> SB (SA + ND) + NC
  \ <=> (SB + NC)( SA + NC + ND)
  $
  Число аргументов: 5 \
  Число инверсий: 3

+ $f = SA ND + SC + NB ND$. Воспользуемся алгебраическим методом чтобы преобразовать в КНФ: 
  $ SA ND + NB ND + SC 
  \ <=> ND (SA + NB) + SC
  \ <=> (SC + ND)( SA + NB + SC)
  $
  Число аргументов: 5 \
  Число инверсий: 3
  
+ $f = SB NC + SA NB SD$. Нам дана минимальная ДНФ. Для доказательства данного утверждения построем диаграмму Вейча: 
  
  \
  
  #align(center)[
    #import "@preview/cetz:0.3.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)

      
      rect((-0.15,2.1),(0.9,3.9), stroke: yellow,radius: 15%)
      line((-0.1,2),(-0.1,4),stroke:(paint: white,thickness: 3.9pt ))
      rect((3.1,2.1),(4.15,3.9), stroke: yellow, radius: 15%)
      line((4.1,2),(4.1,4),stroke: (paint: white,thickness: 3.9pt ) )
      rect((0.1,1.1),(1.9,1.9), stroke: red,radius:15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
    
  \

  По диаграмме получаем, что минимальная ДНФ - $SB NC + SA NB SD$.
  
  Далее, инвертируем нашу функцию. Получим: 
  $ overline(SB NC + SA NB SD) <=> (NB + SC) and (NA + SB + ND) <=> NA NB + NB ND + NA SC + SB SC + SC ND $
  Минимизируем инвертированную функцию при помощи диаграммы Вейтча:
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)

      
      rect(( 1.1,2.1),(2.9,3.9), stroke: yellow,radius: 15%)
      
      rect((0.1,0.1),(3.9,0.9), stroke: green,radius: 15%)
      
      rect((2.1,0.2),(3.8,1.9), stroke: red,radius: 15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]

  Получили минимальную ДНФ инвертированной функции: $ SB SC + NA NB + NB ND $
  Инвертируем ее для получения КНФ:
  $ (NB + NC)(SA + SB)(SB + SD) $
  Число аргументов: 6 \
  Число инверсий: 2
+ $f = SA SB + SA SC + NA NB NC + SB NC ND $. Нам дана одна из минимальных ДНФ. Для доказательства данного утверждения построем диаграмму Вейча: 
  
  \
  
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      rect((-0.15,3.1),(0.9,3.9), stroke: yellow,radius: 15%)
      line((-0.1,2),(-0.1,4),stroke:(paint: white,thickness: 3.9pt ))
      rect((3.1,3.1),(4.15,3.9), stroke: yellow, radius: 15%)
      line((4.1,2),(4.1,4),stroke: (paint: white,thickness: 3.9pt ) )
      rect((1.1,0.1),(1.9,3.9), stroke: red,radius:15%)
      rect((0.1,2.15),(1.8,3.85), stroke: green,radius:15%)
      rect((3.1,0.1),(3.9,1.9), stroke: blue,radius:15%)

      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
    
  \

  По диаграмме получаем, что минимальная ДНФ - $SA SB + SA SC + NA NB NC + SB NC ND$.
  
  Далее, инвертируем нашу функцию. Получим: 
  $ overline(SA SB + SA SC + NA NB NC + SB NC ND) <=> (NA + NB)(NA + NC)(A+B+C)(NB+C+D) \ 
  <=> NA SB SC + NA SB SD + NA NB SC +NA SC + NA SC SD + SA NB  NC $
  Минимизируем инвертированную функцию при помощи диаграммы Вейтча:
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      

      
      rect(( 2.1,0.1),(2.9,3.9), stroke: yellow,radius: 15%)
      
      rect((0.1,0.1),(0.9,0.9), stroke: green,radius: 15%)
      
      rect((2.2,2.1),(3.8,2.9), stroke: red,radius: 15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]

  Получили минимальную ДНФ инвертированной функции: $ NA SC + NA SB SD + SA NB NC $
  Инвертируем ее для получения КНФ:
  $ (SA + NC)(SA + NB + ND)(NA + SB + SC) $
  Число аргументов: 8 \
  Число инверсий: 4
  

#pagebreak()
== #underline[Problem 4.]
#h(1em) Распределим указанные функции по 4м категориям:
#set enum(numbering: "a)")

+ ДНФ
+ СДНФ
+ КНФ
+ СКНФ

#set enum(numbering: "1)")

+ $f(A,B) = NA NB + SA NB.$ 
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из дизъюнкции простых конъюнкций, соответственно это _как минимум ДНФ_.
  - Каждая простая конъюнкция из записи - минтерм функции (содержит все переменные в прямом или инвертированном виде),соответственно это *СДНФ*. 
  - Представленные минтермы: $m_0 = NA NB (00), m_2 = SA NB (10).$
+ $f(A,B,C) = SA SB + SA SC + SB SC.$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из дизъюнкции простых конъюнкций, соответственно это _как минимум *ДНФ*_.
  - Просты конъюнкции не содержат всех аргументов функции в своей записи, соответственно, не являются минтермами. А значит эта форма не может быть СДНФ.
+ $f(A,B,C) = (SA + SB + SC)(NA + SB + NC)(SA + NA +SC).$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из конъюнкции простых дизъюнкций, соответственно это _как минимум *КНФ*_.
  - Просты дизъюнкцит не содержат всех аргументов функции в своей записи ($SA + NA + SC$), соответственно, не являются макстермами. А значит эта форма не может быть СКНФ.
+ $f(A,B,C,D) = (NA + SB + NC + SD)(NB + SC +SD)(SA + NC +SD).$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из конъюнкции простых дизъюнкций, соответственно это _как минимум *КНФ*_.
  - Просты дизъюнкцит не содержат всех аргументов функции в своей записи ($SA + NC + SD$), соответственно, не являются макстермами. А значит эта форма не может быть СКНФ.
+ $f(A,B,C,D) = NA SB SC + NB SC SD + NA SC SD + NA SB SD.$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из дизъюнкции простых конъюнкций, соответственно это _как минимум *ДНФ*_.
  - Просты конъюнкции не содержат всех аргументов функции в своей записи, соответственно, не являются минтермами. А значит эта форма не может быть СДНФ.
+ $f(A,B,C) = NA NB SC + NA SB NC + NA NB NC.$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма состоит из дизъюнкции простых конъюнкций, соответственно это _как минимум ДНФ_.
  - Каждая простая конъюнкция из записи - минтерм функции (содержит все переменные в прямом или инвертированном виде),соответственно это *СДНФ*. 
  - Представленные минтермы: $m_0 = NA  NB NC (000),m_1 = NA NB SC (001), m_2 = NA SB NC (010).$
+ $f(A,B,C,D) = (SA + NB + SC)(SA + SB + SC)(SA + overline(B + C)).$
  - Это нормальная форма, ведь в записи использованы только функции булевого базиса.
  - Форма имеет не простую дизъюнкцию/конъюнкцию ($overline(B+C)$), сооответственно это *не ДНФ* и *не КНФ*.
#pagebreak()
== #underline[Problem 5.]
#h(1em) Разложим функцию $f = SA SC + ND$ по всем аргументам:
$ bold(A): SA (1 SC + ND) + NA (overline(1)SC + ND) <=> SA SC + SA ND + NA ND 
  \
  bold(C): SC (SA 1 + SA ND + NA ND) + NC ( SA overline(1) + SA ND + NA ND) <=> SA SC + SA SC ND + NA SC ND + SA NC ND + NA NC ND
  \
  bold(D): SD (SA SC + SA SC overline(1) + NA SC overline(1) + SA NC  overline(1) + NA NC overline(1) ) + ND (SA SC + SA SC 1 + NA SC 1 + SA NC  1+ NA NC 1  ) 
  \ <=> SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND
  \
  bold(B): SB (SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND) + NB (SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND) 
  \ <=> SA SB SC SD  + SA SB SC ND + SA SB NC ND  + NA SB SC ND + NA SB NC ND + \ + SA NB SC SD  + SA NB SC ND +SA NB NC ND  + NA NB SC ND + NA NB NC ND
$
Рассмотрим разложения по:

+ $SA , SC , SD:$ 
  $ bold(A): SA (1 SC + ND) + NA (overline(1)SC + ND) <=> SA SC + SA ND + NA ND 
  \
  bold(C): SC (SA 1 + SA ND + NA ND) + NC ( SA overline(1) + SA ND + NA ND) <=> SA SC + SA SC ND + NA SC ND + SA NC ND + NA NC ND
  \
  bold(D): SD (SA SC + SA SC overline(1) + NA SC overline(1) + SA NC  overline(1) + NA NC overline(1) ) + ND (SA SC + SA SC 1 + NA SC 1 + SA NC  1+ NA NC 1  ) 
  \ <=> SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND $  
  #h(1em) Так как наша функция от 4х аргументов, а в каждом нашем простом конъюнкте представлено всего 3 аргумента, *минтермов* среди них *нет*.
  
+ $SA ,SB, SC , SD.$
  $ bold(A): SA (1 SC + ND) + NA (overline(1)SC + ND) <=> SA SC + SA ND + NA ND 
  \
  bold(C): SC (SA 1 + SA ND + NA ND) + NC ( SA overline(1) + SA ND + NA ND) <=> SA SC + SA SC ND + NA SC ND + SA NC ND + NA NC ND
  \
  bold(D): SD (SA SC + SA SC overline(1) + NA SC overline(1) + SA NC  overline(1) + NA NC overline(1) ) + ND (SA SC + SA SC 1 + NA SC 1 + SA NC  1+ NA NC 1  ) 
  \ <=> SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND
  \
  bold(B): SB (SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND) + NB (SA SC SD  + SA SC ND +SA NC ND  + NA SC ND + NA NC ND) 
  \ <=> SA SB SC SD  + SA SB SC ND + SA SB NC ND  + NA SB SC ND + NA SB NC ND + \ + SA NB SC SD  + SA NB SC ND +SA NB NC ND  + NA NB SC ND + NA NB NC ND
  $
  
  #h(1em)Так как наша функция от 4х аргументов, и в каждом из простых конъюнктов присутствуют все 4 аргумента в прямом или инвертированном виде,  каждый конъюнкт в полученной форме - минтерм.
  Соответственно, имеем *10 минтермов* #v(1fr)
+ $SA ,SB, SC , SD, SE, SF.$ Разложим функцию по аргументам $SE, SF:$
  $ bold(E): SE (SA SB SC SD  + SA SB SC ND + SA SB NC ND  + NA SB SC ND + NA SB NC ND + \ + SA NB SC SD  + SA NB SC ND +SA NB NC ND  + NA NB SC ND + NA NB NC ND) + \ + NE (SA SB SC SD  + SA SB SC ND + SA SB NC ND  + NA SB SC ND + NA SB NC ND + \ + SA NB SC SD  + SA NB SC ND +SA NB NC ND  + NA NB SC ND + NA NB NC ND) 
  \ <=>  SA SB SC SD SE + SA SB SC ND SE + SA SB NC ND SE  + NA SB SC ND SE + NA SB NC ND SE + SA NB SC SD SE  + SA NB SC ND SE + \ + SA NB NC ND SE  + NA NB SC ND SE + NA NB NC ND SE + SA SB SC SD NE + SA SB SC ND NE + SA SB NC ND NE +  NA SB SC ND NE + \ + NA SB NC ND NE + SA NB SC SD NE  + SA NB SC ND NE +SA NB NC ND NE + NA NB SC ND NE + NA NB NC ND NE
  $ 
  $ 
  bold(F): SF ( SA SB SC SD SE + SA SB SC ND SE + SA SB NC ND SE  + NA SB SC ND SE + NA SB NC ND SE + SA NB SC SD SE  + SA NB SC ND SE + \ + SA NB NC ND SE  + NA NB SC ND SE + NA NB NC ND SE + SA SB SC SD NE + SA SB SC ND NE + SA SB NC ND NE +  NA SB SC ND NE + \ + NA SB NC ND NE + SA NB SC SD NE  + SA NB SC ND NE +SA NB NC ND NE + NA NB SC ND NE + NA NB NC ND NE) + \ + NF (SA SB SC SD SE + SA SB SC ND SE + SA SB NC ND SE  + NA SB SC ND SE + NA SB NC ND SE + SA NB SC SD SE  + SA NB SC ND SE + \ + SA NB NC ND SE  + NA NB SC ND SE + NA NB NC ND SE + SA SB SC SD NE + SA SB SC ND NE + SA SB NC ND NE +  NA SB SC ND NE + \ + NA SB NC ND NE + SA NB SC SD NE  + SA NB SC ND NE +SA NB NC ND NE + NA NB SC ND NE + NA NB NC ND NE) 
  \ <=> SA SB SC SD SE SF + SA SB SC ND SE SF + SA SB NC ND SE SF + NA SB SC ND SE SF + NA SB NC ND SE SF + SA NB SC SD SE SF + \ +  SA NB SC ND SE SF  + SA NB NC ND SE SF + NA NB SC ND SE SF + NA NB NC ND SE SF + SA SB SC SD NE SF + SA SB SC ND NE SF + \ + SA SB NC ND NE SF +  NA SB SC ND NE SF + NA SB NC ND NE SF + SA NB SC SD NE SF + SA NB SC ND NE SF +SA NB NC ND NE SF + \ + NA NB SC ND NE SF + NA NB NC ND NE SF  +  SA SB SC SD SE NF + SA SB SC ND SE NF+ SA SB NC ND SE NF + NA SB SC ND SE NF + \ + NA SB NC ND SE NF + SA NB SC SD SE NF + SA NB SC ND SE NF  + SA NB NC ND SE NF + NA NB SC ND SE NF + NA NB NC ND SE NF + \ + SA SB SC SD NE NF + SA SB SC ND NE NF + SA SB NC ND NE NF +  NA SB SC ND NE NF  + NA SB NC ND NE NF + SA NB SC SD NE NF + \ + SA NB SC ND NE NF +SA NB NC ND NE NF + NA NB SC ND NE NF+ NA NB NC ND NE NF
  $ 
  #h(1em) Так как наша функция дополнена 2 новыми аргументами, теперь она от 6 аргументов, и в каждом из простых конъюнктов присутствуют все 6 аргументов в прямом или инвертированном виде $=>$  каждый конъюнкт в полученной форме - минтерм.
  Соответственно, имеем *40 минтермов*, так как каждое разложение увеличило количество конъюнктов в два раза.

  #h(1em) При разложении функции $f = 1$, все $2^n$ наборов будут являться минтермами, ведь все будут принимать значение $1$. Соответственно, мы будем иметь $2^n$ минтермов, где $n$-число аргументов. Получается, каждое разложение функции по аргументу, в том числе фиктивному, увеличивает количество минтермов в два раза.  
#pagebreak()
== #underline[Problem 6.]

#h(1em) Перечислим импликанты функций:
1. $f(A,B,C) = (2,4,6,7).$
#columns(2,gutter: -8em)[
  #align(left)[
    #table(
      columns: 5,
      rows: 17,
      inset: 1em,
      table.header([\\],[$m_7$],[$m_6$], [$m_4$],[$m_2$]),
      $phi_0$, c0,c0,c0,c0,
      $phi_1$, c0,c0,c0,c1,
      $phi_2$, c0,c0,c1,c0,
      $phi_3$, c0,c0,c1,c1,
      $phi_4$, c0,c1,c0,c0,
      $phi_5$, c0,c1,c0,c1,
      $phi_6$, c0,c1,c1,c0,
      $phi_7$, c0,c1,c1,c1,
      $phi_8$, c1,c0,c0,c0,
      $phi_9$, c1,c0,c0,c1,
      $phi_10$,c1,c0,c1,c0,
      $phi_11$,c1,c0,c1,c1,
      $phi_12$,c1,c1,c0,c0,
      $phi_13$,c1,c1,c0,c1,
      $phi_14$,c1,c1,c1,c0,
      $phi_15$,c1,c1,c1,c1,
    )
  ] #colbreak()
    \
    \
    \
    \= $0$
    \
    \
    \= $NA SB NC$
    \
    \
    \= $SA NB NC $
    \
    \
    \= $NA SB NC + SA NB NC  $
    \
    \
    \= $SA SB NC$
    \
    \
    \= $SA SB NC + NA SB NC = SB NC$
    \
    \
    \= $SA SB NC + SA NB NC = SA NC$
    \
    \
    \= $SA SB NC + NA SB NC + SA NB NC = SB NC + SA NC $
    \
    \
    \= $SA SB SC$
    \
    \
    \= $SA SB SC + NA SB NC$
    \
    \
    \= $SA SB SC + SA NB NC$
    \
    \
    \= $SA SB SC + NA SB NC + SA NB NC$
    \
    \
    \= $SA SB SC + SA SB NC = SA SB $
    \
    \
    \= $SA SB SC + SA SB NC + NA SB NC = SA SB + SB NC$
    \
    \
    \= $SA SB SC + SA SB NC + SA NB NC = SA SB + SA NC$
    \
    \
    \= $SA SB SC + SA SB NC + SA NB NC + NA SB NC = SA SB + SB NC + SA NC $
] 
  #h(1em) Мы получили все импликанты. Разделим их на простые и составные:
  - Простые: $SA SB, SB NC, SA NC.$
  - Составные: $ NA SB NC, SA NB NC,NA SB NC + SA NB NC, SA SB NC, SB NC + SA NC,  SA SB SC, SA SB SC + NA SB NC,  SA SB SC + SA NB NC, \ SA SB SC + NA SB NC + SA NB NC, SA SB + SB NC, SA SB + SA NC, SA SB + SB NC + SA NC. $
  #pagebreak()

2. $f(A,B,C) = SA SB + NA NB$
#columns(2,gutter: -8em)[
  #align(left)[
    #table(
      columns: 5,
      rows: 17,
      inset: 1em,
       table.header([\\],[$m_7$],[$m_6$], [$m_1$],[$m_0$]),
      $phi_0$, c0,c0,c0,c0,
      $phi_1$, c0,c0,c0,c1,
      $phi_2$, c0,c0,c1,c0,
      $phi_3$, c0,c0,c1,c1,
      $phi_4$, c0,c1,c0,c0,
      $phi_5$, c0,c1,c0,c1,
      $phi_6$, c0,c1,c1,c0,
      $phi_7$, c0,c1,c1,c1,
      $phi_8$, c1,c0,c0,c0,
      $phi_9$, c1,c0,c0,c1,
      $phi_10$,c1,c0,c1,c0,
      $phi_11$,c1,c0,c1,c1,
      $phi_12$,c1,c1,c0,c0,
      $phi_13$,c1,c1,c0,c1,
      $phi_14$,c1,c1,c1,c0,
      $phi_15$,c1,c1,c1,c1,
    )
  ] #colbreak()
    \
    \
    \
    \= $0 $
    \
    \
    \= $NA NB NC$
    \
    \
    \= $NA NB SC$
    \
    \
    \= $NA NB NC + NA NB SC = NA NB $
    \
    \
    \= $SA SB NC$
    \
    \
    \= $SA SB NC + NA NB NC$
    \
    \
    \= $SA SB NC + NA NB SC$
    \
    \
    \= $SA SB NC + NA NB NC + NA NB SC = NA NB + SA SB NC $
    \
    \
    \= $SA SB SC$
    \
    \
    \= $SA SB SC + NA NB NC $
    \
    \
    \= $SA SB SC +  NA NB SC $
    \
    \
    \= $SA SB SC  + NA NB NC + NA NB SC = NA NB + SA SB SC$
    \
    \
    \= $SA SB SC + SA SB NC = SA SB $
    \
    \
    \= $SA SB SC + SA SB NC + NA NB NC = SA SB + NA NB NC $
    \
    \
    \= $SA SB SC + SA SB NC + NA NB SC = SA SB + NA NB SC$
    \
    \
    \= $SA SB SC + SA SB NC + NA NB NC  + NA NB SC = SA SB + NA NB $
] 
  #h(1em) Мы получили все импликанты. Разделим их на простые и составные:
  - Простые: $SA SB, NA NB.$
  - Составные: $ NA NB NC, NA NB SC, SA SB NC, SA SB NC + NA NB NC, SA SB NC + NA NB SC, NA NB + SA SB NC, SA SB SC, SA SB SC + NA NB NC, \ SA SB SC +  NA NB SC, NA NB + SA SB SC, SA SB + NA NB NC, SA SB + NA NB SC, SA SB + NA NB. $
  #pagebreak()
3. $f(A,B) = 1.$
#columns(2,gutter: -8em)[
  #align(left)[
    #table(
      columns: 5,
      rows: 17,
      inset: 1em,
       table.header([\\],[$m_3$],[$m_2$], [$m_1$],[$m_0$]),
      $phi_0$, c0,c0,c0,c0,
      $phi_1$, c0,c0,c0,c1,
      $phi_2$, c0,c0,c1,c0,
      $phi_3$, c0,c0,c1,c1,
      $phi_4$, c0,c1,c0,c0,
      $phi_5$, c0,c1,c0,c1,
      $phi_6$, c0,c1,c1,c0,
      $phi_7$, c0,c1,c1,c1,
      $phi_8$, c1,c0,c0,c0,
      $phi_9$, c1,c0,c0,c1,
      $phi_10$,c1,c0,c1,c0,
      $phi_11$,c1,c0,c1,c1,
      $phi_12$,c1,c1,c0,c0,
      $phi_13$,c1,c1,c0,c1,
      $phi_14$,c1,c1,c1,c0,
      $phi_15$,c1,c1,c1,c1,
    )
  ] #colbreak()
    \
    \
    \
    \= $0$
    \
    \
    \= $NA NB$
    \
    \
    \= $NA SB$
    \
    \
    \= $NA NB + NA SB = NA$
    \
    \
    \= $SA NB$
    \
    \
    \= $SA NB + NA NB = NB$
    \
    \
    \= $SA NB + NA SB$
    \
    \
    \= $SA NB + NA NB + NA SB = NA + NB$
    \
    \
    \= $SA SB$
    \
    \
    \= $SA SB + NA NB$
    \
    \
    \= $SA SB + NA SB = SB$
    \
    \
    \= $SA SB + NA NB + NA SB = NA + SB$
    \
    \
    \= $SA SB + SA NB = SA$
    \
    \
    \= $SA SB + SA NB + NA NB = SA + NB $
    \
    \
    \= $SA SB + SA NB + NA SB = SA + SB $
    \
    \
    \= $SA SB + SA NB + NA SB + NA NB = c1 $
] 
  #h(1em) Мы получили все импликанты. Разделим их на простые и составные:
  - Простые: $c1$
  - Составные: 
  $ NA NB, NA SB, NA, SA NB, NB, SA NB + NA SB, NA + NB, SA SB, SA SB + NA NB, SB, NA + SB, SA, SA + NB, SA + SB. $


#pagebreak()
== #underline[Problem 7.]
#h(1em) Дана функция: $f = (0,1,3,5,7,9,10,11,12,13,14,15).$ Определим какие из предложенных конъюнкций являются простыми импликантами этой функции: 

+ $SA SB.$ Попробуем убрать $SA$. Тогда $SB$ покрывает минтермы: $(4,5,6,7,12,13,14,15).$ Среди них есть $m_4$ и $m_6$, которых нет в исходной функции $=>$ $A$ убрать нельзя. Попробуем убрать $B$. Тогда $A$ покрывает минтермы: (8,9,10,11,12,13,14,15). Среди них есть $m_8,$ которого нет в исходной функции $=>$ убрать $B$ также нельзя. Соответственно, $SA SB$ - *простой* импликант.

+ $SB SD.$ Попробуем убрать $B$. Тогда $D$ покрывает минтермы: $(1,3,5,7,9,11,13,15).$ Среди них нет таких, которые не были бы в $f => D$ - импликант, и $SB SD$ можно сократить до $D.$ Соответственно, $SB SD$ - *не простой* импликант. 

+ $SA SC.$ Попробуем убрать $A$. Тогда $C$ покрывает минтермы: $(2,3,6,7,10,11,14,15).$ Среди них есть $m_2$ и $m_6$, которых нет в исходной функции $=>$ $A$ убрать нельзя. Попробуем убрать $C$. Тогда $A$ покрывает минтермы: (8,9,10,11,12,13,14,15). Среди них есть $m_8,$ которого нет в исходной функции $=>$ убрать $C$ также нельзя. Соответственно, $SA SC$ - *простой* импликант.

+ $NA NB NC.$ Попробуем убрать $NA$. Тогда $NB NC$ покрывает минтермы: $(0,1,8,9).$ Среди них есть $m_8,$ которого нет в исходной функции $=>$ нельзя убрать $NA$. Попробуем убрать $NB$. Тогда $NA NC$ покрывает минтермы: $(0,1,4,5).$ Среди них есть $m_4,$ которого нет в исходной функции $=>$ нельзя убрать $NB$. Попробуем убрать $NC$. Тогда $NA NB$ покрывает минтермы: $(0,1,2,3).$ Среди них есть $m_2,$ которого нет в исходной функции $=>$ нельзя убрать $NC$.  Соответственно, $NA NB NC$ -* простой* импликант.

+ $SA SD.$ Попробуем убрать $A$. Тогда $D$ покрывает минтермы: $(1,3,5,7,9,11,13,15).$ Среди них нет таких, которые не были бы в $f => D$ - импликант, и $SA SD$ можно сократить до $D.$ Соответственно, $SA SD$ - *не простой* импликант. 

+  $SA NB SC.$ Попробуем убрать $NB$. Тогда $SA SC$ покрывает минтермы: $(10,11,14,15).$ Среди них нет таких, которые не были бы в $f => SA SC$ - импликант, и $SA  NB SC$ можно сократить до $SA SC.$ Соответственно, $SA NB SC$ - *не простой* импликант. 

#pagebreak()

== #underline[Problem 8.]
#h(1em) Проверим, какие аргументы в предложенных функциях являются существенными, а какие - фиктивными.
+ $(0011 space 1100).$ Рассмотрим каждый аргумент:
  - $x_1.$ Будем сравнивать 4-ки чисел: 0011 и 1100. Они различны, соотвественно $x_1$ - существенная.
  - $x_2.$ Будем сравнивать 2-ки чисел: 00 и 11, 11 и 00. Они различны, соотвественно $x_2$ - существенная.
  - $x_3.$ Будем сравнивать пары чисел: 0 и 0, 1 и 1, 1 и 1, 0 и 0. Они совпадают, соотвественно $x_3$ - фиктивная.
  Чтобы удалить фиктивную переменную, возьмем значение один раз из каждой пары. Получим вектор без фиктивной переменной: (0110).
  
+ $(0000 space 0101).$ Рассмотрим каждый аргумент:
  - $x_1.$ Будем сравнивать 4-ки чисел: 0000 и 0101. Они различны, соотвественно $x_1$ - существенная.
  - $x_2.$ Будем сравнивать 2-ки чисел: 00 и 00, 01 и 01. Они совпадают, соотвественно $x_2$ - фиктивная.
  - $x_3.$ Будем сравнивать пары чисел: 0 и 0, 0 и 0, 0 и 1, 0 и 1. Они различны, соотвественно $x_3$ - существенная.
  Чтобы удалить фиктивную переменную, возьмем значение один раз из каждой двойки. Получим вектор без фиктивной переменной: (0001).
+ $(1010 space 0000 space 1111 space 1010).$ Рассмотрим каждый аргумент:
  - $x_1.$ Будем сравнивать 8-ки чисел: 1010 0000 и 1111 1010. Они различны, соотвественно $x_1$ - существенная.
  - $x_2.$ Будем сравнивать 4-ки чисел: 1010 и 0000, 1111 и 1010. Они различны, соотвественно $x_2$ - существенная.
  - $x_3.$ Будем сравнивать 2-ки чисел: 10 и 10, 00 и 00, 11 и 11, 10 и 10. Они совпадают, соотвественно $x_3$ - фиктивная.
  - $x_4.$ Будем сравнивать пары чисел: 1 и 0, 1 и 0, 0 и 0, 0 и 0, 1 и 1, 1 и 1, 1 и 0, 1 и 0. Они различны, соотвественно $x_4$ - существенная.
  Чтобы удалить фиктивную переменную, возьмем значение один раз из каждой двойки. Получим вектор без фиктивной переменной: (1000 1110).

#pagebreak()

== #underline[Problem 9.]
#h(1em) Нанесем на карту Карно следующие функции:
\ 
\
#columns(2,gutter: 0em)[
  #align(center)[
      #text(size:13pt, weight: "medium")[1. $SA SB + SC ND$ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })]
  #align(center)[
      #text(size:13pt, weight: "medium")[2. $SA + NB + SC$ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
        content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })]
  #align(center)[
      #text(size:13pt, weight: "medium")[3. $SA SB SC SD + NA ND$ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        
        content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })] #colbreak()
  #align(center)[
      #text(size:13pt, weight: "medium")[4. $SA SB + SC + ND$ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        
        content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

        content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)        
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })]
  #align(center)[
      #text(size:13pt, weight: "medium")[5. $SA + ND$ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })]
  
  #align(center)[
      #text(size:13pt, weight: "medium")[6. $SA + SC $ #h(1em)]
      #import "@preview/cetz:0.4.2": *
      #canvas({
        import draw: *
        // Grid
        grid(
        (0, 0),
        (4, 4),
        stroke: 0.4pt,
        columns: 20pt,
        rows: 1fr,
        )
        
        content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
        content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
        
        content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
        content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
  
  
        
        line((-0.3, 2), (-0.3, 4))
        content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
        
        line((0, 4.3), (2, 4.3))
        content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
        
        line((1, -0.3), (3, -0.3))
        content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
        
        line((4.3, 1), (4.3, 3))
        content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
    })]
  ]
  
#pagebreak()
== #underline[Problem 10.]
#h(1em)Минимизируем функции:

1. $f(A,B,C) = (1,2,4,6,7).$
- Картой Карно (Вейча):
#align(center)[
#import "@preview/cetz:0.4.2": *
#canvas({
  import draw: *
  // Grid
  grid(
  (0, 0),
  (4, 2),
  stroke: 0.4pt,
  columns: 20pt,
  rows: 1fr,
  )
  
  content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
  content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
  content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
  content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
  
  content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
  
  

  
  rect(( 0.1,1.1),(1.9,1.9), stroke: yellow,radius: 15%)
  
  rect((0.15,0.1),(0.85,1.8), stroke: green,radius: 15%)
  
  rect((3.2,1.1),(4.1,1.9), stroke: red,radius: 15%)
  rect((-0.1,1.15),(0.75,1.85), stroke: red,radius: 15%)
  line((-0.1,1),(-0.1,2),stroke: (paint: white,thickness: 3.3pt ) )
  line((4.1,1),(4.1,2),stroke: (paint: white,thickness: 3.3pt ) )

  rect((2.1,0.1),(2.9,0.9), stroke: blue,radius: 15%)
  
  line((-0.3, 1), (-0.3, 2))
  content((-0.3, 1.5), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
  
  line((0, 2.3), (2, 2.3))
  content((1, 2.3), [$A$], anchor: "south", padding: 0.1)
  
  line((1, -0.3), (3, -0.3))
  content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
  })]
    #h(1em) Получаем: $SA SB + SB NC +SA NC + NA NB SC $ 
    
 - Методом Квайна: \
 Запишем минтермы функции: $ NA NB SC + NA SB NC + SA NB NC + SA SB NC + SA SB SC $
 Сгруппируем их по числу инверсий:
  $ NA NB SC + underline(NA SB NC) + SA NB NC + underline(SA SB NC) + SA SB SC <=> \ 
  NA NB SC + SB NC + underline(SA NB NC) + underline(SA SB NC) + SA SB SC <=> \
  NA NB SC + SB NC + SA NC + underline(SA SB NC) + underline(SA SB SC) <=> \
  NA NB SC + SB NC + SA NC + SA SB
  $ 
  Получили ту же функцию, что и при помощи карт Карно (Вейча). 
- Методом Петрика:
#align(center)[
  #table(
    columns:6,
    rows: 5,
    inset: 0.6em,
    [\\],[$m_1$],[$m_2$],[$m_4$],[$m_6$],[$m_7$],
    $K (NA NB SC)$,[X],[],[],[],[],
    $L (SB NC)$,   [],[X],[],[X],[],
    $M(SA NC)$,    [],[],[X],[X],[],
    $N(SA SB)$,    [],[],[],[X],[X],
  )
]
  Основываясь на пометках в таблице, выпишем КНФ:
  $ K L (L+M+N) M N <=> K L M N (L + M + N) <=> K L M N + K L M N + K L M N  <=> K L M N $
  Выберем произведение с наименьшим количеством переменных. Таковым является $K L M N$. Раскроем его: 
  $ NA NB SC + SB NC + SA NC + SA SB $
  Получили результат аналогичный предыдущим методам.
#pagebreak()
2. $f(A,B,C,D) =  (1,2,3,4,5,6,8,9,12,13,15) $
#h(1em) Минимизируем картой Карно (Вейча):
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)

      
      rect(( 3.1,1.1),(4.1,2.9), stroke: yellow,radius: 15%)
      line((4.1,1),(4.1,4),stroke:(paint: white,thickness: 3.9pt ))
      rect(( -0.1,1.1),(0.8,2.8), stroke: yellow,radius: 15%)
      line((-0.1,1),(-0.1,4),stroke:(paint: white,thickness: 3.9pt ))
      rect((0.1,0.1),(0.9,3.9), stroke: green,radius: 15%)
      
      rect((2.1,0.2),(2.9,1.9), stroke: red,radius: 15%)
      rect((2.1,3.1),(3.9,3.9), stroke: blue,radius: 15%)

      rect((0.2,2.1),(1.9,2.9), stroke: purple,radius: 15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем: $ SA NC + NC SD + SA SB SD + NA SB ND + NA NB SC $
3. $f (A,B,C,D) =  (5,6,7,10,11,12,13,15) $
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)

      
      rect(( 0.2,2.2),(0.8,3.9), stroke: yellow,radius: 15%)
      
      rect((0.1,2.1),(3.9,2.9), stroke: green,radius: 15%)
      
      rect((1.1,0.1),(1.9,1.9), stroke: red,radius: 15%)

      rect((2.2,2.2),(2.8,3.9), stroke: blue,radius: 15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем: $ SB SD + SA SB NC + SA NB SC + NA SB SC  $
\
#h(1em) Мы получили одинаковый результат используя все три предложенных метода. Однако стоит заметить: карты Карно (Вейтча) являются самым быстрым методом оптимизации, однако в довольно просто допустить ошибку (не заметить фигуру большей площади, неправильно расставить значения на карту). Метод Петрика же наоборот, требует больше времени, зато надежен и может найти все минимальные и тупиковые ДНФ функции. Метод Квайна вышел трудозатратным, однако необходимым для заполнения таблицы в методе Петрика.
#pagebreak()

== #underline[Problem 11.]
#h(1em) Минимизируем функции и найдем импликанты:
1. $f(A,B,C,D)=(1,2,3,5,6,7,10,11,13,14,15).$
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      
      rect((0.1,2.1),(3.9,2.9), stroke: green,radius: 15%)
      
      rect((1.1,0.1),(2.9,3.9), stroke: red,radius: 15%)

      rect((2.2,1.2),(3.8,2.8), stroke: blue,radius: 15%)


      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 3 простые импликанты: $ SC + SB SD + NA SD  $
2. $f(A,B,C,D)=(0,2,3,5,6,7,11,14).$ 
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      rect((2.1,2.1),(3.9,2.9), stroke: green,radius: 15%)
      
      rect((1.1,3.1),(2.9,3.9), stroke: red,radius: 15%)

      rect((1.1,1.1),(2.9,1.9), stroke: blue,radius: 15%)

      rect((2.1,0.1),(3.9,0.9), stroke: yellow,radius: 15%)

      rect((2.2,0.2),(2.8,3.8), stroke: (dash: "dotted", paint: black) ,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 4 простые импликанты: $ SB SC ND + NA SB SD + NB SC SD + NA NB ND   $
Также есть простая импликанта $NA SC,$ соответственно всего имеем 5.
#pagebreak()
3. $f(A,B,C,D)=(0,1,2,3,4,5,6,7,9,11,13,14,15).$
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
     
      
      rect((2.1,0.1),(3.9,3.9), stroke: green,radius: 15%)
      
      rect((1.1,2.2),(2.9,3.8), stroke: red,radius: 15%)

      rect((0.2,1.1),(3.8,2.9), stroke: blue,radius: 15%)

      

      
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 3 простые импликанты: $ SD + NA + SB SC  $
4. $f(A,B,C,D)=(6,8,9,10,15).$ 
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      
      rect((1.1,2.1),(1.9,2.9), stroke: green,radius: 15%)
      
      rect((2.1,3.1),(2.9,3.9), stroke: red,radius: 15%)

      rect((0.1,0.1),(0.9,1.9), stroke: blue,radius: 15%)

      rect((0.15,0.15),(1.85,0.85), stroke: yellow,radius: 15%)

      
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 4 простые импликанты: $ SA NB ND  + SA NB NC + SA SB SC SD + NA SB SC ND  $
#pagebreak()
5. $f(A,B,C,D)=(1,3,5,13).$ 
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      
      
      rect((3.1,2.1),(4.1,2.9), stroke: green,radius: 15%)
      line((4.1,2),(4.1,3),stroke: (paint: white,thickness: 3.3pt ) )
      rect((-0.1,2.1),(0.9,2.9), stroke: green,radius: 15%)
      line((-0.1,2),(-0.1,3),stroke: (paint: white,thickness: 3.3pt ) )

      rect((2.1,1.1),(3.9,1.9), stroke: blue,radius: 15%)


      rect((3.2,1.2),(3.8,2.8), stroke: (dash: "dotted", paint: black) ,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 2 простые импликанты: $  SB NC SD + NA NB SD $
Также есть простая импликанта $NA NC SD,$ соответственно всего имеем 3.
6. $f(A,B,C,D)=(0,2,3,4,6,7,13,15).$ 
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
    
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      rect((2.15,0.1),(2.9,3.9), stroke: green,radius: 15%)
      
      rect((2.1,3.1),(3.9,4.1), stroke: red,radius: 15%)
      line((2.1,4.1),(3.9,4.1),stroke: (paint: white,thickness: 3.3pt ) )
      rect((2.1,-0.1),(3.9,0.9), stroke: red,radius: 15%)
      line((2.1,-0.1),(3.9,-0.1),stroke: (paint: white,thickness: 3.3pt ) )
      
      rect((0.1,2.1),(1.9,2.9), stroke: blue,radius: 15%)

      

      rect((1.2,2.2),(2.8,2.8), stroke: (dash: "dotted", paint: black) ,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Получаем 3 простые импликанты: $ NA SC + NA ND + SA SB SD   $
Также есть простая импликанта $SB SC SD,$ соответственно всего имеем 4.
#pagebreak()
7. $f(A,B,C,D,E)=(7,9,10,11,12,13,14,15,18,22,23,26,27,30,31).$ 
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
    import draw: *

    // Grid
    grid(
      (0, 0),
      (8, 4),
      stroke: 0.4pt,
    )
    content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((4.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((5.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((6.5,2.5),[$1$],anchor: "center", padding: 0.2)
    content((7.5,2.5),[$1$],anchor: "center", padding: 0.2)
    
    content((6.5,3.5),[$1$],anchor: "center", padding: 0.2)

    content((5.5,1.5),[$1$],anchor: "center", padding: 0.2)
    content((4.5,1.5),[$1$],anchor: "center", padding: 0.2)

    content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
    content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)

    content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
    content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)

    rect((0.1,2.1),(7.9,2.9), stroke: green,radius: 15%)
  
    rect((1.1,1.1),(2.9,2.8), stroke: red,radius: 15%)

    rect((2.1,2.2),(3.9,3.9), stroke: yellow,radius: 15%)

    rect((4.1,1.1),(5.9,2.8), stroke: blue,radius: 15%)

    rect((6.2,2.25),(6.8,3.85), stroke: purple,radius: 15%)

    rect((2.2,2.25),(2.8,3.85), stroke: purple,radius: 15%)

    rect((1.2,1.2),(1.8,2.7), stroke: (dash: "dotted", paint: black) ,radius: 15%)

    rect((5.2,1.2),(5.8,2.7), stroke: (dash: "dotted", paint: black) ,radius: 15%)

    // Side annotations for variables
    line((0, 4.3), (2, 4.3))
    content((1, 4.3), [$A$], anchor: "south", padding: 0.2)
    line((4, 4.3), (6, 4.3))
    content((5, 4.3), [$A$], anchor: "south", padding: 0.2)
    
    line((-0.3, 2), (-0.3, 4))
    content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.2)

    line((1, -0.3), (3, -0.3))
    content((2, -0.3), [$C$], anchor: "north", padding: 0.2)
    line((5, -0.3), (7, -0.3))
    content((6, -0.3), [$C$], anchor: "north", padding: 0.2)
    
    line((8.3, 1), (8.3, 3))
    content((8.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.2)
    
    line((0, 4.9), (4, 4.9))
    content((2, 4.9), [$E$], anchor: "south", padding: 0.2)
  })
]
Получаем 5 простых импликант: $ SB SD + SC SD SE + NA SB SE + SA SD NE + NA SB SC $
Также есть простая импликанта $SA SC SD,$ соответственно всего имеем 6.
#pagebreak()
== #underline[Problem 12.]
\
#h(1em) Построим схему, эквивалентную предложенной в задании, используя только конъюнкторы и инверторы: 


#import "@preview/circuiteria:0.2.0"
  #circuiteria.circuit({
    import circuiteria: *
    import "@preview/cetz:0.3.2": draw
    
    wire.wire("Aclearwire", ((0,2.9), (2,2.9)) ,style: "zigzag", name: "p", name-pos: "start")
    element.gate-not(id:"notA-not-gate", x: 2 ,y: 1.9 , w: 2 , h: 2)
    wire.wire("notAtoUpperAnd", ((4.2,2.9), (6,2.9)))
    wire.wire("Bclearwire", ((0,1.7), (6,1.7)) ,style: "zigzag", name: "q", name-pos: "start")

    
    wire.intersection((5,2.9))
    wire.wire("AtoLowerAnd", ((5,2.9),(6,-1.8)),style: "zigzag",zigzag-ratio:0%)
    
    wire.intersection((2.5,1.7))
    
    element.gate-not(id:"notB-not-gate", x: 3 ,y: -3.9 , w: 2 , h: 2)
    
    wire.wire("BtoLowerNot", ((2.5,1.7),(3,-2.9)),style: "zigzag",zigzag-ratio:0%)
    wire.wire("notBtoLowerNot", ((5.2,-2.9), (6,-2.9)))
    
    element.gate-and(id: "UpperFirstAnd", x: 6 ,y:1.3, w: 2, h: 2)
    element.gate-and(id: "LowerFirstAnd", x: 6 ,y:-3.3, w: 2, h: 2)

    wire.wire("UpperFirstAndToSecond", ((8,2.3), (9,0.8)), style: "zigzag",zigzag-ratio:50% )
    wire.wire("Cwire", ((0,-0.2), (9,-0.2)) ,style: "zigzag",name: "r", name-pos: "start")

    element.gate-and(id: "UpperSecondAnd", x: 9 ,y: -0.7, w: 2, h: 2)
    wire.wire("UpperSecondAndToNot", ((11,0.3), (12, 0.3)),style: "zigzag")

    wire.intersection((1.5,-0.2))
    wire.wire("CtoC2", ((1.5,-0.2),(9,-5)),style: "zigzag",zigzag-ratio:0%)
    wire.wire("LowerFirstAndToSecond", ((8,-2.4),(9,-4)), style: "zigzag" )
    element.gate-and(id: "LowerSecondAndToNot", x: 9 ,y:-5.5, w: 2, h: 2)
    

    wire.wire("LowerSecondAndToNot", ((11,-4.5),(12,-4.5)),style: "zigzag", zigzag-ratio:75%)
    
    element.gate-not(id:"lowerNot", x: 12 ,y: -5.5 , w: 2 , h: 2)
    element.gate-not(id:"upperNot", x: 12 ,y: -0.7 , w: 2 , h: 2)
  
    wire.wire("UpperToAnd", ((14.2,0.3),(15,-1)),style: "zigzag", zigzag-ratio:50%)
    wire.wire("LowerToAnd", ((14.2,-4.5),(15,-2)),style: "zigzag", zigzag-ratio:50%)  


    element.gate-and(id: "finaland", x: 15, y: -2.5, w: 2, h: 2)

    wire.wire("tofinalnot",((17,-1.5),(18,-1.5)))
    element.gate-not(id:"lowerNot", x: 18 ,y: -2.5 , w: 2 , h: 2)
    wire.wire("result",((20.2,-1.5),(21.5,-1.5)))
    
    }) #v(2em)
#pagebreak()
== #underline[Problem 13.]
1. $f = (A xor B)dot (A + C)$
  #import "@preview/circuiteria:0.2.0"
  #circuiteria.circuit({
    import circuiteria: *
    import "@preview/cetz:0.3.2": draw
    
    wire.wire("Aclearwire", ((0,3), (7,3)) ,style: "zigzag", name: "A", name-pos: "start")
      
    wire.wire("Bclearwire", ((0,-3), (7,-3)) ,style: "zigzag", name: "B", name-pos: "start")
    
    wire.intersection((1.5,3))
    
    wire.intersection((1.5,-1.8))
    wire.wire("AtoNot", ((1.5,-1.8),(3.3,-1.8)),style: "direct")
    element.gate-not(id:"notA-not-gate", x: 3.3 ,y: -2.8 , w: 2 , h: 2)
    wire.wire("notB", ((5.5,-1.8), (7,-1.8)))
    
    
    wire.intersection((2,-3))
    wire.wire("BtoNot", ((2,-3),(3.3,1.8)),style: "zigzag",zigzag-ratio:0%)
    element.gate-not(id:"notB-not-gate", x: 3.3 ,y: 0.8 , w: 2 , h: 2)
    wire.wire("notB", ((5.5,1.8), (7,1.8)))
    
    element.gate-and(id: "a-and-notb-and-gate", x: 7 ,y:1.4, w: 2, h: 2)
    element.gate-and(id: "nota-and-b-and-gate", x: 7 ,y:-3.4, w: 2, h: 2)

    wire.wire("Cwire", ((0,-6), (7.3,-6)) ,style: "zigzag",name: "C", name-pos: "start")
    wire.wire("AtoC", ((1.5,3),(7.3,-5)),style: "zigzag",zigzag-ratio:0%)
    element.gate-or(id: "a-or-c-or-gate", x: 7 ,y:-6.5, w: 2, h: 2)

    wire.wire("nAandB", ((9,2.4), (11.3,0.8)), style: "zigzag" )
    wire.wire("AandnB", ((9,-2.4),(11.3,-0.2)), style: "zigzag" )
    element.gate-or(id: "xor", x: 11 ,y: -0.7, w: 2, h: 2)

    wire.wire("AxorB", ((13,0.3), (17,-1.5)),style: "zigzag")
    wire.wire("AorC", ((9,-5.5),(17,-2.5)),style: "zigzag", zigzag-ratio:75%)
    element.gate-and(id: "finaland", x: 17, y: -3, w: 2, h: 2)

    wire.wire("result",((19,-2),(21,-2)))
    
    }) #v(2em)


\
\
\
\
\
2. $f = (A dot B) + (NA -> B)$
  #import "@preview/circuiteria:0.2.0"
  #circuiteria.circuit({
    import circuiteria: *
    import "@preview/cetz:0.3.2": draw
    wire.wire("Aclearwire", ((0,3), (7.5,3)) ,style: "zigzag", name: "A", name-pos: "start")
      
    wire.wire("Bclearwire", ((0,2), (7.5,2)) ,style: "zigzag", name: "B", name-pos: "start")
    
    wire.wire("AtoImplB", ((2,3),(3,-1)) ,style: "zigzag", zigzag-ratio:0%)
    wire.wire("AtoImplB2", ((4.7,-1),(5.2,-1)) ,style: "zigzag", zigzag-ratio:0%)
    wire.wire("AtoImplB", ((6.9,-1),(7.8,-1)) ,style: "zigzag", zigzag-ratio:0%)
    wire.wire("BtoAndA", ((1,2),(7.8,-2)) ,style: "zigzag", zigzag-ratio:0%)
    wire.intersection((2,3))
    wire.intersection((1,2))

    element.gate-not(id: "a-and-b-and-gate", x: 3 ,y: -1.75, w: 1.5, h: 1.5)
    element.gate-not(id: "a-and-b-and-gate", x: 5.2 ,y: -1.75, w: 1.5, h: 1.5)
    element.gate-and(id: "a-and-b-and-gate", x: 7.5 ,y: 1.5, w: 2, h: 2)
    element.gate-or(id: "a-and-b-and-gate", x: 7.5 ,y: -2.5, w: 2, h: 2)
    
    wire.wire("AandBtoOr",((9.5,2.5),(11.3,1)),style: "zigzag",zigzag-ratio:50%)
    wire.wire("AImplBtoOr",((9.5,-1.5),(11.3,0)),style: "zigzag",zigzag-ratio:50%)
    element.gate-or(id: "a-and-b-and-gate", x: 11 ,y: -0.5, w: 2, h: 2)

    wire.wire("result",((13,0.5),(14,0.5)))
    }) #v(1fr) 

3. $f = (A -> B) + (NA arrow.b NB) arrow.b NC$
  #import "@preview/circuiteria:0.2.0"
  #circuiteria.circuit({
    import circuiteria: *
    import "@preview/cetz:0.3.2": draw
    
    wire.wire("Aclearwire", ((0,2.9), (2,2.9)) ,style: "zigzag", name: "A", name-pos: "start")
    element.gate-not(id:"notA-not-gate", x: 2 ,y: 1.9 , w: 2 , h: 2)
    wire.wire("notAtoUpperAnd", ((4.2,2.9), (6,2.9)))
    wire.wire("Bclearwire", ((0,1.7), (6,1.7)) ,style: "zigzag", name: "B", name-pos: "start")

    
    wire.intersection((5,2.9))
    wire.wire("AtoLowerAnd", ((5,2.9),(6,-0.8)),style: "zigzag",zigzag-ratio:0%)
    
    wire.intersection((1,1.7))
    
    element.gate-not(id:"notB-not-gate", x: 2 ,y: -2.9 , w: 2 , h: 2)
    
    wire.wire("BtoLowerNot", ((1,1.7),(2,-1.9)),style: "zigzag",zigzag-ratio:0%)
    wire.wire("notBtoLowerNot", ((4.2,-1.9), (6,-1.9)))
    
    element.gate-or(id: "UpperFirstAnd", x: 5.7 ,y:1.3, w: 2, h: 2)
    element.gate-nor(id: "LowerFirstAnd", x: 5.7 ,y:-2.3, w: 2, h: 2)

    wire.wire("UpperFirstAndToSecond", ((7.7,2.3), (12.3,0)), style: "zigzag",zigzag-ratio:50% )
    wire.wire("Cwire", ((0,-4.5), (2,-4.5)) ,style: "zigzag",name: "C", name-pos: "start")
    wire.wire("result",((4.2,-4.5),(9,-4.5)))


    wire.wire("LowerFirstAndToSecond", ((7.9,-1.3),(9,-3.5)), style: "zigzag" )
    element.gate-nor(id: "LowerSecondAndToNot", x: 8.7 ,y:-5, w: 2, h: 2)
    element.gate-not(id:"notB-not-gate", x: 2 ,y: -5.5 , w: 2 , h: 2)

    wire.wire("LowerSecondAndToNot", ((10.9,-4),(12.3,-1)),style: "zigzag", zigzag-ratio:25%)
    
    
    element.gate-or(id:"upperNot", x: 12 ,y: -1.5 , w: 2 , h: 2)
    
    wire.wire("result",((14,-0.5),(15.5,-0.5)))
    
    })

#pagebreak()
== #underline[Problem 14.]

\
#h(1em) Заменим схему из задания на эквивалентную ей, но состоящую из: конъюнктора, дизъюнкотра и одного инвертора: 

#align(center)[
  #import "@preview/circuiteria:0.2.0"
  #circuiteria.circuit({
    import circuiteria: *
    import "@preview/cetz:0.3.2": draw
    
    wire.wire("pwire", ((0,2), (11.9,2)) ,style: "zigzag", name: "p", name-pos: "start")
    
    wire.wire("qwire", ((0,-1), (3,-1)) ,style: "zigzag", name: "q", name-pos: "start")
    element.gate-not(id:"not-q-not-gate", x: 3, y: -2, w: 2, h: 2)

    wire.wire("rwire", ((0,-2.5), (7,-2.5)) ,style: "zigzag",name: "r", name-pos: "start")
    wire.wire("notqwire", ((5.2,-1), (7,-1)) ,style: "zigzag")
    element.gate-and(id:"notq-and-r-and-gate", x: 7, y: -2.7, w: 2, h: 2)

    wire.wire("notq-and-r-wire",((9,-1.7),(11.9,1)),style:"zigzag")
    element.gate-or(id:"final-or-gate",x: 11.5, y: 0.5, w: 2.5, h: 2)

    wire.wire("finalwire",((14,1.5),(16,1.5)))
    })
]

#pagebreak()
== #underline[Problem 15.]
#h(1em) Покажем минДНФ для неопределенных функций:
1. $f(A,B,C,D)= (1001 space 0001 space \*1\*\* space 0010).$ 
#columns(2,gutter: 0em)[
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$x$],anchor: "center", padding: 0.2)
      content((1.5,0.5),[$x$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$x$],anchor: "center", padding: 0.2)

      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })] #colbreak()
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)

      rect((0.1,0.1),(1.9,1.9), stroke: red,radius: 15%)

      rect((-0.15,0.2),(0.9,0.8), stroke: yellow,radius: 15%)
      line((-0.1,0),(-0.1,1),stroke:(paint: white,thickness: 3.9pt ))
      rect((3.1,0.2),(4.15,0.8), stroke: yellow, radius: 15%)
      line((4.1,0),(4.1,1),stroke: (paint: white,thickness: 3.9pt ) )

      rect((1.2,-0.15),(1.8,0.9), stroke: green,radius: 15%)
      line((1,-0.15),(2,-0.15),stroke:(paint: white,thickness: 3.9pt ))
      rect((1.2,3.2),(1.8,4.15), stroke: green, radius: 15%)
      line((1,4.15),(2,4.15),stroke: (paint: white,thickness: 3.9pt ) )

      rect((2.1,1.1),(2.9,2.9), stroke: blue,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
]
#h(1em)  Получившаяся минДНФ: $SA NB + NB NC ND + SA SC ND + NA SC SD$, при $f(A,B,C,D)= (1001 space 0001 space 1111 space 0010).$ 

Для данного примера, построим СДНФ. Всего их будет $2^n,$ где $n-$ количество неизвестных:

- $f(A,B,C,D)= (1001 space 0001 space 0100 space 0010):$
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC SD + SA SB SC ND $

- $f(A,B,C,D)= (1001 space 0001 space 0101 space 0010):$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC SD + SA NB SC SD + SA SB SC ND $

- $f(A,B,C,D)= (1001 space 0001 space 0110 space 0010).$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC SD + SA NB SC ND + SA SB SC ND $


- $f(A,B,C,D)= (1001 space 0001 space 0111 space 0010).$ 

$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC SD + SA NB SC ND + SA NB SC SD + SA SB SC ND $

- $f(A,B,C,D)= (1001 space 0001 space 1100 space 0010).$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC ND + SA NB NC SD + SA SB SC ND $

- $f(A,B,C,D)= (1001 space 0001 space 1101 space 0010).$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC ND + SA NB NC SD + SA NB SC SD +  SA SB SC ND $

- $f(A,B,C,D)= (1001 space 0001 space 1110 space 0010).$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC ND + SA NB NC SD +  SA NB SC ND +  SA SB SC ND $


- $f(A,B,C,D)= (1001 space 0001 space 1111 space 0010).$ 
$ NA NB NC ND + NA NB SC SD + NA SB SC SD + SA NB NC ND + SA NB NC SD +  SA NB SC ND + SA NB SC SD +  SA SB SC ND $ 

#pagebreak()

2. $f(A,B,C,D)=  (0\*01 space \*111 space \*\*10 space \*001).$ 
#columns(2,gutter: 0em)[
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$x$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$x$],anchor: "center", padding: 0.2)
      content((3.5,1.5),[$x$],anchor: "center", padding: 0.2)
      content((3.5,3.5),[$x$],anchor: "center", padding: 0.2)
      content((0.5,3.5),[$x$],anchor: "center", padding: 0.2)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })] #colbreak()
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((2.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      
      content((1.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((3.5,3.5),[$1$],anchor: "center", padding: 0.2)
      

      rect((2.1,2.1),(3.9,3.9), stroke: red,radius: 15%)

      rect((0.1,0.1),(1.9,0.9), stroke: yellow,radius: 15%)
      

      
      rect((1.2,2.2),(2.9,2.8), stroke: green, radius: 15%)
      

      rect((2.15,1.1),(3.85,2.9), stroke: blue,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
]
#h(1em) Получившаяся минДНФ: $NA SB + NA SD + SB SC SD + SA NB ND$, при $f(A,B,C,D)= (0101 space 1111 space 1010 space 0001).$ 

3. $f(A,B,C,D)=  (1001 space 0101 space \*\*00 space 1\*10).$ 
#columns(2,gutter: 0em)[
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$x$],anchor: "center", padding: 0.2)
      content((0.5,1.5),[$x$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$x$],anchor: "center", padding: 0.2)
      
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })] #colbreak()
  #align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)

      content((3.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
      
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)
      

      rect((0.1,3.1),(1.9,3.9), stroke: red,radius: 15%)

      rect((-0.15,0.2),(0.9,0.8), stroke: yellow,radius: 15%)
      line((-0.1,0),(-0.1,1),stroke:(paint: white,thickness: 3.9pt ))
      rect((3.1,0.2),(4.15,0.8), stroke: yellow, radius: 15%)
      line((4.1,0),(4.1,1),stroke: (paint: white,thickness: 3.9pt ) )
      
      rect((-0.15,2.2),(0.9,2.8), stroke: green,radius: 15%)
      line((-0.1,2),(-0.1,3),stroke:(paint: white,thickness: 3.9pt ))
      rect((3.1,2.2),(4.15,2.8), stroke: green, radius: 15%)
      line((4.1,2),(4.1,3),stroke: (paint: white,thickness: 3.9pt ) )
      

      rect((2.1,1.1),(2.9,2.9), stroke: blue,radius: 15%)
      
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
]
#h(1em)Получившаяся минДНФ: $SA SB ND + NA SC SD + SB NC SD + NB NC ND $,  при $f(A,B,C,D)= (1001 space 0101 space 1000 space 1110).$ 
#pagebreak()

== #underline[Problem 16.]
#h(1em) Переведем функции из булевого базиса в базис Жегалкина, приведя функции к СДНФ и преобразуя используя связь с булевыми выражениями:

1. $f(A,B,C) = SA SB NC + NB SC + NA SC$
$  SA SB NC + SA NB SC + NA NB SC + NA SB SC <=> SA SB (SC xor 1) xor  SA SC (SB xor 1) xor (SA xor 1)(SB xor 1)SC xor SB SC(SA xor 1) 
\ <=> SA SB SC xor SA SB xor SA SB SC xor SA SC xor SA SB SC xor SA SC xor SB SC xor SC xor SA SB SC xor SB SC 
\ <=> SA SB xor  SC.
$
#align(center)[
  #import "@preview/cetz:0.4.2": *
  #canvas({
    import draw: *
    // Grid
    grid(
    (0, 0),
    (4, 2),
    stroke: 0.4pt,
    columns: 20pt,
    rows: 1fr,
    )
  
    content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
    content((1.5,1.5),[#strike[11]],anchor: "center", padding: 0.2)

    content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
    content((2.5,0.5),[$1$],anchor: "center", padding: 0.2)
  
    content((1.5,0.5),[$1$],anchor: "center", padding: 0.2)
  
    rect((0.1,1.1),(0.9,1.9), stroke: green,radius: 15%)

    rect((2.15,0.1),(2.85,1.8), stroke: yellow,radius: 15%)

    rect((1.1,0.15),(2.8,0.9), stroke: red,radius: 15%)
  
    line((-0.3, 1), (-0.3, 2))
    content((-0.3, 1.5), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
  
    line((0, 2.3), (2, 2.3))
    content((1, 2.3), [$A$], anchor: "south", padding: 0.1)
  
    line((1, -0.3), (3, -0.3))
    content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
})]
  Минимизировав, получили:
  $ SA SB NC + NB SC + NA SC $
  
2. $f(A,B,C) = NA SB SC + SA NB + SA NB$
$  NA SB SC + SA NB SC + SA NB NC <=> (SA xor 1)SB SC xor SA (SB xor 1) SC xor SA(SB xor 1)(SC xor 1)
\ <=>  SA SB SC xor SB SC xor SA SB SC xor SA SC xor SA SB SC xor SA SC xor SA SB xor SA
\ <=> SA SB SC xor SB SC xor SA SB xor SA.
$
#align(center)[
  #import "@preview/cetz:0.4.2": *
  #canvas({
    import draw: *
    // Grid
    grid(
    (0, 0),
    (4, 2),
    stroke: 0.4pt,
    columns: 20pt,
    rows: 1fr,
    )
  
    content((0.5,1.5),[#strike[11]],anchor: "center", padding: 0.2)
  
    content((1.5,1.5),[#strike[1111]],anchor: "center", padding: 0.2)

    content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
  
    
  
    content((1.5,0.5),[1],anchor: "center", padding: 0.2)
    content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
    

    rect((0.15,0.1),(1.85,0.9), stroke: green,radius: 15%)
    rect((2.15,1.1),(2.85,1.8), stroke: yellow,radius: 15%)

    
    line((-0.3, 1), (-0.3, 2))
    content((-0.3, 1.5), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
  
    line((0, 2.3), (2, 2.3))
    content((1, 2.3), [$A$], anchor: "south", padding: 0.1)
  
    line((1, -0.3), (3, -0.3))
    content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
})]
  Минимизировав, получили:
  $ SA NB + NA SB SC $
#pagebreak()
3. $f(A,B,C,D) = SA SB NC + SA SB ND + NA SC SD + NB SC SD$
$ SA SB NC SD + SA SB NC ND + SA SB SC ND + SA SB NC ND  + NA SB SC SD + NA NB SC SD + SA NB SC SD + NA NB SC SD 
\ <=> SA SB SD (SC xor 1) xor SA SB (SC xor 1)(SD xor 1) xor SA SB SC (SD xor 1) xor SB SC SD (SA xor 1) xor \ xor SC SD(SA xor 1)(SB xor 1) xor SA SC SD (SB xor 1)
\ <=> SA SB SC SD xor SA SB SD xor SA SB SC SD xor SA SB SC xor SA SB SD xor SA SB xor SA SB SC SD xor SA SB SC xor \ xor SA SB SC SD xor SB SC SD xor SA SB SC SD xor SA SC SD xor SB SC SD xor SC SD xor SA SB SC SD xor SA SC SD
\ <=> SC SD xor SA SB
$
#align(center)[
    #import "@preview/cetz:0.4.2": *
    #canvas({
      import draw: *
      // Grid
      grid(
      (0, 0),
      (4, 4),
      stroke: 0.4pt,
      columns: 20pt,
      rows: 1fr,
      )
      content((0.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,3.5),[$1$],anchor: "center", padding: 0.2)
      content((0.5,2.5),[$1$],anchor: "center", padding: 0.2)

      
      content((2.5,2.5),[$1$],anchor: "center", padding: 0.2)
      content((2.5,1.5),[$1$],anchor: "center", padding: 0.2)
      content((1.5,2.5),[#strike[11]],anchor: "center", padding: 0.2)
      content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
    
      

      
      
      rect((0.1,2.1),(0.9,3.9), stroke: green,radius: 15%)
      rect((2.1,1.1),(2.9,2.9), stroke: blue,radius: 15%)
      rect((0.15,3.15),(1.9,3.85), stroke: yellow,radius: 15%)
      rect((1.15,1.15),(2.85,1.85), stroke: red,radius: 15%)
      line((-0.3, 2), (-0.3, 4))
      content((-0.3, 3), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
      
      line((0, 4.3), (2, 4.3))
      content((1, 4.3), [$A$], anchor: "south", padding: 0.1)
      
      line((1, -0.3), (3, -0.3))
      content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
      
      line((4.3, 1), (4.3, 3))
      content((4.3, 2), std.rotate(-90deg)[$D$], anchor: "west", padding: 0.1)
  })]
Минимизировав, получили:
$ SA SB ND + SA SB NC + NA SC SD + NB SC SD $





#pagebreak()

== #underline[Problem 17.]
#h(1em)Найдем полином Жегалкина у функций:

1. $f(x,y,z) = x|y xor (overline(x) or z)$
#h(1em) Составим таблицу истинности и применим  метод треугольника:
#align(left)[
  #let frame(stroke) = (x,y) => (
   left: if (x ==3 or x==4) {stroke*2} else {stroke}, 
   right: if (x ==3) {stroke*2} else {stroke},
   top: stroke,
   bottom: stroke,
  )
  #set table(
    stroke: frame(1pt),
  )
  #stack(
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em,),rows: (1.5em), align: center +horizon,stroke: 1.6pt, [*x*],[*y*],[*z*],[*R*],[*1*],[*2*],[*3*],[*4*],[*5*],[*6*],[*7*]),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em, ),align: center +horizon, c0,c0,c0,c1,c0, c0, c0, c0, c1, c1, c0),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,),align: center +horizon, c0,c0,c1,c1, c0, c0, c0, c1, c0, c1),
    table(columns: ( 2em,2em, 2em,2em,2em, 2em,2em, 2em, 2em),align: center +horizon, c0,c1,c0,c1,c0,c0,c1,c1,c1),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em, 2em),align: center +horizon, c0,c1,c1,c1,c0,c1,c0,c0),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em),align: center +horizon, c1,c0,c0,c1,c1,c1,c0),
    table(columns: (2em, 2em, 2em,2em,2em, 2em),align: center +horizon, c1,c0,c1,c0,c0,c1),
    table(columns: (2em, 2em, 2em, 2em,2em),align: center +horizon, c1,c1,c0,c0,c1),
    table(columns: (2em, 2em, 2em,2em),align: center +horizon, c1,c1,c1,c1),
  )
]
#h(1em) Получили полином: $ 1 xor x z xor x y $

#h(1em) Проверим наше предыдущее решение методом Паскаля: 
#align(center)[
  #let frame(stroke) = (x,y) => (
   left: if (y ==4) {stroke*2} else {stroke}, 
   right: if (y ==4) {stroke*2} else {stroke},
   top: if (y ==4 or y == 1) {stroke*2} else {stroke},
   bottom: if (y ==4 ) {stroke*2} else {stroke},
  )
  #set table(
    stroke: frame(1pt),
  )
  #table(
    columns:8,
    rows: 5,
    inset: 1em,
    [000],[001],[010],[011],[100],[101],[110],[111],
    c1,c1,c1,c1,c1,c0,c0,c1,
    c1,c0,c1,c0,c1,c1,c0,c1,
    c1,c0,c0,c0,c1,c1,c1,c0,
    c1,c0,c0,c0,c0,c1,c1,c0,
    
  )
]
#h(1em) Получившийся полином: 
$ 1 xor x z xor x y $
#pagebreak()
2. $f(x,y,z) = (overline(x) -> y)overline((y->z))$
#h(1em) Составим таблицу истинности и применим  метод треугольника:
#align(left)[
  #let frame(stroke) = (x,y) => (
   left: if (x ==3 or x==4) {stroke*2} else {stroke}, 
   right: if (x ==3) {stroke*2} else {stroke},
   top: stroke,
   bottom: stroke,
  )
  #set table(
    stroke: frame(1pt),
  )
  #stack(
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em,),rows: (1.5em), align: center +horizon,stroke: 1.6pt, [*x*],[*y*],[*z*],[*R*],[*1*],[*2*],[*3*],[*4*],[*5*],[*6*],[*7*]),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em, ),align: center +horizon, c0,c0,c0,c0, c0, c1,c1,c0,c0,c0,c0),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,),align: center +horizon, c0,c0,c1,c0,c1,c0,c1,c0,c0,c0 ),
    table(columns: ( 2em,2em, 2em,2em,2em, 2em,2em, 2em, 2em),align: center +horizon, c0,c1,c0,c1,c1,c1,c1,c0,c0),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em, 2em),align: center +horizon, c0,c1,c1,c0,c0,c0,c1,c0),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em),align: center +horizon, c1,c0,c0,c0,c0,c1,c1),
    table(columns: (2em, 2em, 2em,2em,2em, 2em),align: center +horizon, c1,c0,c1,c0,c1,c0),
    table(columns: (2em, 2em, 2em, 2em,2em),align: center +horizon, c1,c1,c0,c1,c1),
    table(columns: (2em, 2em, 2em,2em),align: center +horizon, c1,c1,c1,c0),
  )
]
#h(1em) Получили полином: $ y xor y z $

#h(1em) Проверим наше предыдущее решение методом Паскаля: 
#align(center)[
  #let frame(stroke) = (x,y) => (
   left: if (y ==4) {stroke*2} else {stroke}, 
   right: if (y ==4) {stroke*2} else {stroke},
   top: if (y ==4 or y == 1) {stroke*2} else {stroke},
   bottom: if (y ==4 ) {stroke*2} else {stroke},
  )
  #set table(
    stroke: frame(1pt),
  )
  #table(
    columns:8,
    rows: 5,
    inset: 1em,
    [000],[001],[010],[011],[100],[101],[110],[111],
    c0,c0,c1,c0,c0,c0,c1,c0,
    c0,c0,c1,c1,c0,c0,c1,c1,
    c0,c0,c1,c1,c0,c0,c1,c1,
    c0,c0,c1,c1,c0,c0,c0,c0,
    
  )
]
#h(1em) Получившийся полином: 
$ y xor y z $
#pagebreak()
3. $f(x,y,z) = (x or y)(y|z)$
#h(1em) Составим таблицу истинности и применим  метод треугольника:
#align(left)[
  #let frame(stroke) = (x,y) => (
   left: if (x ==3 or x==4) {stroke*2} else {stroke}, 
   right: if (x ==3) {stroke*2} else {stroke},
   top: stroke,
   bottom: stroke,
  )
  #set table(
    stroke: frame(1pt),
  )
  #stack(
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em,),rows: (1.5em), align: center +horizon,stroke: 1.6pt, [*x*],[*y*],[*z*],[*R*],[*1*],[*2*],[*3*],[*4*],[*5*],[*6*],[*7*]),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,2em, ),align: center +horizon, c0,c0,c0,c0,c0,c1,c1,c1,c0,c1,c0 ),
    table(columns: (2em, 2em, 2em,2em, 2em,2em, 2em, 2em,2em, 2em,),align: center +horizon, c0,c0,c1,c0,c1,c0,c0,c1,c1,c1 ),
    table(columns: ( 2em,2em, 2em,2em,2em, 2em,2em, 2em, 2em),align: center +horizon, c0,c1,c0,c1,c1,c0,c1,c0,c0),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em, 2em),align: center +horizon, c0,c1,c1,c0,c1,c1,c1,c0),
    table(columns: (2em, 2em, 2em, 2em,2em, 2em,2em),align: center +horizon, c1,c0,c0,c1,c0,c0,c1),
    table(columns: (2em, 2em, 2em,2em,2em, 2em),align: center +horizon, c1,c0,c1,c1,c0,c1),
    table(columns: (2em, 2em, 2em, 2em,2em),align: center +horizon, c1,c1,c0,c1,c1),
    table(columns: (2em, 2em, 2em,2em),align: center +horizon, c1,c1,c1,c0),
  )
]
#h(1em) Получили полином: $ y xor y z xor x xor x y $

#h(1em) Проверим наше предыдущее решение методом Паскаля: 
#align(center)[
  #let frame(stroke) = (x,y) => (
   left: if (y ==4) {stroke*2} else {stroke}, 
   right: if (y ==4) {stroke*2} else {stroke},
   top: if (y ==4 or y == 1) {stroke*2} else {stroke},
   bottom: if (y ==4 ) {stroke*2} else {stroke},
  )
  #set table(
    stroke: frame(1pt),
  )
  #table(
    columns:8,
    rows: 5,
    inset: 1em,
    [000],[001],[010],[011],[100],[101],[110],[111],
    c0,c0,c1,c0,c1,c1,c1,c0,
    c0,c0,c1,c1,c1,c0,c1,c1,
    c0,c0,c1,c1,c1,c0,c0,c1,
    c0,c0,c1,c1,c1,c0,c1,c0,
    
  )
]
#h(1em) Получившийся полином: 
$ y xor y z xor x xor x y  $




















// #align(center)[
//   #import "@preview/cetz:0.4.2": *
//   #canvas({
//     import draw: *
//     // Grid
//     grid(
//     (0, 0),
//     (4, 2),
//     stroke: 0.4pt,
//     columns: 20pt,
//     rows: 1fr,
//     )
    
//     content((0.5,1.5),[$1$],anchor: "center", padding: 0.2)
    
//     content((1.5,1.5),[$1$],anchor: "center", padding: 0.2)
    
//     content((3.5,1.5),[$1$],anchor: "center", padding: 0.2)
    
//     content((0.5,0.5),[$1$],anchor: "center", padding: 0.2)
    
    

    
//     rect(( 0.1,1.1),(1.9,1.9), stroke: yellow,radius: 15%)
    
//     rect((0.15,0.1),(0.85,1.8), stroke: green,radius: 15%)
    
//     rect((3.2,1.1),(4.1,1.9), stroke: red,radius: 15%)
//     rect((-0.1,1.15),(0.75,1.85), stroke: red,radius: 15%)
//     line((-0.1,1),(-0.1,2),stroke: (paint: white,thickness: 3.3pt ) )
//     line((4.1,1),(4.1,2),stroke: (paint: white,thickness: 3.3pt ) )

    
//     line((-0.3, 1), (-0.3, 2))
//     content((-0.3, 1.5), std.rotate(-90deg)[$B$], anchor: "east", padding: 0.1)
    
//     line((0, 2.3), (2, 2.3))
//     content((1, 2.3), [$A$], anchor: "south", padding: 0.1)
    
//     line((1, -0.3), (3, -0.3))
//     content((2, -0.3), [$C$], anchor: "north", padding: 0.1)
// })]
//   Получили простые импликанты: 
//   - $SA SB$
//   - $SA NC$
//   - $SB NC$