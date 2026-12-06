#import "config.typ": *

#let seg(x1, y1, x2, y2, weight: 0.85pt) = place(top + left, line(
  start: (x1 * 1cm, y1 * 1cm),
  end: (x2 * 1cm, y2 * 1cm),
  stroke: weight + black,
))

#let lab(x, y, body) = place(
  top + left,
  dx: x * 1cm,
  dy: y * 1cm,
  text(size: 11.5pt, body),
)

#let mark(x, y, radius, filled: false) = place(
  top + left,
  dx: (x - radius) * 1cm,
  dy: (y - radius) * 1cm,
  circle(
    radius: radius * 1cm,
    stroke: if filled { none } else { 0.85pt },
    fill: if filled { black } else { none },
  ),
)

#let arrow(x1, y1, x2, y2) = {
  seg(x1, y1, x2, y2, weight: 0.65pt)
  if x1 == x2 {
    let d = if y2 > y1 { 1 } else { -1 }
    seg(x2 - 0.08, y2 - d * 0.15, x2, y2, weight: 0.65pt)
    seg(x2 + 0.08, y2 - d * 0.15, x2, y2, weight: 0.65pt)
  } else {
    let d = if x2 > x1 { 1 } else { -1 }
    seg(x2 - d * 0.15, y2 - 0.08, x2, y2, weight: 0.65pt)
    seg(x2 - d * 0.15, y2 + 0.08, x2, y2, weight: 0.65pt)
  }
}

#let zigzag(x, y, vertical: false) = {
  let shape = (
    (-0.49, 0),
    (-0.35, -0.13),
    (-0.21, 0.13),
    (-0.07, -0.13),
    (0.07, 0.13),
    (0.21, -0.13),
    (0.35, 0.13),
    (0.49, 0),
  )
  for k in range(shape.len() - 1) {
    let (u, v) = shape.at(k)
    let (a, b) = shape.at(k + 1)
    if vertical { seg(x + v, y + u, x + b, y + a) } else {
      seg(x + u, y + v, x + a, y + b)
    }
  }
}

#let rh(x1, x2, y, index) = {
  let x = (x1 + x2) / 2
  seg(x1, y, x - 0.49, y)
  zigzag(x, y)
  seg(x + 0.49, y, x2, y)
  lab(x - 0.77, y - 0.60, [$rr_#index = 5 ohm$])
  arrow(x - 0.48, y + 0.36, x + 0.47, y + 0.36)
  lab(x - 0.25, y + 0.51, [$ii_(rr_#index)$])
}

#let rv(x, y1, y2, y, index) = {
  seg(x, y1, x, y - 0.49)
  zigzag(x, y, vertical: true)
  seg(x, y + 0.49, x, y2)
  lab(x + 0.26, y - 0.20, [$rr_#index = 5 ohm$])
  arrow(x - 0.42, y - 0.40, x - 0.42, y + 0.40)
  lab(x - 1.00, y - 0.20, [$ii_(rr_#index)$])
}

#let current-up(x, y1, y2, y, index, value) = {
  seg(x, y1, x, y - 0.37)
  mark(x, y, 0.37)
  arrow(x, y + 0.21, x, y - 0.22)
  seg(x, y + 0.37, x, y2)
  lab(x + 0.29, y + 0.46, [$ii_#index = #value unita$])
}

#let voltage-up(x, y1, y2, y, index, value) = {
  seg(x, y1, x, y - 0.49)
  mark(x, y, 0.49)
  lab(x - 0.11, y - 0.35, [+])
  lab(x - 0.11, y + 0.03, [−])
  seg(x, y + 0.49, x, y2)
  lab(x + 0.62, y - 0.20, [$vv_#index = #value unitv$])
}

#let loop-mark(x, y, index) = {
  let point(a) = (x + 0.66 + 0.66 * calc.cos(a), y + 0.27 + 0.32 * calc.sin(a))
  for a in range(30, 330, step: 15) {
    seg(..point(a * 1deg), ..point((a + 15) * 1deg), weight: 0.65pt)
  }
  let (ex, ey) = point(330deg)
  seg(ex - 0.17, ey - 0.01, ex, ey, weight: 0.65pt)
  seg(ex - 0.06, ey - 0.14, ex, ey, weight: 0.65pt)
  lab(x + 0.49, y + 0.07, [$jj_#index$])
}

#let node-circuit() = block(width: 100%, height: 5.55cm)[
  #let (a, b, top-y, bottom-y) = (7.65, 12.25, 2.08, 4.75)
  #seg(0.65, top-y, a, top-y)
  #seg(b, top-y, 14.55, top-y)
  #seg(0.65, bottom-y, 14.55, bottom-y)
  #seg(a, top-y, a, 0.77)
  #seg(b, top-y, b, 0.77)
  #seg(a, 0.77, 9.58, 0.77)
  #seg(10.32, 0.77, b, 0.77)
  #mark(9.95, 0.77, 0.37)
  #arrow(10.17, 0.77, 9.73, 0.77)
  #lab(9.23, 0.05, [$ii_3 = 4 unita$])
  #rh(a, b, top-y, 3)
  #rv(3.38, top-y, bottom-y, 3.53, 1)
  #rv(a, top-y, bottom-y, 3.53, 2)
  #rv(b, top-y, bottom-y, 3.53, 4)
  #current-up(0.65, top-y, bottom-y, 3.53, 1, 2)
  #current-up(5.60, top-y, bottom-y, 3.53, 2, 3)
  #current-up(14.55, top-y, bottom-y, 3.53, 4, 5)
  #for x in (3.38, 5.60, a, b) {
    mark(x, top-y, 0.055, filled: true)
    mark(x, bottom-y, 0.055, filled: true)
  }
  #lab(a - 0.44, top-y - 0.40, [A])
  #lab(b + 0.17, top-y - 0.40, [B])
  #seg(a, bottom-y, a, 5.01)
  #seg(a - 0.25, 5.01, a + 0.25, 5.01)
  #seg(a - 0.16, 5.11, a + 0.16, 5.11)
  #seg(a - 0.07, 5.21, a + 0.07, 5.21)
  #lab(a + 0.33, 4.86, [C (0 V)])
]

#let mesh-circuit() = block(width: 100%, height: 6.05cm)[
  #let (left-x, mid, right-x, middle-y, bottom-y) = (
    0.82,
    7.55,
    13.77,
    2.04,
    5.69,
  )
  #rh(left-x, mid, middle-y, 1)
  #rh(mid, right-x, middle-y, 3)
  #seg(left-x, bottom-y, right-x, bottom-y)
  #seg(mid, middle-y, mid, 0.68)
  #seg(right-x, middle-y, right-x, 0.68)
  #seg(mid, 0.68, 10.15, 0.68)
  #mark(10.66, 0.68, 0.51)
  #seg(11.17, 0.68, right-x, 0.68)
  #lab(10.32, 0.48, [+])
  #lab(10.81, 0.48, [−])
  #lab(11.31, 0.17, [$vv_3 = 20 unitv$])
  #rv(mid, middle-y, 3.72, 3.02, 2)
  #rv(right-x, middle-y, 3.72, 3.02, 4)
  #voltage-up(left-x, middle-y, bottom-y, 4.53, 1, 10)
  #voltage-up(mid, 3.72, bottom-y, 4.53, 2, 15)
  #voltage-up(right-x, 3.72, bottom-y, 4.53, 4, 25)
  #for (x, y) in ((mid, middle-y), (right-x, middle-y), (mid, bottom-y)) {
    mark(x, y, 0.055, filled: true)
  }
  #loop-mark(3.59, 3.65, 1)
  #loop-mark(10.03, 3.65, 2)
  #loop-mark(8.37, 0.96, 3)
]
