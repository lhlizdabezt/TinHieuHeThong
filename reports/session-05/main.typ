#import "config.typ": *
#import "circuits.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.35em)
  #align(center)[*Signals and Systems, Session 5*]

  Section 25DTV_DKD2

  Luong Hai Long

  Instructor: Tran Xuan Tan, M.S.
]

= 1. Four resistors in parallel

All four resistors share voltage $UU$. Each branch carries $II_kk = UU/RR_kk$. Summing the currents gives
$
  UU/RR_(eqr) = II_1 + II_2 + II_3 + II_4 = UU/RR_1 + UU/RR_2 + UU/RR_3 + UU/RR_4.
$
For $UU!=0$, divide both sides by $UU$ and combine fractions.
$
  1/RR_(eqr) & = 1/RR_1 + 1/RR_2 + 1/RR_3 + 1/RR_4 \
  & = frac(RR_2 RR_3 RR_4 + RR_1 RR_3 RR_4 + RR_1 RR_2 RR_4 + RR_1 RR_2 RR_3, RR_1 RR_2 RR_3 RR_4).
$
Taking the reciprocal gives
$
  RR_(eqr) = frac(RR_1 RR_2 RR_3 RR_4, RR_2 RR_3 RR_4 + RR_1 RR_3 RR_4 + RR_1 RR_2 RR_4 + RR_1 RR_2 RR_3).
$

= 2. Node potentials in a series divider

#figure(
  circuit-two(),
  caption: [Current from the 15 V terminal toward ground.],
  supplement: [Fig.],
)

The series resistance is $RR_(eqr) = (2 + 3 + 4 + 6) ohm = 15 ohm$.
Use ground as the reference. Each node potential equals the voltage drop from that node to ground.
$
  VV_1 & = 15 unitv times frac((3 + 4 + 6) ohm, 15 ohm) = 13 unitv, \
  VV_2 & = 15 unitv times frac((4 + 6) ohm, 15 ohm) = 10 unitv, \
  VV_3 & = 15 unitv times frac(6 ohm, 15 ohm) = 6 unitv.
$

#pagebreak()

= 3. Current division between three resistors

#figure(
  circuit-three(),
  caption: [Reference currents through the three parallel branches.],
  supplement: [Fig.],
)

Ground the lower node and call the upper potential $VV$. Combine the parallel conductances.
$
  RR_(eqr) = frac(RR_1 RR_2 RR_3, RR_1 RR_2 + RR_2 RR_3 + RR_3 RR_1) = 30/31 ohm.
$
Use $VV=II RR_(eqr)$ and $II_kk = VV/RR_kk$. Substitute $II=10 unita$.
$
  II_1 & = frac(10 times (3 times 5), 6 + 15 + 10) unita = 150/31 unita approx #text("4.8387") unita, \
  II_2 & = frac(10 times (2 times 5), 6 + 15 + 10) unita = 100/31 unita approx #text("3.2258") unita, \
  II_3 & = frac(10 times (2 times 3), 6 + 15 + 10) unita = 60/31 unita approx #text("1.9355") unita.
$
All three currents flow downward and sum to $10 unita$.

= 4. Kirchhoff’s current law

#figure(
  circuit-four(),
  caption: [Three branches with node B as the reference. Arrows indicate the assumed current directions.],
  supplement: [Fig.],
)

Set $VV_bb=0 unitv$. The three positive source terminals are at $12 unitv$, $5 unitv$, and $7 unitv$. Apply Kirchhoff’s current law at A.
$
  II_1 + II_2 + II_3 & = 0, \
  frac(12 unitv - VV_aa, 1 ohm) + frac(5 unitv - VV_aa, 1 ohm) + frac(7 unitv - VV_aa, 1 ohm) & = 0, \
  3 VV_aa & = 24 unitv, quad VV_aa = 8 unitv.
$
Substitute $VV_aa$ into each current expression.
$
  II_1 = frac((12 - 8) unitv, 1 ohm) = 4 unita, quad
  II_2 = frac((5 - 8) unitv, 1 ohm) = -3 unita, quad
  II_3 = frac((7 - 8) unitv, 1 ohm) = -1 unita.
$
The current through $RR_1$ flows upward. The currents through $RR_2$ and $RR_3$ flow downward at 3 A and 1 A, respectively.

#pagebreak()

= 5. Voltage gain of an ideal operational amplifier

#figure(
  circuit-five(),
  caption: [Ideal operational amplifier and reference branch currents.],
  supplement: [Fig.],
)

Measure node voltages, input, and output relative to ground. For an ideal amplifier in its linear range with negative feedback,
$
  VV_(+) = VV_(-), quad ii_(+) = ii_(-) = 0.
$
The noninverting input is grounded. Hence $VV_2=VV_(-)=0$.
Multiply each branch admittance by the voltage difference in its stated direction.
$
  II_1 & = YY_1(VV_ii - VV_1), quad II_2 = YY_2 VV_1, quad II_3 = YY_3 VV_1, \
  II_4 & = YY_4(VV_oo - VV_1), quad II_5 = YY_5 VV_oo.
$

At node 1, currents $II_1$ and $II_4$ enter, while $II_2$ and $II_3$ leave.
#math.equation(
  block: true,
  numbering: "(1)",
  $
    II_1 - II_2 - II_3 + II_4 & = 0, \
      YY_1 VV_ii + YY_4 VV_oo & = (YY_1 + YY_2 + YY_3 + YY_4) VV_1.
  $,
) <nut-mot>

At node 2, the inverting input draws no current.
#math.equation(
  block: true,
  numbering: "(1)",
  $
               II_3 + II_5 & = 0, \
    YY_3 VV_1 + YY_5 VV_oo & = 0.
  $,
) <nut-hai>

Multiply #link(<nut-mot>)[(1)] by $YY_3$ and use $YY_3 VV_1 = -YY_5 VV_oo$ from #link(<nut-hai>)[(2)].
$
  YY_1 YY_3 VV_ii + YY_3 YY_4 VV_oo & = -YY_5(YY_1 + YY_2 + YY_3 + YY_4) VV_oo, \
  lr([YY_3 YY_4 + YY_5(YY_1 + YY_2 + YY_3 + YY_4)]) VV_oo & = -YY_1 YY_3 VV_ii.
$
For a nonzero denominator, the voltage gain is
$
  frac(VV_oo, VV_ii) = -frac(YY_1 YY_3, YY_3 YY_4 + YY_5(YY_1 + YY_2 + YY_3 + YY_4)).
$
