#import "config.typ": *
#show: style

#set page(footer: context align(right)[#counter(page).display()])
#counter(page).update(1)

#align(center)[*Signals and Systems, Session 3*]
#align(center)[Luong Hai Long  /  Section 25DTV_DKD2  /  Instructor: Tran Xuan Tan, M.S.]


= 1. Laplace transform of a delayed unit step

Find the one-sided Laplace transform of $ff(tt)=uu(tt-3)$ from the definition.

The input vanishes before $tt=3$ and equals one thereafter. For a real transform variable $ss$,
$
  FF(ss) & = integral_0^infinity ff(tt) ee^(-ss tt) dd tt \
         & = integral_3^infinity ee^(-ss tt) dd tt \
         & = lim_(bb -> infinity) lr([-frac(ee^(-ss tt), ss)])_3^bb \
         & = lim_(bb -> infinity) frac(ee^(-3 ss) - ee^(-bb ss), ss).
$ <q1-integral>
For $ss>0$, the last exponential tends to zero as $bb$ increases without bound.
$ FF(ss) = frac(ee^(-3 ss), ss), quad ss > 0. $ <q1-result>

= 2. Laplace transform of a rectangular pulse

Find the transform of the signal in Fig. 1.
#figure(
  pulse(),
  caption: [Unit-height rectangular pulse.],
  supplement: [Fig.],
)

The signal equals one on $0 <= tt < 3$ and zero elsewhere.
$ ss(tt) = uu(tt) - uu(tt - 3). $ <q2-signal>
For $ss!=0$, integrate over the nonzero interval.
$
  SS(ss) & = integral_0^infinity ss(tt) ee^(-ss tt) dd tt
           = integral_0^3 ee^(-ss tt) dd tt \
         & = lr([-frac(ee^(-ss tt), ss)])_0^3
           = frac(1 - ee^(-3 ss), ss).
$ <q2-integral>
At $ss=0$, direct integration gives $SS(0)=integral_0^3 1 dd tt=3$. The full result is
$
  SS(ss) = cases(frac(1 - ee^(-3 ss), ss) & quad ss != 0, 3 & quad ss = 0).
$ <q2-result>
The integral converges for every real $ss$ because the pulse has finite duration. For $ss>0$, the difference of the two step transforms gives the same expression.

#pagebreak()
= 3. Inverting a sum of delayed terms

Recover the causal signal whose transform is
$
  SS(ss) = 2/ss + frac(4 ee^(-2 ss), ss) + 3/(ss + 3) + frac(2 ee^(-4 ss), ss + 5).
$ <q3-given>

Use linearity, the basic transform pairs, and the time-shift rule.
$
  LL[uu(tt)] = 1/ss, quad
  LL[ee^(-aa tt) uu(tt)] = 1/(ss + aa).
$ <q3-basic>
If $GG(ss)=LL[gg(tt)]$, a delay gives
$ LL[gg(tt - aa) uu(tt - aa)] = ee^(-aa ss) GG(ss), quad aa >= 0. $ <q3-shift>

Invert the two terms without delay directly.
$
        LL^(-1)[2/ss] & = 2 uu(tt), \
  LL^(-1)[3/(ss + 3)] & = 3 ee^(-3 tt) uu(tt).
$ <q3-no-delay>

For $4 ee^(-2 ss)/ss$, start with $4 uu(tt)$ and shift it two time units.
$ LL^(-1)[frac(4 ee^(-2 ss), ss)] = 4 uu(tt - 2). $ <q3-delay-step>

For the final term, $GG(ss)=2/(ss+5)$ corresponds to $2 ee^(-5 tt)$ for $tt>=0$. Apply the four-unit delay.
$
  LL^(-1)[frac(2 ee^(-4 ss), ss + 5)] = 2 ee^(-5 (tt - 4)) uu(tt - 4).
$ <q3-delay-exp>
The shift acts on the exponential as well as the step. This term begins at $tt=4$.

Adding all four responses gives
$
  ss(tt) & = 2 uu(tt) + 4 uu(tt - 2) + 3 ee^(-3 tt) uu(tt) \
         & quad + 2 ee^(-5 (tt - 4)) uu(tt - 4).
$ <q3-result>

Taking the transform of each term recovers the four terms in the original expression.

#pagebreak()
= 4. Capacitor voltage after closing the switch

In Fig. 2 the switch starts open and the capacitor is uncharged. Find the capacitor voltage after the switch closes at $tt=0$.
#figure(
  circuit(),
  caption: [RC circuit with the charging current indicated.],
  supplement: [Fig.],
)

Let $VV$ be the DC source voltage and $qq(tt)$ the capacitor charge. Assume $RR>0$ and $CC>0$.
$
  ii(tt) = frac(dd qq(tt), dd tt), quad VV_cc (tt) = frac(qq(tt), CC).
$ <q4-constitutive>
Apply Kirchhoff’s voltage law to the closed loop.
$
  VV = RR ii(tt) + VV_cc (tt)
  quad => quad RR frac(dd qq(tt), dd tt) + frac(qq(tt), CC) = VV.
$ <q4-kvl>

Set $QQ(ss)=LL[qq(tt)]$ and transform both sides.
$ RR [ss QQ(ss) - qq(0^-)] + frac(QQ(ss), CC) = frac(VV, ss). $ <q4-laplace>
Use the initial condition $qq(0^-)=0$.
$
  (RR ss + 1/CC) QQ(ss) = VV/ss
  quad => quad QQ(ss) = frac(VV CC, ss (RR CC ss + 1)).
$ <q4-charge-transform>
Expand in partial fractions.
$ QQ(ss) = VV CC [1/ss - frac(1, ss + 1/(RR CC))]. $ <q4-partial>
Invert the two terms.
$ qq(tt) = VV CC (1 - ee^(-tt/(RR CC))), quad tt >= 0. $ <q4-charge>
The capacitor voltage is
$
  VV_cc (tt) = frac(qq(tt), CC) = VV (1 - ee^(-tt/(RR CC))), quad tt >= 0.
$ <q4-result>
Immediately after switching,
$ VV_cc (0^+) = VV (1 - ee^0) = 0. $ <q4-initial-result>
As $tt -> infinity$, the exponential tends to zero and the capacitor voltage approaches $VV$, consistent with steady state.
