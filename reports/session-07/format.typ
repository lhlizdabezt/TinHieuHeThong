#let letter(body) = text(font: "Times New Roman", style: "italic", body)
#let rr = letter[R]
#let vv = letter[V]
#let ii = letter[I]
#let cc = letter[C]
#let ll = letter[L]
#let ee = letter[E]
#let zz = letter[Z]
#let vc = letter[v]
#let il = letter[i]
#let ss = letter[s]
#let tt = letter[t]
#let kk = letter[k]
#let switchletter = letter[K]
#let uu = letter[u]
#let parres = math.class("relation", text(font: "Times New Roman", "‖"))

#let matrix-bracket(sign, stretch) = math.class(
  if sign == "[" { "opening" } else { "closing" },
  box(
    baseline: 23% - 0.24em,
    scale(y: stretch, reflow: true, text(font: "Times New Roman", sign)),
  ),
)

#let matrix(stretch: 240%, ..entries) = (
  matrix-bracket("[", stretch) + h(0.11em) +
  math.mat(delim: none, ..entries) + h(0.11em) +
  matrix-bracket("]", stretch)
)

#let cited(n) = link(label("lecture-" + str(n)))[#text("[" + str(n) + "]")]
#let volt = text[V]
#let amp = text[A]
#let ohm = text[Ω]

#let assignment-style(body) = {
  set document(
    title: "Bài tập củng cố buổi 7 – Tín hiệu và hệ thống",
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
  set par(
    justify: true,
    leading: 0.50em,
    spacing: 0.55em,
    first-line-indent: (amount: 1.25cm, all: true),
  )
  set heading(numbering: none)
  show heading: h => block(above: 0.68em, below: 0.42em, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 13pt, weight: "bold", h.body)
  ]
  show link: set text(fill: blue)
  show link: underline
  show ref: set text(fill: blue)

  show math.equation.where(block: true): set block(above: 0.42em, below: 0.55em)
  show math.equation: equation => {
    set text(font: "Cambria Math")
    show regex("."): set text(font: "Times New Roman")
    equation
  }

  set figure(gap: 0.32em, supplement: [Hình])
  set figure.caption(separator: [: ])
  show figure.caption: cap => [
    #set par(first-line-indent: 0pt, justify: true)
    #context text(size: 10.8pt)[
      #strong[#cap.supplement #cap.counter.display(cap.numbering)]#cap.separator#cap.body
    ]
    #v(0.10cm)
  ]
  body
}

