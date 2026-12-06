# Signals and Systems Coursework

Eight solution reports and one midterm solution from Signals and Systems at the University of Science, VNU-HCM. The work covers waveform analysis, continuous-time system properties, Laplace transforms, and circuit modeling.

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
| Midterm | Output-signal derivation and resistor-current calculations | [Midterm](reports/midterm/Signals-and-Systems-Midterm.pdf) |

![Source network with three voltage sources and a load resistor](assets/session-07-source-network.png)

Session 7 converts three parallel voltage-source branches to Norton form before computing the current through the load. In the worked example the equivalent source is 24 A in parallel with 1/3 ohm, and the 1-ohm load carries 6 A.

![Circuit with a switch, two inductor branches, and two capacitors](assets/session-07-switching-circuit.png)

The switching example fixes current directions and voltage polarities before transforming the inductor and capacitor initial conditions.

![RC ladder with series resistors R1 and R3 and a capacitor at the output](assets/session-08-rc-ladder.png)

Session 8 applies capacitor-voltage continuity and Kirchhoff's current law to calculate branch currents immediately after switching. The second example derives the RC transfer function and uses delayed unit steps to find the output for a piecewise input.

## Rebuild

1. Install [Typst](https://typst.app/) along with Times New Roman and Cambria Math.
2. From the repository root, build the desired report. For example:

```sh
typst compile --pdf-standard a-2u reports/session-08/main.typ Signals-and-Systems-Session-08.pdf
```

3. Locate the equivalent circuit in the report, then check reference directions, units, and initial conditions against the equations.

## FAQ

**Are the equations selectable?** Yes. The PDFs contain Typst math and vector drawings. The PNGs on this page are previews of selected diagrams.

**Why are the reports in Vietnamese?** The source and PDFs preserve the course submission language. The repository guide and figure descriptions use American English.

**Are these official answer keys?** The repository contains the student's worked solutions. Lecturer materials and other students' submissions remain with their respective sources.

See the [release](https://github.com/lhlizdabezt/TinHieuHeThong/releases/latest) for the source snapshot and the latest session PDF.