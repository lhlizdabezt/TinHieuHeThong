#let letter(body) = text(font: "Times New Roman", style: "italic", body)
#let rr = letter[R]
#let cc = letter[C]
#let kk = letter[K]
#let vv = letter[V]
#let vi = letter[v]
#let ii = letter[I]
#let il = letter[i]
#let hh = letter[H]
#let ss = letter[s]
#let tt = letter[t]
#let uu = letter[u]
#let ee = letter[e]
#let tc = letter[τ]

#let volt = text[V]
#let ampere = text[A]
#let farad = text[F]
#let ohm = text[Ω]

#let assignment(body) = {
  set document(
    title: "Bài tập củng cố buổi 8 – Tín hiệu và hệ thống",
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
    spacing: 1.20em,
    first-line-indent: (amount: 1.25cm, all: true),
  )
  show heading: item => block(
    above: if item.level == 1 { 0.64em } else { 0.46em },
    below: 0.38em,
    sticky: true,
  )[
    #set par(first-line-indent: 0pt, justify: false)
    #text(13pt, weight: "bold", item.body)
  ]

  show link: set text(fill: blue)
  show link: underline
  show ref: set text(fill: blue)

  // Use OpenType MATH metrics while drawing text glyphs in Times New Roman.
  show math.equation.where(block: true): set block(above: 0.42em, below: 0.55em)
  show math.equation: equation => {
    set text(font: "Cambria Math")
    show regex("."): set text(font: "Times New Roman")
    equation
  }

  set figure(gap: 0.32em, supplement: [Hình])
  set figure.caption(separator: [: ])
  show figure.caption: caption => [
    #set par(first-line-indent: 0pt, justify: true)
    #context text(size: 10.8pt)[
      #strong[#caption.supplement #caption.counter.display(
          caption.numbering,
        )]#caption.separator#caption.body
    ]
    #v(0.10cm)
  ]
  body
}
