#set document(title: "Transfer Functions and Frequency Response", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 22mm, y: 22mm), footer: context [
  #set text(size: 9pt, fill: luma(34%))
  Luong Hai Long #h(1fr) Signals and Systems   /   Session 9 #h(1fr) #counter(page).display()
])
#set text(font: "Times New Roman", size: 12pt, lang: "en", region: "US")
#set par(leading: .62em, spacing: .75em)
#show math.equation: set text(font: "Cambria Math")
#let accent = rgb("#125D60")
#show heading: set text(font: "Linux Biolinum", fill: accent, size: 16pt)
#show heading: set block(above: 18pt, below: 10pt)
#let title(body) = [
  #text(size: 10pt, font: "Linux Biolinum", weight: "bold", fill: accent, tracking: .7pt)[SIGNALS AND SYSTEMS    /    SESSION 9]
  #v(4pt)
  #text(size: 23pt, weight: "bold")[#body]
  #v(5pt)
  #line(length: 100%, stroke: 0.8pt + accent)
]
#title[Transfer Functions and Frequency Response]

= 1. A loaded RC network

The input drives a series capacitor $C_1$ followed by a shunt resistor $R_1$. The second stage consists of a series resistor $R_2$ and a shunt capacitor $C_2$. The output is the voltage across $C_2$. Take both capacitors as initially uncharged.

#figure(
  image("rc-network.png", width: 97%, alt: "Input through C1 to node A, with R1 to ground. R2 connects A to the output across C2. The second drawing replaces the input section with its Thevenin equivalent."),
  caption: [Original network and its Thévenin equivalent at node A. The diagram labels the equivalent source and impedance with the subscript “tđ.”],
)

*Open-circuit voltage.* Disconnect $R_2$ and $C_2$ from node A. Since $Z_(C_1)=1/(s C_1)$, the voltage divider gives
$
 E_"th" = V_i(s) frac(R_1,Z_(C_1)+R_1)=V_i(s) (s R_1 C_1)/(1+s R_1 C_1).
$

*Source impedance.* Short the ideal voltage source. Looking into the first stage, $C_1$ and $R_1$ are now in parallel.
$
 Z_"th" = (R_1 Z_(C_1))/(R_1 + Z_(C_1)) = R_1/(1+s R_1 C_1).
$

*Loaded output.* Reconnect the second stage. The source impedance appears in series with $R_2$ and $Z_(C_2)$. This is where loading enters the calculation.
$
 V_o(s) = E_"th" Z_(C_2)/(Z_"th"+R_2+Z_(C_2)) = frac(E_"th",1+s R_2 C_2+s C_2 Z_"th").
$
Substituting the two expressions above gives
$
 H(s) &= V_o(s)/V_i(s) = (s R_1 C_1)/((1+s R_1 C_1)(1+s R_2 C_2)+s R_1 C_2) \
      &= (s R_1 C_1)/(1+s(R_1 C_1+R_1 C_2+R_2 C_2)+s^2 R_1 R_2 C_1 C_2).
$
The cross term $s R_1 C_2$ disappears if one simply multiplies the two isolated stage gains. With positive component values, the gain vanishes at DC and at infinite frequency, as expected for a band-pass circuit.

#pagebreak()
#title[Reading the Frequency Response]

= 2. Classifying a third-order filter

Expand the denominator before substituting $s = j omega$.
$
 H(s) = s^3 / ((s + 2)(s + 3)(s + 4)+2) = s^3 /(s^3+9s^2+26s+26).
$
At DC, $H(0)=0$. For $omega != 0$, divide both polynomials by $(j omega)^3$.
$
 H(j omega) = 1/(1 + frac(9,j omega) + frac(26,(j omega)^2) + frac(26,(j omega)^3)) arrow.r 1 quad "as" quad omega arrow.r infinity.
$
The network has a *high-pass response*. Its cubic denominator has positive coefficients and #box[$9 times 26 > 26$], satisfying the third-order Routh–Hurwitz stability criterion.

= 3. Magnitude of a two-pole response

Factor out the constant in each denominator term before taking absolute values.
$
 H(s) = (s+1)/((s+2)(s+3)), quad H(j omega) = 1/6 dot.op (1+j omega)/((1+j omega/2)(1+j omega/3)).
$
Since $abs(1+j x) = sqrt(1+x^2)$ for real $x$,
$
 abs(H(j omega)) = sqrt(1+omega^2)/(6 sqrt(1+(omega/2)^2) sqrt(1+(omega/3)^2)).
$
The magnitude starts at $1/6$ at DC. Above the highest break frequency, the two poles and one zero give an asymptotic slope of $-20$ dB per decade.

#figure(
  image("frequency-response.png", width: 100%, alt: "Magnitude responses of the loaded RC network, the high-pass filter, and the two-pole function."),
  caption: [Numerical checks for the three examples.],
)
#text(size: 10.8pt)[For the first plot, $R_1=R_2=1 Omega$ and $C_1=C_2=1$ F. These illustrative values give a peak gain of $1/3$ at $1$ rad/s. All three curves come from the equations above.]
