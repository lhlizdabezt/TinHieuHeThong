# Signals and Systems Coursework

These English editions cover nine sessions and one midterm at the University of Science, Vietnam National University Ho Chi Minh City. The work covers waveform analysis, continuous-time system properties, Laplace transforms, circuit modeling, and frequency response.

## Reports

| Session | Topics | PDF |
| --- | --- | --- |
| 1 | Mean and RMS values, piecewise signals, and unit-step representations | [Session 1](reports/session-01/Signals-and-Systems-Session-01.pdf) |
| 2 | Linearity and causality for continuous-time systems | [Session 2](reports/session-02/Signals-and-Systems-Session-02.pdf) |
| 3 | One-sided Laplace transforms, inverse transforms, and capacitor switching | [Session 3](reports/session-03/Signals-and-Systems-Session-03.pdf) |
| 4 | Convolution and output response, voltage-reference conventions, and circuit topology | [Session 4](reports/session-04/Signals-and-Systems-Session-04.pdf) |
| 5 | Equivalent resistance, node potentials, branch currents, KCL, and op-amp gain | [Session 5](reports/session-05/Signals-and-Systems-Session-05.pdf) |
| 6 | Nodal and mesh analysis | [Session 6](reports/session-06/Signals-and-Systems-Session-06.pdf) |
| 7 | Thévenin and Norton equivalents, current division, and Laplace-domain mesh equations | [Session 7](reports/session-07/Signals-and-Systems-Session-07.pdf) |
| 8 | Capacitor switching, RC transfer functions, and response to a piecewise input | [Session 8](reports/session-08/Signals-and-Systems-Session-08.pdf) |
| 9 | Loaded RC network, third-order high-pass filter, and two-pole frequency response | [Session 9](reports/session-09/Signals-and-Systems-Session-09.pdf) |
| Midterm | Output-signal derivation and resistor-current calculations | [Midterm](reports/midterm/Signals-and-Systems-Midterm.pdf) |

![Source network with three voltage sources and a load resistor](assets/session-07-source-network.png)

Session 7 converts three parallel voltage-source branches to Norton form before computing the current through the load. In the worked example the equivalent source is 24 A in parallel with 1/3 ohm, and the 1-ohm load carries 6 A.

![Circuit with a switch, two inductor branches, and two capacitors](assets/session-07-switching-circuit.png)

The switching example fixes current directions and voltage polarities before transforming the inductor and capacitor initial conditions.

![RC ladder with series resistors R1 and R3 and a capacitor at the output](assets/session-08-rc-ladder.png)

Session 8 applies capacitor-voltage continuity and Kirchhoff's current law to calculate branch currents immediately after switching. The second example derives the RC transfer function and uses delayed unit steps to find the output for a piecewise input.

### Checking the switch and load calculations

Run `python reports/check_circuits.py` from the project directory with Python 3.10 or later. It checks the divider in Session 7 on 256 resistor combinations and compares the Norton load current with a nodal solution. In Session 8, the capacitor starts at 2 V. Closing the switch gives 10/3 A through the input resistor, splitting into 8/3 A and 2/3 A. The script also checks the response to three input changes at 501 time points for each of three time constants.

## Checking the transfer functions

![Magnitudes of the RC ladder, high-pass filter, and two-pole example](reports/session-09/frequency-response.png)

Session 9 derives the loaded circuit response from its Thévenin equivalent. The first plot uses 1-ohm resistors and 1-farad capacitors for a normalized example. The gain peaks at one-third at 1 rad/s. A separate nodal solution checks the expression at 401 frequencies for each of two component sets.

Run `python reports/session-09/check_response.py` with NumPy and Matplotlib installed. The script also checks the high-pass polynomial, pole stability, and the closed-form magnitude of the third transfer function. It regenerates the figure above.

## Rebuild

1. Install [Typst](https://typst.app/) with Times New Roman, Cambria Math, and Linux Biolinum.
2. From the repository root, build the desired report. For example:

```sh
typst compile --pdf-standard a-2u reports/session-09/main.typ Signals-and-Systems-Session-09.pdf
```

3. Locate the equivalent circuit in the report, then check reference directions, units, and initial conditions against the equations.

## FAQ

**Are the equations selectable?** Yes. The PDFs contain Typst math and vector drawings. The PNGs on this page are previews of selected diagrams.

**Which reports are available in English?** All ten reports are in English. Sessions 1 through 8 and the midterm retain the original calculations and diagrams. The English editions omit student numbers and shorten the front matter.

**Are these official answer keys?** The repository contains the student's worked solutions. Lecturer materials and other students' submissions remain with their respective sources.

Download the [release](https://github.com/lhlizdabezt/TinHieuHeThong/releases/latest) for all ten PDFs, their editable sources, and the checksums.
