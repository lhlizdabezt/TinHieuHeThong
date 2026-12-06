#let letter(x) = text(font: "Times New Roman", style: "italic", x)
#let ff = letter[f]
#let FF = letter[F]
#let gg = letter[g]
#let GG = letter[G]
#let tt = letter[t]
#let ss = letter[s]
#let uu = letter[u]
#let vv = letter[v]
#let VV = letter[V]
#let HH = letter[H]
#let RR = letter[R]
#let CC = letter[C]
#let ee = letter[e]
#let aa = letter[A]
#let aval = letter[a]
#let bb = letter[B]
#let ddcoef = letter[D]
#let nn = letter[n]
#let branch = letter[b]
#let ell = letter[l]
#let ii = letter[i]
#let oo = letter[o]
#let dd = text(font: "Times New Roman")[d]
#let LL = math.op(text(font: "Times New Roman")[L])
#let style(body) = {
  set document(
    title: "Bài tập củng cố buổi 4 – Tín hiệu và hệ thống",
    author: "Lương Hải Long",
  )
  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
    footer: context align(right)[#counter(page).display()],
  )
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(justify: true, leading: 0.50em, spacing: 0.55em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set heading(numbering: none)
  show heading: h => block(above: 0.65em, below: 0.4em, sticky: true)[
    #set par(first-line-indent: 0pt)
    #text(weight: "bold", size: 13pt)[#h.body]
  ]
  set math.equation(numbering: none)
  show math.equation.where(block: true): set block(above: 0.5em, below: 0.6em)
  show math.equation: it => {
    set text(font: "Cambria Math", size: 13pt)
    show regex("[0-9]+|lim"): set text(font: "Times New Roman")
    it
  }
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: cap => {
    set par(first-line-indent: 0pt, justify: true)
    context text(font: "Times New Roman", size: 11pt)[
      #strong[#cap.supplement #cap.counter.display(
          cap.numbering,
        )]#cap.separator#cap.body
    ]
  }
  body
}

// Các hình dùng nét vẽ và chữ gốc Typst để giữ nhãn có thể chọn, sao chép.
#let seg(x1, y1, x2, y2, weight: 0.8pt) = place(top + left, line(
  start: (x1 * 1cm, y1 * 1cm),
  end: (x2 * 1cm, y2 * 1cm),
  stroke: weight + black,
))
#let lab(x, y, body, bold: false) = place(
  top + left,
  dx: x * 1cm,
  dy: y * 1cm,
  text(
    font: "Times New Roman",
    size: 11.5pt,
    weight: if bold { "bold" } else { "regular" },
    body,
  ),
)
#let dot(x, y) = place(
  top + left,
  dx: x * 1cm - 1.5pt,
  dy: y * 1cm - 1.5pt,
  circle(radius: 1.5pt, fill: black),
)
#let poly(points, weight: 0.8pt) = {
  for i in range(points.len() - 1) {
    let a = points.at(i)
    let b = points.at(i + 1)
    seg(a.at(0), a.at(1), b.at(0), b.at(1), weight: weight)
  }
}
#let resistor(x1, y1, x2, y2, name) = {
  let cx = (x1 + x2) / 2
  let cy = (y1 + y2) / 2
  if y1 == y2 {
    seg(x1, y1, cx - 0.4, cy)
    poly((
      (cx - 0.4, cy),
      (cx - 0.3, cy - 0.10),
      (cx - 0.1, cy + 0.10),
      (cx + 0.1, cy - 0.10),
      (cx + 0.3, cy + 0.10),
      (cx + 0.4, cy),
    ))
    seg(cx + 0.4, cy, x2, y2)
    lab(cx - 0.2, cy - 0.5, name)
  } else {
    seg(x1, y1, cx, cy - 0.4)
    poly((
      (cx, cy - 0.4),
      (cx - 0.10, cy - 0.3),
      (cx + 0.10, cy - 0.1),
      (cx - 0.10, cy + 0.1),
      (cx + 0.10, cy + 0.3),
      (cx, cy + 0.4),
    ))
    seg(cx, cy + 0.4, x2, y2)
    lab(cx + 0.4, cy - 0.15, name)
  }
}
#let capacitor(x1, y1, x2, y2, name) = {
  let cx = (x1 + x2) / 2
  let cy = (y1 + y2) / 2
  if y1 == y2 {
    seg(x1, y1, cx - 0.07, cy)
    seg(cx - 0.07, cy - 0.26, cx - 0.07, cy + 0.26, weight: 1pt)
    seg(cx + 0.07, cy - 0.26, cx + 0.07, cy + 0.26, weight: 1pt)
    seg(cx + 0.07, cy, x2, y2)
    lab(cx - 0.22, cy - 0.68, name)
  } else {
    seg(x1, y1, cx, cy - 0.07)
    seg(cx - 0.26, cy - 0.07, cx + 0.26, cy - 0.07, weight: 1pt)
    seg(cx - 0.26, cy + 0.07, cx + 0.26, cy + 0.07, weight: 1pt)
    seg(cx, cy + 0.07, x2, y2)
    lab(cx + 0.4, cy - 0.15, name)
  }
}
#let source(x, y, name, direction: "up") = {
  place(top + left, dx: (x - 0.42) * 1cm, dy: (y - 0.42) * 1cm, circle(
    radius: 0.42cm,
    stroke: 0.9pt,
  ))
  if direction == "up" {
    seg(x, y + 0.25, x, y - 0.25)
    poly(((x - 0.07, y - 0.10), (x, y - 0.25), (x + 0.07, y - 0.10)))
  } else if direction == "left" {
    seg(x + 0.25, y, x - 0.25, y)
    poly(((x - 0.10, y - 0.07), (x - 0.25, y), (x - 0.10, y + 0.07)))
  } else {
    poly((
      (x - 0.28, y),
      (x - 0.21, y - 0.12),
      (x - 0.10, y - 0.12),
      (x + 0.10, y + 0.12),
      (x + 0.21, y + 0.12),
      (x + 0.28, y),
    ))
  }
  lab(x + 0.56, y - 0.1, name)
}
#let pulse() = block(width: 100%, height: 2.7cm)[
  #seg(1, 2, 15.3, 2, weight: 0.5pt)
  #poly(((15.1, 1.92), (15.3, 2), (15.1, 2.08)), weight: 0.5pt)
  #seg(4, 2.3, 4, 0.2, weight: 0.5pt)
  #poly(((3.92, 0.4), (4, 0.2), (4.08, 0.4)), weight: 0.5pt)
  #poly(
    ((1.5, 2), (4, 2), (4, 0.7), (10.3, 0.7), (10.3, 2), (14.7, 2)),
    weight: 1.2pt,
  )
  #lab(3.6, 2.1, [0])
  #lab(3.55, 0.52, [2])
  #lab(10.2, 2.1, [2])
  #lab(15.45, 1.83, [$tt$])
  #lab(4.25, 0.05, [$vv_ii (tt)$])
]
#let voltage-source() = block(width: 100%, height: 3.1cm)[
  #seg(7.8, 0.1, 7.8, 0.8)
  #place(top + left, dx: 7.1cm, dy: 0.8cm, circle(radius: 0.7cm, stroke: 1pt))
  #seg(7.8, 2.2, 7.8, 2.95)
  #lab(8.05, 0.30, [+])
  #lab(8.05, 2.35, [−])
  #lab(8.85, 1.30, [$VV$])
  #seg(6.65, 0.5, 6.65, 2.35)
  #poly(((6.55, 2.1), (6.65, 2.35), (6.75, 2.1)))
  #lab(6.15, 1.2, [I])
]
#let circuit() = block(width: 100%, height: 8.1cm)[
  #seg(0.5, 1, 3, 1)
  #resistor(0.5, 1, 0.5, 3, [R5])
  #capacitor(0.5, 3, 0.5, 5, [C6])
  #seg(0.5, 5, 3, 5)
  #seg(3, 1, 3, 1.68)
  #source(3, 2.1, [V1], direction: "ac")
  #resistor(3, 2.52, 3, 5, [R8])
  #resistor(3, 1, 5.7, 1, [R1])
  #capacitor(5.7, 1, 8.2, 1, [C1])
  #capacitor(8.2, 1, 12, 1, [C2])
  #seg(8.2, 1, 8.2, 2.58)
  #source(8.2, 3, [I1])
  #seg(8.2, 3.42, 8.2, 5)
  #resistor(3, 5, 8.2, 5, [R3])
  #capacitor(8.2, 5, 12, 5, [C3])
  #resistor(12, 1, 12, 5, [R2])
  #seg(12, 1, 15, 1)
  #resistor(15, 1, 15, 3, [R4])
  #capacitor(15, 3, 15, 5, [C4])
  #seg(12, 5, 15, 5)
  #seg(3, 5, 3, 6.6)
  #seg(3, 6.6, 7.38, 6.6)
  #source(7.8, 6.6, [], direction: "left")
  #lab(7.5, 5.75, [I2])
  #seg(8.22, 6.6, 12, 6.6)
  #seg(12, 5, 12, 6.6)
  #resistor(12, 6.6, 15, 6.6, [R7])
  #resistor(15, 5, 15, 6.6, [R9])
  #seg(0.5, 5, 0.5, 7.6)
  #resistor(0.5, 7.6, 8.2, 7.6, [R6])
  #capacitor(8.2, 7.6, 15, 7.6, [C5])
  #seg(15, 6.6, 15, 7.6)
  #for p in (
    (3, 1),
    (8.2, 1),
    (12, 1),
    (0.5, 5),
    (3, 5),
    (8.2, 5),
    (12, 5),
    (15, 5),
    (12, 6.6),
    (15, 6.6),
  ) { dot(..p) }
  #lab(2.65, 0.45, [A], bold: true)
  #lab(8.05, 0.45, [B], bold: true)
  #lab(12.2, 0.45, [C], bold: true)
  #lab(2.4, 5.2, [D], bold: true)
  #lab(8.35, 5.2, [E], bold: true)
  #lab(12.2, 5.2, [F], bold: true)
  #lab(15.2, 6.65, [G], bold: true)
]
