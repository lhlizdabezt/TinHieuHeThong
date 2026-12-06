#let meta = (
  title: "Bài tập củng cố buổi 1 - Tín hiệu và hệ thống",
  university: "TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN",
  faculty: "KHOA ĐIỆN TỬ - VIỄN THÔNG",
  course: "Tín hiệu và hệ thống",
  class: "25DTV_DKD2",
  lecturer: "ThS. TRẦN XUÂN TÂN",
  student: "Lương Hải Long",
  id: "22207056",
)
#let ink = rgb("#111318")
#let rule = 0.55pt + ink
#let letter(body) = text(font: "Times New Roman", style: "italic", body)
#let aa = letter[A]
#let ss = letter[s]
#let tt = letter[t]
#let TT = letter[T]
#let uu = letter[u]
#let kk = letter[k]
#let xx = letter[x]
#let ab = letter[a]
#let bb = letter[b]
#let dd = text(font: "Times New Roman")[d]
#let tb = text(font: "Times New Roman")[tb]
#let hd = text(font: "Times New Roman")[hd]
#let rms = text(font: "Times New Roman")[RMS]
#let outside = text(font: "Times New Roman")[ngoài khoảng trên]
#let style(body) = {
  set document(title: meta.title, author: meta.student, keywords: (
    "Tín hiệu và hệ thống",
    "Bài tập củng cố buổi 1",
    "22207056",
  ))
  set page(paper: "a4", margin: (
    top: 2cm,
    bottom: 2cm,
    left: 2.5cm,
    right: 2cm,
  ))
  set text(font: "Times New Roman", size: 13pt, lang: "vi", fill: ink)
  set par(
    justify: true,
    leading: 0.55em,
    spacing: 0.75em,
    first-line-indent: 0pt,
  )
  set heading(numbering: none)
  show heading: it => block(above: 0.9em, below: 0.55em, sticky: true)[#text(
    weight: "bold",
    size: 13pt,
  )[#it.body]]
  set math.equation(numbering: "(1)", supplement: [Phương trình])
  show math.equation: it => {
    set text(font: "Cambria Math", size: 13pt)
    show regex("[0-9]+|tb|hd|RMS|d"): set text(font: "Times New Roman")
    it
  }
  set table(inset: (x: 6pt, y: 6pt), stroke: 0.45pt + ink)
  body
}
#let step(title) = block(
  above: 0.9em,
  below: 0.45em,
  sticky: true,
)[#strong[#title]]
#let answer(body) = block(
  width: 100%,
  inset: (x: 8pt, y: 8pt),
  stroke: rule,
  breakable: false,
)[#body]
#let eq(body) = math.equation(body, block: true, numbering: none)
#let graph-label(x, y, body) = place(top + left, dx: x, dy: y, body)
#let segment(a, b, stroke: rule) = place(top + left, line(
  start: a,
  end: b,
  stroke: stroke,
))
#let graph-one() = box(width: 14cm, height: 3.20cm)[
  #segment((0.3cm, 2.15cm), (13.0cm, 2.15cm), stroke: 0.7pt + ink)
  #segment((1.0cm, 3.05cm), (1.0cm, 0.25cm), stroke: 0.7pt + ink)
  #segment((12.82cm, 2.05cm), (13.0cm, 2.15cm))
  #segment((12.82cm, 2.25cm), (13.0cm, 2.15cm))
  #segment((0.90cm, 0.43cm), (1.0cm, 0.25cm))
  #segment((1.10cm, 0.43cm), (1.0cm, 0.25cm))
  #let points = (
    (1.0cm, 2.15cm),
    (1.0cm, 0.85cm),
    (3.6cm, 0.85cm),
    (3.6cm, 2.8cm),
    (6.2cm, 2.8cm),
    (6.2cm, 0.85cm),
    (8.8cm, 0.85cm),
    (8.8cm, 2.8cm),
    (11.4cm, 2.8cm),
    (11.4cm, 0.85cm),
  )
  #for i in range(points.len() - 1) {
    segment(points.at(i), points.at(i + 1), stroke: 1.4pt + ink)
  }
  #graph-label(0.35cm, 0.55cm, [2])
  #graph-label(0.10cm, 2.55cm, [−1])
  #graph-label(1.15cm, 2.25cm, [0])
  #graph-label(3.63cm, 2.25cm, [$TT "/" 2$])
  #graph-label(6.25cm, 2.25cm, [$TT$])
  #graph-label(8.85cm, 2.25cm, [$3 TT "/" 2$])
  #graph-label(11.45cm, 2.25cm, [$2 TT$])
  #graph-label(1.20cm, 0.0cm, [$ss(tt)$])
  #graph-label(13.15cm, 2.05cm, [$tt$])
]
#let graph-two(levels, knots) = box(width: 14cm, height: 3.65cm)[
  #let xpos(t) = (1.0 + (t + 5) * 1.2) * 1cm
  #let ypos(s) = (1.95 - s * 0.43) * 1cm
  #segment((0.45cm, 1.95cm), (12.75cm, 1.95cm), stroke: 0.6pt + ink)
  #segment((xpos(0), 3.10cm), (xpos(0), 0.13cm), stroke: 0.6pt + ink)
  #segment((12.57cm, 1.85cm), (12.75cm, 1.95cm))
  #segment((12.57cm, 2.05cm), (12.75cm, 1.95cm))
  #let points = ((xpos(-5), ypos(0)),)
  #for (i, knot) in knots.enumerate() {
    points.push((xpos(knot), ypos(levels.at(i))))
    points.push((xpos(knot), ypos(levels.at(i + 1))))
  }
  #points.push((xpos(4), ypos(0)))
  #for i in range(points.len() - 1) {
    segment(points.at(i), points.at(i + 1), stroke: 1.4pt + ink)
  }
  #for v in range(-4, 4) { graph-label(xpos(v) - 0.10cm, 3.02cm, [#v]) }
  #for v in (-2, -1, 1, 2, 3) {
    graph-label(xpos(0) + 0.10cm, ypos(v) - 0.22cm, [#v])
  }
  #graph-label(xpos(0) + 0.2cm, 0.0cm, [$ss(tt)$])
  #graph-label(12.9cm, 1.85cm, [$tt$])
]
