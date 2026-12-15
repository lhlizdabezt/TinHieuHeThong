"""Check all three Session 9 transfer functions and plot the normalized responses."""
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def ladder(s, r1, r2, c1, c2):
    """Transfer function from the series input capacitor to the shunt output capacitor."""
    return s * r1 * c1 / (1 + s * (r1*c1 + r1*c2 + r2*c2) + s**2 * r1*r2*c1*c2)


def nodal(s, r1, r2, c1, c2):
    # Independent check with unit input and unknowns [node A, output].
    y = np.array([[s*c1 + 1/r1 + 1/r2, -1/r2],
                  [-1/r2, s*c2 + 1/r2]])
    return np.linalg.solve(y, [s*c1, 0])[1]


def check():
    w = np.logspace(-2, 2, 401)  # rad/s
    s = 1j * w
    for parts in [(1, 1, 1, 1), (1800, 3300, 1e-6, 2.2e-6)]:
        independent = np.array([nodal(z, *parts) for z in s])
        np.testing.assert_allclose(ladder(s, *parts), independent, rtol=2e-12, atol=1e-14)
    bp = np.abs(ladder(s, 1, 1, 1, 1))
    np.testing.assert_allclose(bp.max(), 1/3)
    assert w[bp.argmax()] == 1
    hp = np.abs(s**3 / ((s+2)*(s+3)*(s+4)+2))
    np.testing.assert_allclose(hp, np.abs(s**3 / (s**3 + 9*s**2 + 26*s + 26)))
    assert np.all(np.roots([1, 9, 26, 26]).real < 0)
    assert np.all(np.diff(hp) > 0)
    mag = np.abs((s+1) / ((s+2)*(s+3)))
    np.testing.assert_allclose(mag, np.sqrt(1+w**2) / (6*np.sqrt(1+(w/2)**2)*np.sqrt(1+(w/3)**2)))
    print("Nodal, polynomial, stability and magnitude checks passed.")
    return w, bp, hp, mag


def plot(w, *responses):
    fig, axes = plt.subplots(1, 3, figsize=(10.2, 3.15), layout="constrained")
    titles = ["1   RC ladder", "2   High-pass filter", "3   One zero, two poles"]
    for ax, y, title, color in zip(axes, responses, titles, ["#12685F", "#244D79", "#A44C24"]):
        ax.semilogx(w, y, color=color, lw=2.4)
        ax.set_title(title, loc="left", fontsize=12, fontweight="bold", pad=10, color=color)
        ax.grid(True, alpha=.24)
        ax.set_xlim(.01, 100)
        ax.set_ylim(0, max(y)*1.12)
        ax.set_xlabel("Angular frequency (rad/s)")
        ax.spines[["top", "right"]].set_visible(False)
    axes[0].set_ylabel("Magnitude (V/V)")
    fig.savefig(Path(__file__).with_name("frequency-response.png"), dpi=190, facecolor="white")


if __name__ == "__main__":
    plot(*check())
