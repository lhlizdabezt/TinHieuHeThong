#let letter(body) = text(font: "Times New Roman", style: "italic", body)
#let rr = letter[R]
#let vv = letter[V]
#let ii = letter[I]
#let jj = letter[J]
#let aa = letter[A]
#let bb = letter[B]
#let cc = letter[C]
#let ohm = text[Ω]
#let unitv = text[V]
#let unita = text[A]

#let style(body) = {
  set document(
    title: "Session 6 – Signals and Systems",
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
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )
  set par(
    justify: false,
    leading: 0.50em,
    spacing: 0.55em,
    first-line-indent: 0pt,
  )
  set heading(numbering: none)
  show heading: h => block(above: 0.65em, below: 0.4em, sticky: true)[
    #set par(first-line-indent: 0pt)
    #text(size: 12pt, weight: "bold", h.body)
  ]
  show math.equation.where(block: true): set block(above: 0.40em, below: 0.50em)
  // Cambria Math provides OpenType math metrics. The PDF glyphs are Times New Roman.
  show math.equation: equation => {
    set text(font: "Cambria Math")
    show regex("."): set text(font: "Times New Roman")
    equation
  }
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: cap => [
    #set par(first-line-indent: 0pt, justify: false)
    #context text(size: 10.8pt)[
      #strong[#cap.supplement #cap.counter.display(
          cap.numbering,
        )]#cap.separator#cap.body
    ]
    #v(0.10cm)
  ]
  body
}
