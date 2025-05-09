{
  "title": "Designing an 8 GHz Negative-Resistance Oscillator with an ATF-33143 GaAs pHEMT",
  "url": "/blog/2025/ee456-design-project-05/",
  "layout": "fullpage",
  "collection": "posts",
  "description": "",
  "topics": [
    "rf",
    "microwave",
    "oscillator",
    "negative-resistance",
    "phemt",
    "s-parameters",
    "matching-networks"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Designing an 8 GHz Negative-Resistance Oscillator with an ATF-33143 GaAs pHEMT",
  "date": "2025-05-08T23:46:00-05:00",
  "preview": "assets/img/ee456/design05/thumbnail.png"
}

I've published **EE-456 (RF & mm-Wave Active Circuits) — Design Project 05**: an **8 GHz negative-resistance oscillator** built around the **Avago ATF-33143 GaAs pHEMT** (biased at $$V_{DS} = 4\ \text{V}$$, $$I_{DS} = 80\ \text{mA}$$) using **common-gate topology with inductive gate feedback**.

---

## Design Overview {#design-overview}
The focus is **oscillator synthesis via S-parameter manipulation**: converting the device to common-gate configuration, introducing deliberate instability through feedback, and designing transmission-line termination/resonator networks to satisfy the oscillation conditions.

**Key design targets:**

- Oscillation frequency: 8 GHz
- Optimize gate reactance $$X_B$$ to maximize $$\lvert S_{11}\rvert$$
- Synthesize termination network for target $$\Gamma_T = 0.5000 \angle 162.019°$$
- Synthesize resonator network for target $$\Gamma_R = 0.7500 \angle -127.733°$$
- Verify $$\lvert\Gamma_{\text{in}} \cdot \Gamma_R\rvert > 1$$ with proper phase alignment

---

## Core Results {#core-results}
**Optimum feedback reactance:**

$$
X_{B,\text{opt}} = +130\ \Omega \quad \Rightarrow \quad L_B = 2.586\ \text{nH}
$$

**Verification with termination attached:**

$$
\Gamma_{\text{in}} = 0.8403 \angle -17.172°, \quad Z_{\text{in}} = 146.305\ \Omega
$$

The indefinite admittance matrix technique cleanly converts between device configurations, while parametric sweeps over feedback reactance reveal optimal operating points for maximum instability.

---

## What's Included {#whats-included}
- MATLAB synthesis/verification scripts
- Touchstone files for ATF-33143
- Contour plots showing $$\Gamma_T$$ over the design space

{{< figure "assets/img/ee456/design05/gammaT_contours.png" "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855" "eager" >}}

See the [full project page](/projects/ee456_design_05/) for detailed derivations, S-parameter tables, and network synthesis steps.
