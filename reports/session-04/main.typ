#import "config.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.25em)
  *Signals and Systems, Session 4*

  Luong Hai Long

  Section 25DTV_DKD2 #h(1fr) Instructor: Tran Xuan Tan, M.S.
]

= 1. Convolution and multiplication

For causal signals, the convolution theorem gives
$
  ff_1(tt) ast ff_2(tt) = integral_0^tt ff_1(tt - tau) ff_2(tau) dd tau,
$
$ LL[ff_1(tt) ast ff_2(tt)] = FF_1(ss) FF_2(ss). $
*Choice c.* Multiplication in time corresponds to convolution in frequency under the applicable transform convention. In choice d, the two expressions form a transform pair.

= 2. Output response

Consider the transfer function and input below.
$ HH(ss) = frac((RR CC)^2, (3 RR CC ss + 1)(RR CC ss + 1)). $
#figure(pulse(), caption: [Input pulse.], supplement: [Fig.])

For $RR>0$, $CC>0$, and initial rest,
$
  vv_ii (tt) &= 2 uu(tt) - 2 uu(tt - 2), \
  VV_ii (ss) &= frac(2, ss) - frac(2 ee^(-2 ss), ss) = frac(2(1 - ee^(-2 ss)), ss).
$
The output transform is
$
  VV_oo (ss) &= HH(ss) VV_ii (ss) \
  &= frac(2(RR CC)^2(1 - ee^(-2 ss)), ss(3 RR CC ss + 1)(RR CC ss + 1)) \
  &= GG(ss) - ee^(-2 ss) GG(ss),
$
with
$ GG(ss) = frac(2(RR CC)^2, ss(3 RR CC ss + 1)(RR CC ss + 1)). $

#pagebreak()
Expand the common factor in partial fractions.
$
  GG(ss) &= frac(2, 3 ss (ss + frac(1, 3 RR CC))(ss + frac(1, RR CC))) \
  &= aa/ss + frac(bb, ss + frac(1, 3 RR CC)) + frac(ddcoef, ss + frac(1, RR CC)).
$
Clear denominators.
$
  2/3 = aa (ss + frac(1, 3 RR CC))(ss + frac(1, RR CC)) \
  + bb ss (ss + frac(1, RR CC)) + ddcoef ss (ss + frac(1, 3 RR CC)).
$
Evaluate at the three roots of the denominator.
$
  ss = 0: &quad 2/3 = frac(aa, 3(RR CC)^2) => aa = 2(RR CC)^2; \
  ss = -frac(1, 3 RR CC): &quad 2/3 = bb lr((-frac(1, 3 RR CC))) lr((frac(2, 3 RR CC))) \
  &quad => bb = -3(RR CC)^2; \
  ss = -frac(1, RR CC): &quad 2/3 = ddcoef lr((-frac(1, RR CC))) lr((-frac(2, 3 RR CC))) \
  &quad => ddcoef = (RR CC)^2.
$
This gives
$
  GG(ss) = frac(2(RR CC)^2, ss) - frac(3(RR CC)^2, ss + frac(1, 3 RR CC)) + frac((RR CC)^2, ss + frac(1, RR CC)).
$
Use the transform pairs for a unit step and a decaying exponential.
$
  gg(tt) = LL^(-1)[GG(ss)] \
  = (RR CC)^2 lr([2 - 3 ee^(-frac(tt, 3 RR CC)) + ee^(-frac(tt, RR CC))]) uu(tt).
$
Apply the time-shift rule.
$
  LL^(-1)[ee^(-2 ss) GG(ss)] = gg(tt - 2).
$
The complete output is
$
  vv_oo (tt) &= gg(tt) - gg(tt - 2) \
  &= (RR CC)^2 lr([2 - 3 ee^(-frac(tt, 3 RR CC)) + ee^(-frac(tt, RR CC))]) uu(tt) \
  &quad - (RR CC)^2 lr([2 - 3 ee^(-frac(tt - 2, 3 RR CC)) + ee^(-frac(tt - 2, RR CC))]) uu(tt - 2).
$
Since $gg(0)=0$, the output remains continuous at $tt=0$ and $tt=2$. The two steady terms cancel, so the output eventually decays to zero.

#pagebreak()
= 3. Sign convention for a voltage source

#figure(
  voltage-source(),
  caption: [Current reference and source polarity.],
  supplement: [Fig.],
)

Current enters the positive terminal and leaves the negative terminal. The voltage drop along the current direction is $+VV$ under the passive sign convention. Choose d.

= 4. Essential nodes and branches

#figure(
  circuit(),
  caption: [Circuit with essential nodes A through G.],
  supplement: [Fig.],
)

An essential node joins at least three branches. Ideal wires connect points at the same potential.

Group series elements carrying a common current between each pair of nodes.

#block[
  A–D: R5–C6; V1–R8 (2 branches).

  A–B: R1–C1; B–C: C2; B–E: I1 (3 branches).

  D–E: R3; E–F: C3; D–F: I2 (3 branches).

  C–F: R2; R4–C4 (2 branches).

  F–G: R7; R9; D–G: R6–C5 (3 branches).
]

There are seven essential nodes and 13 branches. Check by summing the node degrees.
$ 3 + 3 + 3 + 5 + 3 + 6 + 3 = 26 = 2 times 13. $
