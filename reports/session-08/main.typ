#import "format.typ": *
#import "figures.typ": input-wave, rc-ladder, switching-circuit

#show: assignment

#block(width: 100%, below: 0.48em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(15pt, weight: "bold")[Capacitor Switching and RC Response] \
    Signals and Systems, Session 8
  ]
  Luong Hai Long  /  #text("25DTV_DKD2") \
  Instructor: Tran Xuan Tan, M.S.
]

= 1. Branch currents immediately after switching

In steady state, switch $kk$ connects the circuit to $vv_1 = 4 thin volt$ at position $0$. At $tt = 0$, it moves to position $2$ and connects $vv_2 = 6 thin volt$. Find the currents at $tt = 0^+$ for $rr_1 = rr_2 = rr_3 = 1 thin ohm$ and $cc = 1 thin farad$.

#figure(
  switching-circuit,
  kind: image,
  alt: "The switch feeds R1 from either source. R2 connects node A to ground and R3 connects A to the upper plate of the grounded capacitor.",
  caption: [The solid and dashed lines show switch positions 0 and 2, respectively.],
) <mach-k>

At $tt = 0^-$, the capacitor acts as an open circuit, so no current flows through $rr_3$. The voltage divider at A sets the capacitor voltage.
$
  vi_("C")(0^-) = vi_("A")(0^-)
  = frac(rr_2, rr_1 + rr_2) vv_1
  = frac(1, 1 + 1) (4 thin volt)
  = 2 thin volt.
$

Capacitor voltage is continuous, so $vi_("C")(0^+) = vi_("C")(0^-) = 2 thin volt$. Write $vi_"A" = vi_("A")(0^+)$. With the current directions in @mach-k, Kirchhoff’s current law gives
$
  il_1(0^+) &= il_2(0^+) + il_3(0^+), \
  frac(vv_2 - vi_"A", rr_1) &= frac(vi_"A", rr_2) + frac(vi_"A" - vi_("C")(0^+), rr_3), \
  6 thin volt - vi_"A" &= vi_"A" + (vi_"A" - 2 thin volt), \
  3 vi_"A" &= 8 thin volt, quad vi_"A" = frac(8, 3) thin volt.
$

The branch currents in the indicated directions are
$
  il_1(0^+) &= frac(vv_2 - vi_"A", rr_1) = frac(10, 3) thin ampere, \
  il_2(0^+) &= frac(vi_"A", rr_2) = frac(8, 3) thin ampere, \
  il_3(0^+) &= il_("C")(0^+) = frac(vi_"A" - vi_("C")(0^+), rr_3) = frac(2, 3) thin ampere.
$

The disconnected source $vv_1$ supplies no current. The current from $vv_2$ equals $il_1(0^+)$.

#pagebreak()

= 2. RC ladder with a stepped input

#figure(
  rc-ladder,
  kind: image,
  alt: "Input resistor R1 feeds node A. R2 connects A to ground and R3 connects A to the output. C shunts the output to ground.",
  caption: [The output $vi_("o")(tt)$ is the voltage across the capacitor relative to ground.],
) <mach-rc>

== a) Transfer function $hh(ss)$

For $vi_("C")(0^-) = 0$, the capacitor impedance is $1/(ss cc)$. Using the node voltage $vv_("A")(ss)$ and the current direction in @mach-rc, apply Ohm’s law and Kirchhoff’s current law.
$
  ii_3(ss) &= ss cc vv_("o")(ss),
  quad vv_("A")(ss) = vv_("o")(ss) + rr_3 ii_3(ss) = (1 + ss cc rr_3) vv_("o")(ss), \
  frac(vv_("i")(ss) - vv_("A")(ss), rr_1) &= frac(vv_("A")(ss), rr_2) + ii_3(ss), \
  vv_("i")(ss) &= [(1 + frac(rr_1, rr_2))(1 + ss cc rr_3) + ss cc rr_1] vv_("o")(ss), \
  hh(ss) &= frac(vv_("o")(ss), vv_("i")(ss))
  = frac(rr_2, rr_1 + rr_2 + ss cc (rr_1 rr_2 + rr_1 rr_3 + rr_2 rr_3)).
$

== b) Output voltage $vi_("o")(tt)$

#figure(
  input-wave,
  kind: image,
  alt: "The input jumps from zero to two volts at zero, falls to one volt at one second, then returns to zero at three seconds.",
  caption: [The input changes at 0, 1, and 3 seconds.],
) <xung-vao>

Set $rr_1 = rr_2 = rr_3 = rr$. Let $uu(tt)$ denote the unit step and $tc$ the time constant.
$
  hh(ss) &= frac(rr, 2 rr + 3 ss cc rr^2) = frac(1, 2 + 3 rr cc ss) = frac(1, 2(1 + tc ss)), quad tc = frac(3 rr cc, 2), \
  vi_("i")(tt) &= 2 uu(tt) - uu(tt - 1) - uu(tt - 3),
  quad vv_("i")(ss) = frac(2 - ee^(-ss) - ee^(-3 ss), ss).
$

Multiply $vv_("i")(ss)$ by $hh(ss)$ and expand in partial fractions.
$
  vv_("o")(ss) = vv_("i")(ss) hh(ss) = frac(2 - ee^(-ss) - ee^(-3 ss), 2)
  (frac(1, ss) - frac(1, ss + 1\/tc)).
$

Invert both terms, then apply the delays of one and three seconds.
$
  vi_("o")(tt) & = (1 - ee^(-tt\/tc)) uu(tt)
                 - frac(1, 2) (1 - ee^(-(tt - 1)\/tc)) uu(tt - 1) \
               & - frac(1, 2) (1 - ee^(-(tt - 3)\/tc)) uu(tt - 3).
$

The output is continuous at each transition and approaches zero as $tt -> infinity$.
