#import "config.typ": *
#import "facts.typ": facts
#show: style

#set page(
  header: align(right)[Signals and Systems · 25DTV_DKD2],
  footer: context [#set par(first-line-indent: 0pt)
    #meta.student #h(1fr) #counter(page).display()],
)

#align(center)[*Signals and Systems, Session 2*]
#align(center)[Luong Hai Long  /  Section 25DTV_DKD2  /  Instructor: Tran Xuan Tan, M.S.]


= 1. Testing linearity

Show that the system in Fig. 1 is linear for differentiable inputs.

#figure(
  system-diagram(),
  caption: [The system adds a scaled input and a scaled derivative.],
  supplement: [Fig.],
)

#step[1. Specify the input and output]
For a differentiable input $xx(tt)$, the output is
$ yy(tt) = 3 frac(dd xx(tt), dd tt) + 5 xx(tt). $ <q1-law>
To prove superposition, show that any linear combination of two inputs yields the same linear combination of their outputs. The coefficients $aa$ and $bb$ are constants.

#step[2. Compute the individual responses]
Apply the rule separately to the two inputs.
$
  yy_1(tt) & = 3 frac(dd xx_1(tt), dd tt) + 5 xx_1(tt), \
  yy_2(tt) & = 3 frac(dd xx_2(tt), dd tt) + 5 xx_2(tt).
$ <q1-separate>

#step[3. Evaluate a linear combination]
Set $xx(tt)=aa xx_1(tt)+bb xx_2(tt)$. Differentiate term by term.
$
  yy(tt) & = 3 frac(dd [aa xx_1(tt) + bb xx_2(tt)], dd tt)
           + 5 [aa xx_1(tt) + bb xx_2(tt)] \
         & = 3 aa frac(dd xx_1(tt), dd tt) + 3 bb frac(dd xx_2(tt), dd tt)
           + 5 aa xx_1(tt) + 5 bb xx_2(tt) \
         & = aa [3 frac(dd xx_1(tt), dd tt) + 5 xx_1(tt)]
           + bb [3 frac(dd xx_2(tt), dd tt) + 5 xx_2(tt)] \
         & = aa yy_1(tt) + bb yy_2(tt).
$ <q1-proof>

#answer[*Result.* Superposition holds. This system is *linear* on the space of differentiable inputs.]
Setting $aa=bb=1$ gives additivity. Setting $bb=0$ gives homogeneity. A zero input gives a zero output.

#pagebreak()
= 2. Causality of a differential system

For the differential equation below, decide whether the output $yy(tt)$ depends on future values of the input $xx(tt)$.
$
  2 frac(dd^3 yy, dd tt^3) + 3 frac(dd^2 yy, dd tt^2)
  + 4 frac(dd yy, dd tt) + yy
  &= 3 frac(dd^4 xx, dd tt^4) + 2 frac(dd^3 xx, dd tt^3) \
  &quad + 4 frac(dd^2 xx, dd tt^2) + 2 frac(dd xx, dd tt) + 3 xx.
$ <q2-law>
All terms refer to the same instant $tt$. Assume $xx(tt)$ has four continuous derivatives so the equation holds in the ordinary sense.

#step[1. Specify the initial conditions]
For a causal system, the output at $tt_0$ can depend only on the input at $tt <= tt_0$ and the fixed initial state. The third-order output equation needs three initial values.
$ yy(tt_initial), quad yy'(tt_initial), quad yy''(tt_initial). $ <q2-initial>
Here $tt_initial$ denotes the initial time. Fix these data independently of any future input. Initial rest sets all three to zero. The question leaves these data unspecified, so this solution treats the equation as an initial-value problem.

#step[2. Evaluate derivatives from past inputs]
For a differentiable input, a left-hand limit gives the derivative.
$
  xx'(tt_0) = lim_(eps -> 0^+) frac(xx(tt_0) - xx(tt_0 - eps), eps).
$ <q2-left-derivative>
Because $tt_0-eps < tt_0$, the limit uses current and past samples. Apply the same argument successively to the continuous derivatives up to order four.

#step[3. Isolate the highest output derivative]
Write $ff(tt)$ for the forcing term.
$
        ff(tt) & = 3 xx^((4))(tt) + 2 xx^((3))(tt)
                 + 4 xx''(tt) + 2 xx'(tt) + 3 xx(tt), \
  yy^((3))(tt) & = 1/2 [ff(tt) - 3 yy''(tt) - 4 yy'(tt) - yy(tt)].
$ <q2-normal>
Starting at $tt_initial$, the input and its derivatives determine the forcing term at every instant.

#pagebreak()
= 2. Proof and scope of the result

#step[4. Compare two inputs with a shared history]
Suppose two sufficiently smooth inputs agree through $tt_0$.
$ xx_1(tau) = xx_2(tau), quad every tau <= tt_0. $ <q2-same-past>
Their derivatives through order four also agree through $tt_0$. Thus $ff_1(tt)=ff_2(tt)$ throughout $[tt_initial,tt_0]$.

Let $yy_1$ and $yy_2$ start with the same initial data. Subtract the equations and set $ww(tt)=yy_1(tt)-yy_2(tt)$.
$ 2 ww^((3))(tt) + 3 ww''(tt) + 4 ww'(tt) + ww(tt) = 0, $ <q2-difference>
$ ww(tt_initial) = ww'(tt_initial) = ww''(tt_initial) = 0. $ <q2-zero-initial>
The unique solution of the homogeneous equation with zero initial data is $ww(tt)=0$. Therefore,
$ yy_1(tt) = yy_2(tt), quad tt_initial <= tt <= tt_0. $ <q2-same-output>
The input histories determine the same output through the present, even if the inputs diverge afterward.

#answer[
  *Result.* For sufficiently smooth inputs and fixed initial data independent of future inputs, this initial-value problem defines a causal system.

  *Limitation.* The equation alone leaves the input-output map unspecified until initial or boundary conditions are supplied.
]

#step[5. Distinguish causality from physical realizability]
The highest derivative orders are four for the input and three for the output. At initial rest with zero input prehistory, the Laplace transform gives
$
  HH(ss) = frac(YY(ss), XX(ss)) =
  frac(3 ss^4 + 2 ss^3 + 4 ss^2 + 2 ss + 3, 2 ss^3 + 3 ss^2 + 4 ss + 1).
$ <q2-transfer>
The numerator degree exceeds the denominator degree. This improper transfer function includes ideal differentiation, which would require unbounded high-frequency gain.

The derivative orders constrain physical realization. Causality follows from the shared-history test above.
