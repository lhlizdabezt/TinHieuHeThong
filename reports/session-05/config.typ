#let letter(x) = text(font: "Times New Roman", style: "italic", x)
#let RR = letter[R]
#let VV = letter[V]
#let II = letter[I]
#let YY = letter[Y]
#let UU = letter[U]
#let ii = letter[i]
#let oo = letter[o]
#let aa = letter[A]
#let bb = letter[B]
#let kk = letter[k]
#let ohm = text(font: "Times New Roman")[Ω]
#let unitv = text(font: "Times New Roman")[V]
#let unita = text(font: "Times New Roman")[A]
#let eqr = text(font: "Times New Roman")[eq]

#let style(body) = {
  set document(
    title: "Session 5 – Signals and Systems",
    author: "Luong Hai Long",
  )
  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
    footer: context align(right)[#counter(page).display()],
  )
  set text(
    font: "Times New Roman",
    size: 12pt,
    lang: "en", region: "US",
    overhang: false,
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(
    justify: false,
    leading: 0.50em,
    spacing: 0.55em,
    first-line-indent: 0pt,
  )
  show link: set text(fill: rgb("#0B4DBB"))
  show link: underline
  set heading(numbering: none)
  show heading: h => block(above: 0.65em, below: 0.4em, sticky: true)[
    #set par(first-line-indent: 0pt)
    #text(weight: "bold", size: 12pt)[#h.body]
  ]
  set math.equation(numbering: none)
  show math.equation.where(block: true): set block(above: 0.4em, below: 0.5em)
  show math.equation: it => {
    set text(font: "Cambria Math", size: 12pt)
    show regex("."): set text(font: "Times New Roman")
    it
  }
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: cap => {
    set par(first-line-indent: 0pt, justify: false)
    context text(font: "Times New Roman", size: 10.8pt)[
      #strong[#cap.supplement #cap.counter.display(
          cap.numbering,
        )]#cap.separator#cap.body
    ]
    v(0.10cm)
  }
  body
}
