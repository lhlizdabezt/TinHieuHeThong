#let meta = (
  title: "Bài tập củng cố buổi 2 — Tín hiệu và hệ thống",
  university: "TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN",
  faculty: "KHOA ĐIỆN TỬ – VIỄN THÔNG",
  course: "Tín hiệu và hệ thống",
  class: "25DTV_DKD2",
  lecturer: "ThS. TRẦN XUÂN TÂN",
  student: "Lương Hải Long",
  id: "22207056",
)
#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let rule = 0.55pt + ink
#let letter(body) = text(font: "Times New Roman", style: "italic", body)
#let xx = letter[x]
#let yy = letter[y]
#let tt = letter[t]
#let aa = letter[a]
#let bb = letter[b]
#let kk = letter[k]
#let ww = letter[w]
#let ff = letter[f]
#let ss = letter[s]
#let HH = letter[H]
#let XX = letter[X]
#let YY = letter[Y]
#let dd = text(font: "Times New Roman")[d]
#let eps = text(font: "Times New Roman", style: "italic")[ε]
#let tau = text(font: "Times New Roman", style: "italic")[τ]
#let every = text(font: "Times New Roman")[với mọi]
#let initial = text(font: "Times New Roman")[đ]
#let style(body) = {
  set document(title: meta.title, author: meta.student, keywords: (
    "Tín hiệu và hệ thống",
    "Bài tập củng cố buổi 2",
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
  set par(justify: true, leading: 0.50em, spacing: 0.70em, first-line-indent: (
    amount: 1.25cm,
    all: true,
  ))
  set heading(numbering: none)
  show heading: it => block(above: 0.7em, below: 0.55em, sticky: true)[
    #set par(first-line-indent: 0pt)
    #text(weight: "bold", size: 13pt)[#it.body]
  ]
  set math.equation(numbering: "(1)", supplement: [Phương trình])
  // Times New Roman không có bảng OpenType MATH; Cambria Math chỉ cung cấp
  // ký hiệu và bố trí toán. Chữ, số và biến được giữ bằng Times New Roman.
  show math.equation: it => {
    set text(font: "Cambria Math", size: 13pt)
    show regex("[0-9]+|d|lim"): set text(font: "Times New Roman")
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
  show link: it => text(fill: blue, underline(it))
  body
}
#let step(title) = block(above: 0.75em, below: 0.40em, sticky: true)[
  #set par(first-line-indent: 0pt)
  #strong[#title]
]
#let eq(body) = math.equation(body, block: true, numbering: none)
#let answer(body) = block(
  width: 100%,
  inset: 9pt,
  stroke: rule,
  breakable: false,
)[
  #body
]
#let system-diagram() = block(width: 100%, inset: (y: 8pt))[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, 0.45fr, 2.3fr, 0.45fr, 1fr),
    align: center + horizon,
    [$xx(tt)$],
    [$arrow.r$],
    rect(width: 100%, inset: 9pt, stroke: 0.8pt + ink)[
      #align(center)[#eq($3 frac(dd xx, dd tt) + 5 xx$)]
    ],
    [$arrow.r$],
    [$yy(tt)$],
  )
]
