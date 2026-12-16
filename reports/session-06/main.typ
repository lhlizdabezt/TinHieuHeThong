#import "config.typ": *
#import "circuits.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.32em)
  *Signals and Systems, Session 6*

  Luong Hai Long

  Section 25DTV_DKD2 #h(1fr) Instructor: Tran Xuan Tan, M.S.

  Faculty of Electronics and Telecommunications, VNUHCM University of Science
]

= 1. Nodal analysis

#figure(
  node-circuit(),
  caption: [Nodes A and B share reference C. Arrows indicate the assigned directions.],
  supplement: [Fig.],
) <fig-nut>

Ground C. In @fig-nut the currents through the first two resistors run from A to C, the third from A to B, and the fourth from B to C.

Apply Kirchhoff’s current law. Source $ii_3$ enters A and leaves B.
$
  "Node A" quad ii_(rr_1) + ii_(rr_2) + ii_(rr_3) &= ii_1 + ii_2 + ii_3 = 9 unita, \
  "Node B" quad ii_(rr_4) - ii_(rr_3) &= ii_4 - ii_3 = 1 unita.
$
Express each resistor current using Ohm’s law.
$
  frac(vv_aa, 5 ohm) + frac(vv_aa, 5 ohm) + frac(vv_aa - vv_bb, 5 ohm) &= 9 unita, \
  frac(vv_bb, 5 ohm) + frac(vv_bb - vv_aa, 5 ohm) &= 1 unita.
$
Multiply by $5 ohm$, isolate $vv_bb$ in the first equation, and substitute into the second.
$
  3 vv_aa - vv_bb &= 45 unitv, quad -vv_aa + 2 vv_bb = 5 unitv, \
  vv_bb &= 3 vv_aa - 45 unitv, quad -vv_aa + 2 (3 vv_aa - 45 unitv) = 5 unitv, \
  5 vv_aa &= 95 unitv, quad vv_aa = 19 unitv, quad vv_bb = 12 unitv.
$
Evaluate the branch currents using the node voltages.
$
  ii_(rr_1) = ii_(rr_2) & = frac(19 unitv, 5 ohm) = "3.8" unita, \
              ii_(rr_3) & = frac((19 - 12) unitv, 5 ohm) = "1.4" unita, \
              ii_(rr_4) & = frac(12 unitv, 5 ohm) = "2.4" unita.
$
The positive results confirm all four reference directions in @fig-nut.

#pagebreak()

= 2. Mesh analysis

#figure(
  mesh-circuit(),
  caption: [Three clockwise mesh currents and reference resistor currents.],
  supplement: [Fig.],
) <fig-luoi>

Choose clockwise mesh currents as in @fig-luoi. On a shared branch, subtract the opposing mesh current.
$
  ii_(rr_1) & = jj_1, quad ii_(rr_2) = jj_1 - jj_2, \
  ii_(rr_3) & = jj_2 - jj_3, quad ii_(rr_4) = jj_2.
$
Apply Kirchhoff’s voltage law. Count a source as positive when crossing from negative to positive.
$
  "Mesh 1" quad 5 ohm jj_1 + 5 ohm (jj_1 - jj_2) &= (10 - 15) unitv, \
  "Mesh 2" quad 5 ohm (jj_2 - jj_1) + 5 ohm (jj_2 - jj_3) + 5 ohm jj_2 &= (15 - 25) unitv, \
  "Mesh 3" quad 5 ohm (jj_3 - jj_2) &= -20 unitv.
$
Divide each equation by $5 ohm$.
$
          2 jj_1 - jj_2 & = -1 unita, \
  -jj_1 + 3 jj_2 - jj_3 & = -2 unita, \
            jj_3 - jj_2 & = -4 unita.
$
Substituting $jj_3=jj_2-4 unita$ into the second equation gives $-jj_1+2 jj_2=-6 unita$. Add twice this equation to the first.
$
  3 jj_2 = -13 unita, quad jj_2 = -13/3 unita, quad
  jj_1 = frac(jj_2 - 1 unita, 2) = -8/3 unita, quad jj_3 = -25/3 unita.
$
Substitute into the resistor current expressions.
$
  ii_(rr_1) & = -8/3 unita, quad ii_(rr_2) = -8/3 unita + 13/3 unita = 5/3 unita, \
  ii_(rr_3) & = -13/3 unita + 25/3 unita = 4 unita, quad ii_(rr_4) = -13/3 unita.
$
Current flows right to left through $rr_1$, upward through $rr_4$, downward through $rr_2$, and left to right through $rr_3$.
