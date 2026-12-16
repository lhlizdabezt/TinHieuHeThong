#import "format.typ": *
#import "circuits.typ": *
#show: assignment-style

#align(center)[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.28em)
  #text(15pt, weight: "bold")[Equivalent Circuits and Mesh Analysis]

  Signals and Systems, Session 7  /  #text("25DTV_DKD2")

  Luong Hai Long

  Instructor: Tran Xuan Tan, M.S.
]

= 1. Choosing a method for the output voltage

#figure(
  ladder(),
  caption: [Resistive ladder for Problems 1 and 2. Both $vv_"dc"$ and $vv_"o"$ use the same reference node.],
) <fig-ladder>

*Choice b.* Disconnect the series load $rr_3 + rr_4$ at node A. Replace the source and the first two resistors with their Thévenin equivalent. Reconnect the load and use voltage division to find the voltage across $rr_4$.

With the load connected, the lower leg of the divider is $rr_2 parres (rr_3 + rr_4)$. Using only $rr_1$ and $rr_2$ would give the open-circuit voltage at A.

= 2. Deriving the output voltage

In @fig-ladder, the voltage across $rr_2$ with the load disconnected gives $vv_"Th"$. Short the ideal source $vv_"dc"$ to find the resistance looking into A. The two resistors are then in parallel #cited(1), #cited(2).
$
  vv_"Th" &= vv_"dc" frac(rr_2, rr_1+rr_2), quad
  rr_"Th" = rr_1 parres rr_2 = frac(rr_1 rr_2, rr_1+rr_2).
$

#figure(
  thevenin-circuit(),
  caption: [Thévenin equivalent at node A. The arrow shows the current through the series load.],
) <fig-thevenin>

Apply voltage division in @fig-thevenin and substitute the equivalent voltage and resistance.
$
  vv_"o" &= vv_"Th" frac(rr_4, rr_"Th"+rr_3+rr_4) \
         &= vv_"dc" frac(rr_2, rr_1+rr_2)
             frac(rr_4, frac(rr_1 rr_2, rr_1+rr_2)+rr_3+rr_4) \
         &= frac(vv_"dc" rr_2 rr_4, rr_1 rr_2 + (rr_1+rr_2)(rr_3+rr_4)).
$

#pagebreak()

= 3. Current through $rr_4$

#figure(
  parallel-sources(),
  caption: [Three source branches in parallel with $rr_4$. Node B is the reference. Positive $ii_4$ flows from A to B.],
) <fig-parallel>

Replace each source branch with its Norton equivalent, a current source $ii_kk=vv_kk/rr_kk$ in parallel with $rr_kk$. All three sources share the same polarity, so the currents point from B to A #cited(2).
$
  ii_1 &= frac(12 thin volt, 1 thin ohm) = 12 thin amp, quad
  ii_2 = frac(7 thin volt, 1 thin ohm) = 7 thin amp, quad
  ii_3 = frac(5 thin volt, 1 thin ohm) = 5 thin amp.
$

Add the source currents and combine the three parallel resistors.
$
  ii_"N" &= ii_1 + ii_2 + ii_3 = (12+7+5) thin amp = 24 thin amp, \
  rr_"N" &= rr_1 parres rr_2 parres rr_3
         = frac(1, 1/rr_1 + 1/rr_2 + 1/rr_3)
         = frac(1, 3) thin ohm.
$

#figure(
  norton-circuit(),
  caption: [Norton equivalent at the load terminals. The current source points toward A.],
) <fig-norton>

Divide the current between $rr_"N"$ and $rr_4$ in @fig-norton.
$
  ii_4 = ii_"N" frac(rr_"N", rr_"N"+rr_4)
      = (24 thin amp) frac(frac(1, 3), frac(1, 3)+1)
      = 6 thin amp quad ("from A to B").
$

= 4. Laplace-domain mesh equations

#figure(
  switching-circuit(),
  caption: [Switch $switchletter$ moves from position 1 to position 2 at $tt=0$.],
) <fig-switch>

Use the initial values at $tt=0^(-)$ #cited(5). Take positive current through $ll_1$ from left to right and through $ll_3$ from top to bottom. Assign positive voltage to the upper plate of each capacitor.

#pagebreak()

Closing $switchletter$ applies $vv uu(tt)$, whose transform is $frac(vv,ss)$. With current entering the positive terminal, the inductor and capacitor equations are #cited(3)
$
  vv_("L")(ss) &= ss ll ii_("L")(ss) - ll il_("L")(0^(-)), quad
  vv_("C")(ss) = frac(ii_("C")(ss), ss cc) + frac(vc_("C")(0^(-)), ss).
$

The series voltage sources in @fig-laplace represent the initial conditions.
$
  ee_(ll_1) &= ll_1 il_(ll_1)(0^(-)), &quad ee_(ll_3) &= ll_3 il_(ll_3)(0^(-)), \
  ee_(cc_2) &= frac(vc_(cc_2)(0^(-)), ss), &quad ee_(cc_3) &= frac(vc_(cc_3)(0^(-)), ss).
$

#figure(
  laplace-circuit(),
  caption: [Laplace-domain model. Signs indicate source polarities, and arrows mark mesh currents.],
) <fig-laplace>

Choose clockwise mesh currents $ii_1(ss)$ and $ii_2(ss)$ #cited(4). The downward current in the shared $rr_2$–$cc_2$ branch is #box[$ii_1-ii_2$]. The three branch impedances are
$
  zz_1 = rr_1 + ss ll_1, quad
  zz_2 = rr_2 + frac(1, ss cc_2), quad
  zz_3 = frac(1, ss cc_3) + ss ll_3.
$

Apply Kirchhoff’s voltage law to the two meshes.
$
  zz_1 ii_1 + zz_2 (ii_1-ii_2) &= frac(vv, ss) + ee_(ll_1) - ee_(cc_2), \
  zz_2 (ii_2-ii_1) + zz_3 ii_2 &= ee_(cc_2) - ee_(cc_3) + ee_(ll_3).
$

Collect terms in $ii_1$ and $ii_2$ to obtain the matrix equation.
$
  matrix(zz_1+zz_2, -zz_2; -zz_2, zz_2+zz_3)
  thin matrix(ii_1(ss); ii_2(ss))
  =
  matrix(stretch: #(410%),
    frac(vv, ss)+ll_1 il_(ll_1)(0^(-))-frac(vc_(cc_2)(0^(-)), ss);
    frac(vc_(cc_2)(0^(-)), ss)-frac(vc_(cc_3)(0^(-)), ss)+ll_3 il_(ll_3)(0^(-))
  ).
$

If the ideal switch was open before $tt=0$, the disconnected $rr_1$–$ll_1$ branch has $il_(ll_1)(0^(-))=0$, so $ee_(ll_1)=0$.

= Course references

#block[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.36em)
  \[1\] Lecture 2, Circuit Laws, p. 24. #metadata(none) <lecture-1> \
  \[2\] Lecture 3, Circuit Analysis Methods, pp. 9–11. #metadata(none) <lecture-2> \
  \[3\] Lecture 4, Time-Domain Circuit Analysis, pp. 16–20. #metadata(none) <lecture-3> \
  \[4\] Electrical Circuit Analysis Methods, slides 1–3. #metadata(none) <lecture-4> \
  \[5\] Lecture 3, Time Response, slide 1. #metadata(none) <lecture-5>
]
