#import "config.typ": *

// Nét mạch là vector; mọi nhãn dùng chữ và toán gốc Typst.
#let seg(x1, y1, x2, y2, weight: 0.8pt) = place(top + left, line(
  start: (x1 * 1cm, y1 * 1cm),
  end: (x2 * 1cm, y2 * 1cm),
  stroke: weight + black,
))
#let lab(x, y, body) = place(
  top + left,
  dx: x * 1cm,
  dy: y * 1cm,
  text(font: "Times New Roman", size: 11.5pt, body),
)
#let dot(x, y) = place(
  top + left,
  dx: x * 1cm - 1.6pt,
  dy: y * 1cm - 1.6pt,
  circle(radius: 1.6pt, fill: black),
)
#let arrow(x1, y1, x2, y2) = {
  seg(x1, y1, x2, y2, weight: 0.65pt)
  if x1 == x2 {
    let d = if y2 > y1 { 1 } else { -1 }
    seg(x2 - 0.08, y2 - d * 0.16, x2, y2, weight: 0.65pt)
    seg(x2 + 0.08, y2 - d * 0.16, x2, y2, weight: 0.65pt)
  } else {
    let d = if x2 > x1 { 1 } else { -1 }
    seg(x2 - d * 0.16, y2 - 0.08, x2, y2, weight: 0.65pt)
    seg(x2 - d * 0.16, y2 + 0.08, x2, y2, weight: 0.65pt)
  }
}
#let ground(x, y) = {
  seg(x, y, x, y + 0.18)
  seg(x - 0.28, y + 0.18, x + 0.28, y + 0.18)
  seg(x - 0.18, y + 0.28, x + 0.18, y + 0.28)
  seg(x - 0.07, y + 0.38, x + 0.07, y + 0.38)
}
#let rh(x1, x2, y, name) = {
  let c = (x1 + x2) / 2
  seg(x1, y, c - 0.45, y)
  place(top + left, dx: (c - 0.45) * 1cm, dy: (y - 0.16) * 1cm, rect(
    width: 0.9cm,
    height: 0.32cm,
    stroke: 0.8pt,
  ))
  seg(c + 0.45, y, x2, y)
  lab(c - 0.37, y - 0.65, name)
}
#let rv(x, y1, y2, name) = {
  let c = (y1 + y2) / 2
  seg(x, y1, x, c - 0.43)
  place(top + left, dx: (x - 0.15) * 1cm, dy: (c - 0.43) * 1cm, rect(
    width: 0.3cm,
    height: 0.86cm,
    stroke: 0.8pt,
  ))
  seg(x, c + 0.43, x, y2)
  lab(x + 0.32, c - 0.15, name)
}
#let source(x, y, name, current: false) = {
  place(top + left, dx: (x - 0.4) * 1cm, dy: (y - 0.4) * 1cm, circle(
    radius: 0.4cm,
    stroke: 0.8pt,
  ))
  if current {
    arrow(x, y + 0.24, x, y - 0.24)
  } else {
    lab(x - 0.11, y - 0.31, [+])
    lab(x - 0.11, y + 0.08, [−])
  }
  lab(x + 0.56, y - 0.15, name)
}

#let circuit-two() = block(width: 100%, height: 2.55cm)[
  #rh(0.8, 4.2, 1.1, [2 Ω])
  #rh(4.2, 7.9, 1.1, [3 Ω])
  #rh(7.9, 11.6, 1.1, [4 Ω])
  #rh(11.6, 15.5, 1.1, [6 Ω])
  #seg(15.5, 1.1, 15.5, 1.9)
  #ground(15.5, 1.9)
  #for x in (0.8, 4.2, 7.9, 11.6) { dot(x, 1.1) }
  #lab(0.05, 1.5, [15 V])
  #lab(3.9, 1.5, [$VV_1$])
  #lab(7.6, 1.5, [$VV_2$])
  #lab(11.3, 1.5, [$VV_3$])
  #arrow(0.8, 0.3, 1.6, 0.3)
  #lab(0.99, -0.17, [$II$])
]

#let circuit-three() = block(width: 100%, height: 3.35cm)[
  #seg(2.4, 0.4, 13.9, 0.4)
  #seg(2.4, 2.9, 13.9, 2.9)
  #seg(2.4, 0.4, 2.4, 1.25)
  #source(2.4, 1.65, [], current: true)
  #lab(0.22, 1.5, [$II = 10 unita$])
  #seg(2.4, 2.05, 2.4, 2.9)
  #for (x, value, idx) in (
    (6.1, [2 Ω], 1),
    (10.0, [3 Ω], 2),
    (13.9, [5 Ω], 3),
  ) {
    rv(x, 0.4, 2.9, value)
    dot(x, 0.4)
    dot(x, 2.9)
    arrow(x - 0.68, 1.1, x - 0.68, 2.15)
    lab(x - 1.22, 1.47, [$II_#idx$])
  }
  #lab(15.5, 0.27, [+])
  #lab(15.5, 1.47, [$VV$])
  #lab(15.5, 2.68, [−])
  #ground(10.0, 2.9)
]

#let circuit-four() = block(width: 100%, height: 3.65cm)[
  #seg(2.1, 0.45, 13.2, 0.45)
  #seg(2.1, 3.15, 13.2, 3.15)
  #for (x, value, idx) in (
    (2.1, [12 V], 1),
    (7.65, [5 V], 2),
    (13.2, [7 V], 3),
  ) {
    rv(x, 0.45, 1.75, [$RR_#idx = 1 ohm$])
    source(x, 2.35, value)
    seg(x, 1.75, x, 1.95)
    seg(x, 2.75, x, 3.15)
    dot(x, 0.45)
    dot(x, 3.15)
    arrow(x - 0.72, 1.75, x - 0.72, 0.75)
    lab(x - 1.24, 1.08, [$II_#idx$])
  }
  #lab(7.52, -0.05, [A])
  #ground(7.65, 3.15)
  #lab(8.13, 3.15, [B (0 V)])
]

#let circuit-five() = block(width: 100%, height: 5.6cm)[
  #rh(0.65, 5.25, 2.7, [$YY_1$])
  #rh(5.25, 9.7, 2.7, [$YY_3$])
  #rv(5.25, 2.7, 4.9, [$YY_2$])
  #ground(5.25, 4.9)
  #rv(5.25, 0.55, 2.7, [$YY_4$])
  #rv(9.7, 0.55, 2.7, [$YY_5$])
  #seg(5.25, 0.55, 13.1, 0.55)
  #seg(13.1, 0.55, 13.1, 3.2)
  #seg(9.7, 2.7, 10.9, 2.7)
  #seg(10.9, 2.1, 10.9, 4.3)
  #seg(10.9, 2.1, 12.9, 3.2)
  #seg(10.9, 4.3, 12.9, 3.2)
  #seg(12.9, 3.2, 15.1, 3.2)
  #lab(11.05, 2.5, [−])
  #lab(11.05, 3.62, [+])
  #seg(10.9, 3.75, 9.5, 3.75)
  #seg(9.5, 3.75, 9.5, 4.9)
  #ground(9.5, 4.9)
  #for p in ((5.25, 2.7), (9.7, 2.7), (9.7, 0.55), (13.1, 3.2)) { dot(..p) }
  #lab(0.05, 2.48, [$VV_ii$])
  #lab(15.3, 3.0, [$VV_oo$])
  #lab(5.62, 2.89, [1])
  #lab(10.02, 2.89, [2])
  #arrow(2.1, 3.17, 3.8, 3.17)
  #lab(2.77, 3.25, [$II_1$])
  #arrow(4.56, 3.42, 4.56, 4.57)
  #lab(4.02, 3.82, [$II_2$])
  #arrow(6.6, 3.17, 8.3, 3.17)
  #lab(7.25, 3.25, [$II_3$])
  #arrow(4.56, 1.0, 4.56, 2.21)
  #lab(4.02, 1.42, [$II_4$])
  #arrow(9.01, 1.0, 9.01, 2.21)
  #lab(8.47, 1.42, [$II_5$])
]
