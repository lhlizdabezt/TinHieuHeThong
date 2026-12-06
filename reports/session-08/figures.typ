#import "format.typ": cc, il, kk, rr, tt, vi, vv

#let wire(x1, y1, x2, y2, stroke: 0.85pt + black) = place(
  top + left,
  line(start: (x1 * 1cm, y1 * 1cm), end: (x2 * 1cm, y2 * 1cm), stroke: stroke),
)

#let label-at(x, y, body, size: 11.5pt) = place(
  top + left,
  dx: x * 1cm,
  dy: y * 1cm,
  text(size: size, body),
)

#let node(x, y, radius: 0.055, open: false) = place(
  top + left,
  dx: (x - radius) * 1cm,
  dy: (y - radius) * 1cm,
  circle(
    radius: radius * 1cm,
    fill: if open { white } else { black },
    stroke: if open { 0.75pt + black } else { none },
  ),
)

#let arrow(x1, y1, x2, y2, stroke: 0.7pt + black) = {
  let length = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
  let ux = (x2 - x1) / length
  let uy = (y2 - y1) / length
  let ax = x2 - 0.17 * ux
  let ay = y2 - 0.17 * uy
  wire(x1, y1, x2, y2, stroke: stroke)
  wire(ax - 0.075 * uy, ay + 0.075 * ux, x2, y2, stroke: stroke)
  wire(ax + 0.075 * uy, ay - 0.075 * ux, x2, y2, stroke: stroke)
}

#let resistor(x1, y1, x2, y2, vertical: false) = {
  let x = (x1 + x2) / 2
  let y = (y1 + y2) / 2
  let shape = (
    (-0.43, 0),
    (-0.31, -0.13),
    (-0.19, 0.13),
    (-0.06, -0.13),
    (0.06, 0.13),
    (0.19, -0.13),
    (0.31, 0.13),
    (0.43, 0),
  )
  let points = (
    ((x1, y1),)
      + shape.map(((u, v)) => {
        if vertical { (x + v, y + u) } else { (x + u, y + v) }
      })
      + ((x2, y2),)
  )
  for (start, end) in points.slice(0, -1).zip(points.slice(1)) {
    wire(..start, ..end)
  }
}

#let capacitor(x, y1, y2) = {
  let y = (y1 + y2) / 2
  wire(x, y1, x, y - 0.085)
  wire(x - 0.24, y - 0.085, x + 0.24, y - 0.085)
  wire(x - 0.24, y + 0.085, x + 0.24, y + 0.085)
  wire(x, y + 0.085, x, y2)
}

#let source(x, y1, y2) = {
  let y = (y1 + y2) / 2
  wire(x, y1, x, y - 0.30)
  node(x, y, radius: 0.30, open: true)
  wire(x, y + 0.30, x, y2)
  wire(x - 0.075, y - 0.11, x + 0.075, y - 0.11, stroke: 0.65pt + black)
  wire(x, y - 0.185, x, y - 0.035, stroke: 0.65pt + black)
  wire(x - 0.075, y + 0.12, x + 0.075, y + 0.12, stroke: 0.65pt + black)
}

#let ground(x, y) = {
  wire(x, y, x, y + 0.16)
  wire(x - 0.21, y + 0.16, x + 0.21, y + 0.16)
  wire(x - 0.13, y + 0.24, x + 0.13, y + 0.24)
  wire(x - 0.055, y + 0.32, x + 0.055, y + 0.32)
}

#let switching-circuit = block(width: 16.5cm, height: 4.00cm)[
  #wire(0.96, 0.79, 4.35, 0.79)
  #wire(2.79, 1.58, 4.35, 1.58)
  #source(0.96, 0.79, 3.45)
  #source(2.79, 1.58, 3.45)
  #wire(0.96, 3.45, 14.94, 3.45)
  #wire(4.35, 1.58, 5.49, 1.11)
  #wire(4.35, 0.79, 5.49, 1.11, stroke: (
    paint: black,
    thickness: 0.7pt,
    dash: "dashed",
  ))
  #resistor(5.49, 1.11, 10.03, 1.11)
  #resistor(10.03, 1.11, 14.94, 1.11)
  #resistor(10.03, 1.11, 10.03, 3.45, vertical: true)
  #capacitor(14.94, 1.11, 3.45)
  #ground(14.94, 3.45)
  #node(4.35, 0.79, radius: 0.069, open: true)
  #node(4.35, 1.58, radius: 0.069, open: true)
  #node(5.49, 1.11)
  #node(10.03, 1.11)
  #node(2.79, 3.45)
  #node(10.03, 3.45)
  #node(14.94, 3.45)
  #label-at(0.24, 1.90, $vv_2$)
  #label-at(2.05, 2.30, $vv_1$)
  #label-at(4.69, 0.13, $kk$)
  #label-at(4.27, 0.36, $2$)
  #label-at(4.24, 1.71, $0$)
  #label-at(5.39, 0.62, $1$)
  #label-at(7.56, 0.55, $rr_1$)
  #label-at(10.28, 2.07, $rr_2$)
  #label-at(12.27, 0.55, $rr_3$)
  #label-at(15.49, 2.11, $cc$)
  #label-at(9.91, 0.56, [A])
  #arrow(6.04, 1.61, 7.16, 1.61)
  #label-at(6.41, 1.69, $il_1$)
  #arrow(9.51, 2.15, 9.51, 2.93)
  #label-at(9.09, 2.36, $il_2$)
  #arrow(12.99, 1.61, 14.06, 1.61)
  #label-at(13.29, 1.69, $il_3$)
  #label-at(14.32, 1.78, [+], size: 10.5pt)
  #label-at(13.95, 2.08, $vi_"C"$)
  #label-at(14.32, 2.51, [−], size: 10.5pt)
]

#let rc-ladder = block(width: 16.5cm, height: 3.00cm)[
  #resistor(1.36, 0.80, 7.05, 0.80)
  #resistor(7.05, 0.80, 12.69, 0.80)
  #wire(12.69, 0.80, 15.14, 0.80)
  #resistor(7.05, 0.80, 7.05, 2.56, vertical: true)
  #capacitor(12.69, 0.80, 2.56)
  #wire(7.05, 2.56, 12.69, 2.56)
  #ground(7.05, 2.56)
  #node(1.36, 0.80, radius: 0.078, open: true)
  #node(7.05, 0.80)
  #node(12.69, 0.80)
  #node(7.05, 2.56)
  #node(15.14, 0.80, radius: 0.078, open: true)
  #label-at(0.00, 0.66, $vi_("i")(tt)$)
  #label-at(15.39, 0.66, $vi_("o")(tt)$)
  #label-at(4.01, 0.27, $rr_1$)
  #label-at(7.30, 1.51, $rr_2$)
  #label-at(9.70, 0.27, $rr_3$)
  #label-at(12.99, 1.51, $cc$)
  #label-at(6.92, 0.27, [A])
  #arrow(10.97, 1.24, 12.02, 1.24)
  #label-at(11.32, 1.33, $il_3$)
]

#let input-wave = block(width: 16.5cm, height: 2.57cm)[
  #let axis = 0.65pt + black
  #let pulse = 1.25pt + black
  #let guide = (paint: luma(60%), thickness: 0.55pt, dash: "dashed")
  #let x0 = 3.95
  #let dx = 1.88
  #let x1 = x0 + dx
  #let x3 = x0 + 3 * dx
  #let x5 = x0 + 5 * dx
  #let y0 = 2.05
  #let y1 = 1.45
  #let y2 = 0.85
  #arrow(0.97, y0, 15.49, y0, stroke: axis)
  #arrow(x0, 2.22, x0, 0.27, stroke: axis)
  #wire(x0, y1, x1, y1, stroke: guide)
  #wire(x0 - 0.10, y1, x0, y1, stroke: axis)
  #wire(x0 - 0.10, y2, x0, y2, stroke: axis)
  #wire(1.18, y0, x0, y0, stroke: pulse)
  #wire(x0, y0, x0, y2, stroke: pulse)
  #wire(x0, y2, x1, y2, stroke: pulse)
  #wire(x1, y2, x1, y1, stroke: pulse)
  #wire(x1, y1, x3, y1, stroke: pulse)
  #wire(x3, y1, x3, y0, stroke: pulse)
  #wire(x3, y0, 14.57, y0, stroke: pulse)
  #for x in (x1, x3, x5) {
    wire(x, y0, x, y0 + 0.12, stroke: axis)
  }
  #label-at(x0 + 0.24, 0.13, [$vi_("i")(tt)$ (V)])
  #label-at(15.67, 1.92, $tt$)
  #label-at(x0 - 0.35, y2 - 0.14, $2$)
  #label-at(x0 - 0.35, y1 - 0.14, $1$)
  #label-at(x0 - 0.32, y0 + 0.19, $0$)
  #label-at(x1 - 0.08, y0 + 0.19, $1$)
  #label-at(x3 - 0.08, y0 + 0.19, $3$)
  #label-at(x5 - 0.08, y0 + 0.19, $5$)
]
