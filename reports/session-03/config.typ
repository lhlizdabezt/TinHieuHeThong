#let meta = (
  title: "Bài tập củng cố buổi 3 - Tín hiệu và hệ thống",
  student: "Lương Hải Long",
  id: "22207056",
  class: "25DTV_DKD2",
  lecturer: "ThS. TRẦN XUÂN TÂN",
)
#let ink = black
#let blue = rgb("#0B4DBB")
#let letter(s) = text(font: "Times New Roman", style: "italic", s)
#let ff = letter[f]
#let FF = letter[F]
#let tt = letter[t]
#let ss = letter[s]
#let SS = letter[S]
#let uu = letter[u]
#let aa = letter[a]
#let bb = letter[b]
#let gg = letter[g]
#let GG = letter[G]
#let ee = letter[e]
#let RR = letter[R]
#let CC = letter[C]
#let VV = letter[V]
#let qq = letter[q]
#let QQ = letter[Q]
#let ii = letter[i]
#let KK = letter[K]
#let dd = text(font: "Times New Roman")[d]
#let cc = text(font: "Times New Roman")[C]
#let LL = math.op(text(font: "Times New Roman")[L])
#let otherwise = text(font: "Times New Roman")[ngoài khoảng trên]
#let style(body) = {
  set document(title: meta.title, author: meta.student, keywords: (
    "Bài tập củng cố buổi 3",
    "Biến đổi Laplace",
    "22207056",
  ))
  set page(paper: "a4", margin: (
    top: 2cm,
    bottom: 2cm,
    left: 2.5cm,
    right: 2cm,
  ))
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    fill: ink,
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(justify: true, leading: 0.50em, spacing: 0.55em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set heading(numbering: none)
  show heading: h => block(above: 0.70em, below: 0.45em, sticky: true)[
    #set par(first-line-indent: 0pt)
    #text(weight: "bold", size: 13pt)[#h.body]
  ]
  // Chữ, số và biến dùng Times New Roman; Cambria Math cung cấp ký hiệu toán.
  set math.equation(numbering: none, supplement: [Phương trình])
  show math.equation: it => {
    set text(font: "Cambria Math", size: 13pt)
    show regex("[0-9]+|lim"): set text(font: "Times New Roman")
    it
  }
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: cap => {
    set par(first-line-indent: 0pt, justify: false)
    align(center)[
      #context text(weight: "bold")[#cap.supplement #cap.counter.display(
          cap.numbering,
        )]#cap.separator#cap.body
    ]
  }
  show link: set text(fill: blue)
  show link: underline
  body
}
#let segment(a, b, weight: 0.75pt) = place(top + left, line(
  start: a,
  end: b,
  stroke: weight + ink,
))
#let label(x, y, body) = place(top + left, dx: x, dy: y, body)
#let point(x, y) = place(top + left, dx: x - 1.6pt, dy: y - 1.6pt, circle(
  radius: 1.6pt,
  fill: ink,
))
#let pulse() = box(width: 100%, height: 2.60cm)[
  #segment((0.5cm, 1.8cm), (15.7cm, 1.8cm), weight: 0.5pt)
  #segment((3cm, 2.2cm), (3cm, 0.15cm), weight: 0.5pt)
  #segment((15.52cm, 1.72cm), (15.7cm, 1.8cm), weight: 0.5pt)
  #segment((15.52cm, 1.88cm), (15.7cm, 1.8cm), weight: 0.5pt)
  #segment((2.92cm, 0.33cm), (3cm, 0.15cm), weight: 0.5pt)
  #segment((3.08cm, 0.33cm), (3cm, 0.15cm), weight: 0.5pt)
  #let points = (
    (1cm, 1.8cm),
    (3cm, 1.8cm),
    (3cm, 0.55cm),
    (11.6cm, 0.55cm),
    (11.6cm, 1.8cm),
    (14.8cm, 1.8cm),
  )
  #for i in range(points.len() - 1) {
    segment(points.at(i), points.at(i + 1), weight: 1.35pt)
  }
  #label(3.3cm, 0.0cm, [$ss(tt)$])
  #label(2.35cm, 0.35cm, [1])
  #label(2.55cm, 1.95cm, [0])
  #label(11.45cm, 1.95cm, [3])
  #label(15.95cm, 1.65cm, [$tt$])
]
#let circuit() = box(width: 100%, height: 3.30cm)[
  #segment((1.3cm, 0.6cm), (3.2cm, 0.6cm))
  #segment((3.2cm, 0.6cm), (4.2cm, 0.2625cm))
  #point(3.2cm, 0.6cm)
  #point(4.5cm, 0.6cm)
  #segment((4.5cm, 0.6cm), (6.3cm, 0.6cm))
  #let zigzag = (
    (6.3cm, 0.6cm),
    (6.5cm, 0.45cm),
    (6.85cm, 0.75cm),
    (7.2cm, 0.45cm),
    (7.55cm, 0.75cm),
    (7.8cm, 0.6cm),
  )
  #for i in range(zigzag.len() - 1) { segment(zigzag.at(i), zigzag.at(i + 1)) }
  #segment((7.8cm, 0.6cm), (15.3cm, 0.6cm))
  #point(12.5cm, 0.6cm)
  #segment((12.5cm, 0.6cm), (12.5cm, 1.5cm))
  #segment((11.9cm, 1.5cm), (13.1cm, 1.5cm), weight: 1pt)
  #segment((11.9cm, 1.6875cm), (13.1cm, 1.6875cm), weight: 1pt)
  #segment((12.5cm, 1.6875cm), (12.5cm, 2.8875cm))
  #segment((1.3cm, 2.6625cm), (12.5cm, 2.6625cm))
  #point(12.5cm, 2.6625cm)
  #segment((11.9cm, 2.8875cm), (13.1cm, 2.8875cm))
  #segment((12.1cm, 3cm), (12.9cm, 3cm))
  #segment((12.3cm, 3.1125cm), (12.7cm, 3.1125cm))
  #segment((1.3cm, 0.6cm), (1.3cm, 1.425cm))
  #segment((0.75cm, 1.425cm), (1.85cm, 1.425cm), weight: 1pt)
  #segment((1.0cm, 1.6125cm), (1.6cm, 1.6125cm), weight: 1pt)
  #segment((1.3cm, 1.6125cm), (1.3cm, 2.6625cm))
  #segment((9.1cm, 0.3cm), (10.4cm, 0.3cm))
  #segment((10.2cm, 0.24cm), (10.4cm, 0.3cm))
  #segment((10.2cm, 0.36cm), (10.4cm, 0.3cm))
  #label(3.55cm, 0cm, [$KK$])
  #label(6.80cm, 0cm, [$RR$])
  #label(8.1cm, 0cm, [$ii(tt)$])
  #label(13.5cm, 1.425cm, [$CC$])
  #label(14.0cm, 0cm, [$VV_cc (tt)$])
  #label(0.20cm, 1.425cm, [$VV$])
  #label(1.95cm, 1.1625cm, [+])
  #label(13.6cm, 0.7875cm, [+])
  #label(13.6cm, 2.1cm, [−])
]
