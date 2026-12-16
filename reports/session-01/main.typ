#import "config.typ": *
#import "facts.typ": facts
#show: style

#set page(
  header: align(right)[Signals and Systems · 25DTV_DKD2],
  footer: context [#meta.student #h(1fr) #counter(page).display()],
)

#align(center)[*Signals and Systems, Session 1*]
#align(center)[Luong Hai Long  /  Section 25DTV_DKD2  /  Instructor: Tran Xuan Tan, M.S.]


= 1. Mean and root-mean-square values

Find the mean and root-mean-square (RMS) amplitude of the periodic signal below.

#align(center)[#graph-one()]
#align(center)[*Fig. 1.* A two-level waveform with equal half-periods.]

#step[1. Identify one period]
Choose $0 <= tt < TT$ with $TT > 0$. The waveform gives
#eq(
  $
    ss(tt) = cases(2 & quad 0 <= tt < TT/2, -1 & quad TT/2 <= tt < TT), quad ss(tt + TT) = ss(tt).
  $,
)
Let $aa_tb$ be the mean and $aa_hd$ the RMS value.

#step[2. Compute the mean]
Integrate over one period, split at $tt=TT/2$, and divide by the period.
$
  aa_tb & = 1/TT integral_0^TT ss(tt) dd tt \
        & = 1/TT (integral_0^(TT/2) 2 dd tt + integral_(TT/2)^TT (-1) dd tt) \
        & = 1/TT (2 dot TT/2 - TT/2) = 1/2 = 0.5.
$

#step[3. Compute the RMS value]
Take the nonnegative square root of the mean square.
$
  aa_hd^2 &= 1/TT integral_0^TT ss^2 (tt) dd tt \
  &= 1/TT (integral_0^(TT/2) 2^2 dd tt + integral_(TT/2)^TT (-1)^2 dd tt) \
  &= 1/TT (4 dot TT/2 + 1 dot TT/2) = 5/2.
$
#answer[
  #eq($ aa_tb = 1/2 = 0.5, quad aa_hd = sqrt(5/2) approx 1.5811. $)
]
*Check.* The levels last equally long, so $aa_tb = (2 - 1)/2$ and $aa_hd^2 = (4 + 1)/2$. Values at isolated jumps leave both integrals unchanged.

#pagebreak()
= 2. Representing a signal with unit steps

Express the waveform in Fig. 2 as a sum of shifted unit steps.

#align(center)[#graph-two(facts.q2.levels, facts.q2.knots)]
#align(center)[*Fig. 2.* A piecewise constant signal with eight jumps.]

#step[1. Read the amplitude on each interval]
The signal is zero before $tt = -4$ and from $tt = 3$ onward.
$
  ss(tt) = cases(
    0 & quad tt < -4,
    1 & quad -4 <= tt < -3,
    2 & quad -3 <= tt < -2,
    -2 & quad -2 <= tt < -1,
    -1 & quad -1 <= tt < 0,
    0 & quad 0 <= tt < 1,
    3 & quad 1 <= tt < 2,
    1 & quad 2 <= tt < 3,
    0 & quad tt >= 3.
  )
$

#step[2. Define a unit pulse]
Use the course convention for the unit step.
$ uu(tt) = cases(0 & quad tt < 0, 1 & quad tt >= 0). $
A delayed step $uu(tt-ab)$ first reaches one at $tt=ab$. For $ab < bb$, subtract two steps to obtain a pulse of unit height.
$
  uu(tt - ab) - uu(tt - bb) = cases(1 & quad ab <= tt < bb, 0 & quad outside).
$
*At a jump.* Choosing $uu(0)=1$ assigns the value on the right to the transition point.

#step[3. Weight the pulses]
Multiply each pulse by its amplitude and add the six nonzero intervals.
$
  ss(tt) & = [uu(tt + 4) - uu(tt + 3)] \
         & quad + 2 [uu(tt + 3) - uu(tt + 2)] \
         & quad - 2 [uu(tt + 2) - uu(tt + 1)] \
         & quad - [uu(tt + 1) - uu(tt)] \
         & quad + 3 [uu(tt - 1) - uu(tt - 2)] \
         & quad + [uu(tt - 2) - uu(tt - 3)].
$

#pagebreak()
= 2. Combining and checking the terms

#step[4. Use the change at each jump]
Combine steps with equal delays. Each coefficient is the new level minus the previous level. At $tt=-2$, the change is $-2-2=-4$. At $tt=0$, it is $0-(-1)=1$.
#table(
  columns: (1fr, 1fr, 1fr, 1.15fr),
  table.header([*Time*], [*Before*], [*After*], [*Change*]),
  ..facts
    .q2
    .knots
    .enumerate()
    .map(((i, knot)) => (
      [$#knot$],
      [$#facts.q2.levels.at(i)$],
      [$#facts.q2.levels.at(i + 1)$],
      [$#facts.q2.jumps.at(i)$],
    ))
    .flatten(),
)

The initial value is zero, so the reduced expression is
#answer[
  $
    ss(tt) & = uu(tt + 4) + uu(tt + 3) - 4 uu(tt + 2) \
           & quad + uu(tt + 1) + uu(tt) + 3 uu(tt - 1) \
           & quad - 2 uu(tt - 2) - uu(tt - 3).
  $
]

#step[5. Reconstruct the levels]
All steps are zero before $-4$. Add each coefficient as its step turns on.
#eq($ 0, quad 1, quad 2, quad -2, quad -1, quad 0, quad 3, quad 1, quad 0. $)
On $-2 <= tt < -1$, the first three steps contribute.
#eq($ ss(tt) = 1 + 1 - 4 = -2. $)
On $0 <= tt < 1$, two more steps contribute.
#eq($ ss(tt) = 1 + 1 - 4 + 1 + 1 = 0. $)
From $tt=3$ onward, all steps equal one.
#eq($ ss(tt) = 1 + 1 - 4 + 1 + 1 + 3 - 2 - 1 = 0. $)
The resulting levels agree with Fig. 2 and the pulse expansion in Step 3.
