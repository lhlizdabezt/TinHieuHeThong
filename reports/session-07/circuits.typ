#import "format.typ": rr, vv, ii, ll, cc, ee, ss, volt, amp, ohm

#let seg(x1, y1, x2, y2, weight: 0.85pt) = place(top + left, line(
  start: (x1 * 1cm, y1 * 1cm),
  end: (x2 * 1cm, y2 * 1cm),
  stroke: weight + black,
))

#let lab(x, y, body, size: 11.5pt) = place(
  top + left,
  dx: x * 1cm,
  dy: y * 1cm,
  text(size: size, body),
)

#let mark(x, y, radius, filled: false) = place(
  top + left,
  dx: (x - radius) * 1cm,
  dy: (y - radius) * 1cm,
  circle(
    radius: radius * 1cm,
    stroke: if filled { none } else { 0.80pt + black },
    fill: if filled { black } else { white },
  ),
)

#let dot(x, y) = mark(x, y, 0.05, filled: true)

#let ground(x, y) = {
  seg(x, y, x, y + 0.18)
  seg(x - 0.21, y + 0.18, x + 0.21, y + 0.18)
  seg(x - 0.13, y + 0.26, x + 0.13, y + 0.26)
  seg(x - 0.055, y + 0.34, x + 0.055, y + 0.34)
}

#let arrow(x1, y1, x2, y2) = {
  let length = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
  let ux = (x2 - x1) / length
  let uy = (y2 - y1) / length
  let ax = x2 - 0.15 * ux
  let ay = y2 - 0.15 * uy
  seg(x1, y1, x2, y2, weight: 0.65pt)
  seg(ax - 0.075 * uy, ay + 0.075 * ux, x2, y2, weight: 0.65pt)
  seg(ax + 0.075 * uy, ay - 0.075 * ux, x2, y2, weight: 0.65pt)
}

#let zigzag(x, y, vertical: false) = {
  let shape = (
    (-0.42, 0), (-0.30, -0.115), (-0.18, 0.115), (-0.06, -0.115),
    (0.06, 0.115), (0.18, -0.115), (0.30, 0.115), (0.42, 0),
  )
  for k in range(shape.len() - 1) {
    let (u, v) = shape.at(k)
    let (a, b) = shape.at(k + 1)
    if vertical { seg(x + v, y + u, x + b, y + a) } else {
      seg(x + u, y + v, x + a, y + b)
    }
  }
}

#let rh(x1, x2, y, x) = {
  seg(x1, y, x - 0.42, y)
  zigzag(x, y)
  seg(x + 0.42, y, x2, y)
}

#let rv(x, y1, y2, y) = {
  seg(x, y1, x, y - 0.42)
  zigzag(x, y, vertical: true)
  seg(x, y + 0.42, x, y2)
}

#let cap-v(x, y1, y2, y) = {
  seg(x, y1, x, y - 0.085)
  seg(x - 0.20, y - 0.085, x + 0.20, y - 0.085)
  seg(x - 0.20, y + 0.085, x + 0.20, y + 0.085)
  seg(x, y + 0.085, x, y2)
}

#let coil(x, y, vertical: false) = {
  let point(k, a) = {
    let u = k * 0.24 - 0.36 - 0.12 * calc.cos(a)
    let v = -0.14 * calc.sin(a)
    if vertical { (x + v, y + u) } else { (x + u, y + v) }
  }
  for k in range(4) {
    for a in range(0, 180, step: 15) {
      seg(..point(k, a * 1deg), ..point(k, (a + 15) * 1deg))
    }
  }
}

#let coil-h(x1, x2, y, x) = {
  seg(x1, y, x - 0.48, y)
  coil(x, y)
  seg(x + 0.48, y, x2, y)
}

#let coil-v(x, y1, y2, y) = {
  seg(x, y1, x, y - 0.48)
  coil(x, y, vertical: true)
  seg(x, y + 0.48, x, y2)
}

#let voltage-v(x, y1, y2, y, reverse: false) = {
  seg(x, y1, x, y - 0.34)
  mark(x, y, 0.34)
  lab(x - 0.096, y - 0.305, if reverse { [−] } else { [+] }, size: 10pt)
  lab(x - 0.096, y - 0.005, if reverse { [+] } else { [−] }, size: 10pt)
  seg(x, y + 0.34, x, y2)
}

#let voltage-h(x1, x2, y, x) = {
  seg(x1, y, x - 0.38, y)
  mark(x, y, 0.38)
  lab(x - 0.280, y - 0.163, [−], size: 10pt)
  lab(x + 0.085, y - 0.163, [+], size: 10pt)
  seg(x + 0.38, y, x2, y)
}

#let loop-current(x, y, body) = {
  let point(a) = (x + 0.69 * calc.cos(a), y + 0.39 * calc.sin(a))
  for a in range(44, 308, step: 12) {
    seg(..point(a * 1deg), ..point((a + 12) * 1deg), weight: 0.65pt)
  }
  arrow(..point(308deg), ..point(320deg))
  lab(x - 0.31, y - 0.17, body)
}

#let ladder() = block(width: 12.95cm, height: 3.31cm)[
  #let (a, right, middle, bottom) = (1.06, 9.91, 1.55, 2.88)
  #mark(a, 0.47, 0.06)
  #rv(a, 0.53, middle, 1.01)
  #rv(a, middle, bottom, 2.19)
  #rh(a, right, middle, 5.38)
  #rv(right, middle, bottom, 2.19)
  #seg(right, middle, 11.36, middle)
  #mark(11.42, middle, 0.06)
  #dot(a, middle)
  #dot(right, middle)
  #ground(a, bottom)
  #ground(right, bottom)
  #lab(1.35, 0.23, [$vv_"dc"$])
  #lab(0.56, 1.36, [A])
  #lab(a + 0.28, 0.81, [$rr_1$])
  #lab(a + 0.28, 2.00, [$rr_2$])
  #lab(5.22, 0.98, [$rr_3$])
  #lab(right + 0.30, 2.00, [$rr_4$])
  #lab(11.66, 1.35, [$vv_"o"$])
]

#let thevenin-circuit() = block(width: 13.00cm, height: 2.68cm)[
  #let (left, right, top, bottom) = (1.26, 11.09, 0.61, 2.25)
  #voltage-v(left, top, bottom, 1.43)
  #rh(left, 5.60, top, 3.51)
  #rh(5.60, right, top, 7.98)
  #rv(right, top, bottom, 1.43)
  #seg(left, bottom, right, bottom)
  #ground(5.60, bottom)
  #dot(5.60, bottom)
  #dot(5.60, top)
  #dot(right, top)
  #seg(right, top, 12.15, top)
  #mark(12.21, top, 0.06)
  #arrow(7.36, 1.20, 8.65, 1.20)
  #lab(0.22, 1.23, [$vv_"Th"$])
  #lab(3.28, 0.06, [$rr_"Th"$])
  #lab(5.46, 0.04, [A])
  #lab(7.82, 0.06, [$rr_3$])
  #lab(7.92, 1.31, [$ii$])
  #lab(11.44, 1.23, [$rr_4$])
  #lab(11.94, 0.06, [$vv_"o"$])
]

#let parallel-sources() = block(width: 15.75cm, height: 3.44cm)[
  #let (left, right, top, bottom) = (1.01, 13.23, 0.41, 3.03)
  #seg(left, top, right, top)
  #seg(left, bottom, right, bottom)
  #for (x, k, voltage) in ((left, 1, 12), (5.02, 2, 7), (9.05, 3, 5)) {
    rv(x, top, 1.55, 0.99)
    voltage-v(x, 1.55, bottom, 2.19)
    dot(x, top)
    dot(x, bottom)
    lab(x + 0.34, 0.80, [$rr_#k = 1 thin ohm$])
    lab(x + 0.53, 1.98, [$vv_#k = #voltage thin volt$])
  }
  #rv(right, top, bottom, 1.66)
  #lab(right + 0.32, 1.46, [$rr_4 = 1 thin ohm$])
  #arrow(right - 0.49, 1.22, right - 0.49, 2.08)
  #lab(right - 0.98, 1.46, [$ii_4$])
  #lab(0.47, 0.22, [A])
  #lab(0.47, 2.83, [B])
]

#let norton-circuit() = block(width: 12.64cm, height: 2.64cm)[
  #let (left, middle, right, top, bottom) = (1.26, 6.11, 10.60, 0.38, 2.32)
  #seg(left, top, right, top)
  #seg(left, bottom, right, bottom)
  #seg(left, top, left, 0.98)
  #mark(left, 1.35, 0.37)
  #arrow(left, 1.56, left, 1.14)
  #seg(left, 1.72, left, bottom)
  #rv(middle, top, bottom, 1.35)
  #rv(right, top, bottom, 1.35)
  #dot(middle, top)
  #dot(middle, bottom)
  #dot(left, top)
  #dot(left, bottom)
  #lab(0.74, 0.18, [A])
  #lab(0.74, 2.12, [B])
  #lab(left + 0.55, 1.15, [$ii_"N" = 24 thin amp$])
  #lab(middle + 0.33, 1.12, [$rr_"N" = frac(1, 3) thin ohm$])
  #lab(right + 0.34, 1.14, [$rr_4 = 1 thin ohm$])
  #arrow(right - 0.49, 0.96, right - 0.49, 1.76)
  #lab(right - 0.98, 1.15, [$ii_4$])
]

#let switching-circuit() = block(width: 15.75cm, height: 3.74cm)[
  #let (left, middle, right, top, bottom) = (1.11, 9.31, 13.88, 0.65, 3.28)
  #seg(left, top, 2.35, top)
  #seg(2.35, top, 3.14, 0.31)
  #dot(2.35, top)
  #mark(3.19, 0.29, 0.055)
  #mark(3.25, top, 0.055)
  #lab(3.33, 0.09, [1])
  #lab(3.39, 0.66, [2])
  #lab(2.58, 0.79, [K])
  #rh(3.305, 6.20, top, 4.85)
  #coil-h(6.20, middle, top, 7.51)
  #seg(middle, top, right, top)
  #voltage-v(left, top, bottom, 1.96)
  #rv(middle, top, 1.92, 1.30)
  #cap-v(middle, 1.92, bottom, 2.57)
  #cap-v(right, top, 1.80, 1.19)
  #coil-v(right, 1.80, bottom, 2.46)
  #seg(left, bottom, right, bottom)
  #dot(middle, top)
  #dot(middle, bottom)
  #dot(6.26, bottom)
  #ground(6.26, bottom)
  #lab(4.69, 0.11, [$rr_1$])
  #lab(7.34, 0.03, [$ll_1$])
  #lab(1.61, 1.77, [$vv$])
  #lab(middle + 0.33, 1.11, [$rr_2$])
  #lab(middle + 0.35, 2.37, [$cc_2$])
  #lab(right + 0.35, 1.00, [$cc_3$])
  #lab(right + 0.30, 2.25, [$ll_3$])
]

#let laplace-circuit() = block(width: 15.75cm, height: 4.75cm)[
  #let (left, middle, right, top, bottom) = (1.10, 8.99, 13.35, 0.65, 4.29)
  #rh(left, 3.98, top, 3.00)
  #coil-h(3.98, 6.04, top, 5.06)
  #voltage-h(6.04, middle, top, 7.13)
  #seg(middle, top, right, top)
  #voltage-v(left, top, bottom, 2.27)
  #rv(middle, top, 1.76, 1.25)
  #cap-v(middle, 1.76, 2.72, 2.11)
  #voltage-v(middle, 2.72, bottom, 3.32)
  #cap-v(right, top, 1.46, 1.12)
  #voltage-v(right, 1.46, 2.27, 1.91)
  #coil-v(right, 2.27, 3.27, 2.77)
  #voltage-v(right, 3.27, bottom, 3.71, reverse: true)
  #seg(left, bottom, right, bottom)
  #dot(middle, top)
  #dot(middle, bottom)
  #dot(6.26, bottom)
  #ground(6.26, bottom)
  #lab(2.84, 0.09, [$rr_1$])
  #lab(4.86, 0.01, [$ss ll_1$])
  #lab(7.73, 0.09, [$ee_(ll_1)$])
  #lab(1.63, 2.07, [$frac(vv, ss)$])
  #lab(middle + 0.33, 1.03, [$rr_2$])
  #lab(middle + 0.33, 1.90, [$frac(1, ss cc_2)$])
  #lab(middle + 0.50, 3.11, [$ee_(cc_2)$])
  #lab(right + 0.32, 0.92, [$frac(1, ss cc_3)$])
  #lab(right + 0.49, 1.71, [$ee_(cc_3)$])
  #lab(right + 0.30, 2.56, [$ss ll_3$])
  #lab(right + 0.49, 3.52, [$ee_(ll_3)$])
  #loop-current(4.94, 2.61, [$ii_1(ss)$])
  #loop-current(11.37, 2.65, [$ii_2(ss)$])
  #arrow(8.43, 1.90, 8.43, 2.94)
  #lab(7.23, 2.23, [$ii_1 - ii_2$])
]

