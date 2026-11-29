{
  "title": "Design of an 8 GHz Oscillator using Negative-Resistance (ATF-33143)",
  "url": "/projects/ee456_design_05/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Negative-resistance oscillator synthesis at 8 GHz using common-gate conversion, feedback-reactance optimization, and transmission-line termination/resonator networks (MATLAB • Touchstone).",
  "topics": [
    "negative-resistance oscillator",
    "8ghz",
    "atf-33143",
    "resonator design",
    "stability analysis",
    "transmission-line matching",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "543198617",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Design of an 8 GHz Oscillator using Negative-Resistance (ATF-33143)",
  "date": "2025-05-08T00:00:00",
  "preview": "assets/img/ee456/design05/thumbnail.png"
}

## Overview {#overview}
**Course:** EE-456 RF & Microwave Active Circuit Design  
**Project:** Design Project 05 — 8 GHz Negative-Resistance Oscillator  
**Author:** Steven Placzek  
**Date:** 2025-05-08  
**Frequency:** 8 GHz  
**Device / Bias:** ATF-33143 GaAs pHEMT @ \(V*{DS} = 4\ \text{V}\), \(I*{DS} = 80\ \text{mA}\)  
**Tooling:** MATLAB (Touchstone I/O, indefinite-admittance conversion, parameter sweeps)

This project follows the **negative-resistance oscillator workflow**: convert the device to **common-gate**, add **gate feedback reactance** to drive the input toward instability, then synthesize **termination** and **resonator** networks (ideal transmission lines) to realize target reflection coefficients and verify the resulting \(\Gamma*{\text{in}}\) and \(Z*{\text{in}}\) at 8 GHz.

---

## Design Targets {#design-targets}
- \(f_0 = 8\ \text{GHz}\), \(Z_0 = 50\ \Omega\)
- **Convert** common-source S-parameters → **common-gate**
- **Optimize** gate feedback reactance \(X*B\) to maximize \(\lvert S*{11}\rvert\) (common-gate)
- **Replace** \(X_B\) with an **ideal short-circuited transmission-line stub**
- **Synthesize:**
  - **Drain termination network** to realize \(\Gamma_T\)
  - **Source resonator network** to realize \(\Gamma_R\)
- **Verify** \(\Gamma*{\text{in}}\) and \(Z*{\text{in}}\) with the termination attached

Core relationship used for verification:

$$
\Gamma_{\text{in}} = S_{11} + \frac{S_{12}S_{21}\Gamma_T}{1 - S_{22}\Gamma_T}
$$

---

## Task 1 — Common-Source → Common-Gate Conversion {#task-1--common-source--common-gate-conversion}
Starting from the ATF-33143 Touchstone file (common-source), the device was converted to **common-gate** using the **indefinite admittance matrix** method.

### Conversion Method {#conversion-method}
First, compute the 2-port Y-parameters from common-source S-parameters:

$$
\mathbf{Y} = Y_0 (\mathbf{I} - \mathbf{S})(\mathbf{I} + \mathbf{S})^{-1}
$$

Expand to the 3×3 indefinite admittance matrix by enforcing current conservation at each node:

$$
\mathbf{Y}^{(I)} = \begin{bmatrix} Y_{11} & Y_{12} & -(Y_{11}+Y_{12}) \\ Y_{21} & Y_{22} & -(Y_{21}+Y_{22}) \\ -(Y_{11}+Y_{21}) & -(Y_{12}+Y_{22}) & Y_{11}+Y_{12}+Y_{21}+Y_{22} \end{bmatrix}
$$

Extract common-gate parameters by selecting the gate (node 1) as the new common terminal:

$$
\mathbf{Y}_{\text{CG}} = \begin{bmatrix} Y_{33}^{(I)} & Y_{32}^{(I)} \\ Y_{23}^{(I)} & Y_{22}^{(I)} \end{bmatrix}
$$

Convert back to S-parameters:

$$
\mathbf{S}_{\text{CG}} = (\mathbf{I} - Z_0\mathbf{Y}_{\text{CG}})(\mathbf{I} + Z_0\mathbf{Y}_{\text{CG}})^{-1}
$$

### Results {#results}
**Common-source S-parameters @ 8 GHz (from Touchstone):**

|  Parameter  | Magnitude |  Phase  |
| :---------: | :-------: | :-----: |
| \(S\_{11}\) |  0.7373   | +84.18° |
| \(S\_{12}\) |  0.1486   | −33.05° |
| \(S\_{21}\) |  1.7979   | −22.87° |
| \(S\_{22}\) |  0.2815   | +83.13° |

**Common-gate S-parameters @ 8 GHz:**

|  Parameter  | Magnitude |  Phase  |
| :---------: | :-------: | :-----: |
| \(S\_{11}\) |  1.0823   | −17.95° |
| \(S\_{12}\) |  0.9455   | −26.68° |
| \(S\_{21}\) |  1.9676   | +96.82° |
| \(S\_{22}\) |  1.3885   | +81.73° |

---

## Task 2 — Optimum Gate Feedback Reactance {#task-2--optimum-gate-feedback-reactance}
A parametric sweep of \(X*B \in [-300, +300]\ \Omega\) was used to maximize \(\lvert S*{11}\rvert\) in common-gate configuration.

### Feedback Analysis {#feedback-analysis}
The feedback admittance matrix added to the common-gate Y-matrix:

$$
\mathbf{Y}_{\text{FB}} = \begin{bmatrix} Y_{fb} & -Y_{fb} \\ -Y_{fb} & Y_{fb} \end{bmatrix}, \quad Y_{fb} = \frac{1}{jX_B}
$$

Combined Y-matrix with feedback:

$$
\mathbf{Y}_{\text{total}} = \mathbf{Y}_{\text{CG}} + \mathbf{Y}_{\text{FB}}
$$

### Optimum Result {#optimum-result}
$$
\boxed{X_{B,\text{opt}} = +130\ \Omega}
$$

Equivalent lumped inductance at 8 GHz:

$$
L_B = \frac{X_B}{2\pi f_0} = \frac{130}{2\pi \cdot 8 \times 10^9} = 2.586\ \text{nH}
$$

**Common-gate S-parameters with optimum \(X_B\) @ 8 GHz:**

|  Parameter  | Magnitude |  Phase   |
| :---------: | :-------: | :------: |
| \(S\_{11}\) |  1.2295   | +17.05°  |
| \(S\_{12}\) |  1.2486   | −12.55°  |
| \(S\_{21}\) |  1.4692   | +123.23° |
| \(S\_{22}\) |  1.4487   | +102.96° |

---

## Task 3 — Transmission-Line Feedback Implementation {#task-3--transmission-line-feedback-implementation}
The optimum reactance was realized using an **ideal short-circuited stub** (\(Z_0 = 50\ \Omega\)).

### Stub Design {#stub-design}
For a short-circuited stub, the input impedance is:

$$
Z_{\text{SC}} = jZ_0 \tan(\theta_x)
$$

Setting \(Z\_{\text{SC}} = jX_B\):

$$
\theta_x = \arctan\left(\frac{X_B}{Z_0}\right) = \arctan\left(\frac{130}{50}\right)
$$

### Results {#results-1}
$$
\boxed{\theta_x = 0.3672\ \text{rad} = 21.04°}
$$

Physical dimensions at 8 GHz (free-space wavelength \(\lambda_0 = c/f_0 = 37.47\ \text{mm}\)):

$$
\frac{d}{\lambda} = \frac{\theta_x}{2\pi} = 0.0584
$$

$$
\ell = \frac{\theta_x}{2\pi} \cdot \lambda_0 = 2.190\ \text{mm}
$$

_(Physical length depends on actual propagation velocity if implemented on a substrate.)_

---

## Task 4 — Drain Termination Network {#task-4--drain-termination-network}
A transmission-line termination network (series-line + shunt shorted-stub) was synthesized to realize the target reflection coefficient.

### Network Topology {#network-topology}
```
         θ_T2
          ┃
    ──────┨──────○ Port
    θ_T1  ┃  Z_0
          ┃
         ═╧═ (SC)
```

### Target {#target}
$$
\boxed{\Gamma_T = 0.5000 \angle 162.019°}
$$

### Synthesis {#synthesis}
Convert to normalized impedance:

$$
z_T = \frac{1 + \Gamma_T}{1 - \Gamma_T}
$$

$$
y_T = \frac{1}{z_T}
$$

Using single-stub matching, the series line rotates the load admittance on the Smith chart, and the shunt stub cancels the susceptance. The network parameters were determined via contour sweeps over \((θ*{T1}, θ*{T2})\) design space (see plots below).

---

## Task 5 — Source Resonator Network {#task-5--source-resonator-network}
A transmission-line resonator network (series-line + shunt open-stub) was synthesized to realize the conjugate match condition.

### Network Topology {#network-topology-1}
```
         θ_R2
          ┃
    ──────┨──────○ Port
    θ_R1  ┃  Z_0
          ┃
          ○ (OC)
```

### Target {#target-1}
$$
\boxed{\Gamma_R = 0.7500 \angle -127.733°}
$$

### Open-Stub Susceptance {#open-stub-susceptance}
For an open-circuited stub:

$$
Y_{\text{OC}} = jY_0 \tan(\theta_{R2})
$$

$$
B_{\text{OC}} = Y_0 \tan(\theta_{R2})
$$

---

## Task 6 — Verification with Termination Attached {#task-6--verification-with-termination-attached}
With the termination network connected to the feedback-enhanced common-gate device, the input reflection coefficient is computed using:

$$
\Gamma_{\text{in}} = S_{11} + \frac{S_{12} S_{21} \Gamma_T}{1 - S_{22} \Gamma_T}
$$

### Final Results {#final-results}
$$
\boxed{\Gamma_{\text{in}} = 0.8403 \angle -17.172°}
$$

Converting to input impedance:

$$
Z_{\text{in}} = Z_0 \cdot \frac{1 + \Gamma_{\text{in}}}{1 - \Gamma_{\text{in}}}
$$

$$
\boxed{Z_{\text{in}} = 146.305\ \Omega}
$$

Extracted term (per course method):

$$
\tilde{Z}_R = 8.8188\ \Omega
$$

---

## Results Summary {#results-summary}
| Parameter               |                       Value | Notes                                            |
| :---------------------- | --------------------------: | :----------------------------------------------- |
| \(X_B\)                 |                       130 Ω | Maximizes \(\lvert S\_{11}\rvert\) (common-gate) |
| \(L_B\)                 |                    2.586 nH | Equivalent lumped inductance                     |
| \(\theta_x\)            |         0.3672 rad (21.04°) | Feedback stub electrical length                  |
| \(\Gamma_T\)            |  \(0.5000 \angle 162.019°\) | Drain termination reflection coefficient         |
| \(Z\_{\text{in}}\)      |                   146.305 Ω | With termination attached                        |
| \(\Gamma\_{\text{in}}\) |  \(0.8403 \angle -17.172°\) | With termination attached                        |
| \(\tilde{Z}\_R\)        |                    8.8188 Ω | Extracted term (course method)                   |
| \(\Gamma_R\)            | \(0.7500 \angle -127.733°\) | Source resonator reflection coefficient          |

---

## Plots {#plots}


  

    {{< figure "assets/img/ee456/design05/s11_vs_xb.png" "9d94b9e29cb4c6d15eca7e1143e98e9a587bb0d95596f0b23e9313284b285b50" "eager" >}}
  

  

    {{< figure "assets/img/ee456/design05/stability_vs_xb.png" "2fe6de25d7ac8447e23f680bc1b14e8dfe998d42209fadbbb099bac9a266bb0b" "eager" >}}
  

  

    {{< figure "assets/img/ee456/design05/gammaT_contours.png" "8f29a3bc4dc6421a99f9ccc35845b90c3df40110ef5cb1ee3bc4c1a09bb54f93" "eager" >}}
  

  

    {{< figure "assets/img/ee456/design05/gammaT_contours_raw.png" "2dcecc40bd502860617b0bac9765b37c063969039cf51ae2f4b729dc8b5aa8e9" "eager" >}}
  




---

## Design Methodology {#design-methodology}
The oscillator design follows the **negative-resistance** approach:

1. **Device configuration:** Common-gate topology naturally provides higher \(\lvert S\_{11}\rvert\) than common-source, facilitating the required instability.

2. **Feedback optimization:** Inductive feedback at the gate increases \(\lvert S\_{11}\rvert\) beyond unity, creating negative resistance at the input port.

3. **Termination network:** The drain termination presents \(\Gamma*T\) such that when combined with device S-parameters, \(\Gamma*{\text{in}}\) has sufficient magnitude for oscillation.

4. **Resonator network:** Must satisfy both conditions:
   - **Start-up:** \(\lvert\Gamma\_{\text{in}} \cdot \Gamma_R\rvert > 1\)
   - **Resonance:** \(\angle(\Gamma\_{\text{in}} \cdot \Gamma_R) = 0°\)

---

## Repository Contents {#repository-contents}
- **MATLAB synthesis scripts:** indefinite-Y conversion, feedback sweep, stability metrics, \(\Gamma\) sweeps
- **Touchstone file(s):** ATF-33143 S-parameters at the specified bias
- **Exported figures:** \(\lvert S\_{11}\rvert\) sweep, stability factors, \(\Gamma\) sweeps/contours

---

## Notes {#notes}
A complete oscillator design would additionally check the start-up/phase conditions (magnitude and phase closure around the loop). This page documents the synthesis steps and extracted \(\Gamma/Z\) results at 8 GHz. The **indefinite admittance matrix** technique cleanly converts between device configurations without re-measurement, while **transmission-line implementations** provide practical realizability at microwave frequencies.
