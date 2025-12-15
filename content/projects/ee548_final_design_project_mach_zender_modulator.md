{
  "title": "Carrier-Depletion Silicon Photonic Mach-Zehnder Modulator Design",
  "url": "/projects/ee548_final_design_project_mach_zender_modulator/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Carrier-depletion silicon MZM in 220 nm SOI (Tidy3D MODE + CHARGE) meeting Vπ, ER, IL, and RC bandwidth specifications.",
  "topics": [],
  "groups": [
    "coursework"
  ],
  "toc": true,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Carrier-Depletion Silicon Photonic Mach-Zehnder Modulator Design",
  "preview": "assets/img/ee548/design-01/mzm_schematic.png"
}

**Course:** EE-548 Silicon Photonics  
**Deliverable:** Final Design Project 01 (**2025-12-15**)  
**Topic:** Carrier-depletion **Mach–Zehnder Modulator (MZM)** in a silicon rib waveguide at **λ = 1.55 µm**  
**Tools:** **Tidy3D** (MODE + CHARGE solvers), Python/Jupyter

---

## Project objective and specifications {#project-objective-and-specifications}
Design a silicon photonic MZM using a **reverse-biased lateral pn junction** to deplete carriers from the guided mode and induce a voltage-controlled phase shift.

### Target specifications {#target-specifications}
| Metric                   |  Requirement | Notes                                                      |
| ------------------------ | -----------: | ---------------------------------------------------------- |
| $V_\pi$                  |    $\le 5$ V | evaluated at **IL = 0.5 dB threshold**                     |
| Peak insertion loss (IL) | $\le 0.5$ dB | ON-state optical loss budget                               |
| Extinction ratio (ER)    |  $\ge 20$ dB | $\mathrm{ER}=P_\mathrm{max}-P_\mathrm{min}$ in dB          |
| $f_{\mathrm{3dB}}$       |  $\ge 1$ GHz | **RC-limited** estimate with $R_{\mathrm{sig}}=50\,\Omega$ |

---

## System-level architecture {#system-level-architecture}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/mzm_schematic.png" "01865ac6509257c3c0ba66e3165021487ca5231eff4b51c5f962620735b493aa" "eager" >}}
  </div>
</div>
<div class="caption">
  A <b>2×2 coupler → two arms → 2×2 coupler</b> interferometer. One arm contains a <b>carrier-depletion phase shifter</b> (reverse-biased pn junction), while the other arm serves as a reference.
</div>

The MZI optical output intensity is modeled (including arm loss) as:

$$
|I_\text{out}| = \frac{1}{4}\left| e^{-j\beta_1 L - \frac{\alpha_1}{2}L} + e^{-j\beta_2 L - \frac{\alpha_2}{2}L} \right|^2
$$

where $\beta = k_0\,\Re\{n_{\mathrm{eff}}\}$ and $\alpha$ is derived from $\Im\{n_{\mathrm{eff}}\}$.

---

## Device geometry {#device-geometry}
**Platform:** 220 nm SOI rib waveguide with 100 nm slab  
**Assigned waveguide width:** 540 nm  
**Metal contact placement:** ≥ 1.0 µm from the optical mode center (used: **1.15 µm**) to suppress metal absorption.

| Parameter               |   Value |
| ----------------------- | ------: |
| Waveguide width         |  540 nm |
| Rib height              |  220 nm |
| Slab thickness          |  100 nm |
| Contact-to-core spacing | 1.15 µm |
| Operating wavelength    | 1.55 µm |

---

## Task 1 — Waveguide mode analysis {#task-1--waveguide-mode-analysis}
The fundamental **TE mode** is solved using the MODE eigenmode solver.

- Extracted effective index: **$n\_{\mathrm{eff}} \approx 2.822$**
- Verified that the optical field at the metal interface satisfies **≥ 30 dB attenuation** to avoid significant metal loss.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/Task_1_Plots.png" "093fadb8d87c7d5f0f8be264c544dabaf7f9bf912b7e0b9712fd4911eab2182c" "eager" >}}
  </div>
</div>
<div class="caption">
  <b>Left:</b> TE-mode intensity on a linear scale (strong confinement in the rib). <b>Right:</b> dB-scale field map showing >30 dB attenuation at the metal contact locations.
</div>

---

## Task 2 — PN junction and carrier depletion {#task-2--pn-junction-and-carrier-depletion}
### Doping strategy {#doping-strategy}
A **symmetric lateral pn junction** is formed across the waveguide core.

| Region             |                      Concentration |
| ------------------ | ---------------------------------: |
| p (Na)             | $1\times10^{17}\ \mathrm{cm^{-3}}$ |
| n (Nd)             | $1\times10^{17}\ \mathrm{cm^{-3}}$ |
| p++ / n++ contacts | $1\times10^{19}\ \mathrm{cm^{-3}}$ |
| Junction offset    |                    0 nm (centered) |

Design intent:

- **Low core doping** ($10^{17}$ cm⁻³) reduces **free-carrier absorption (FCA)** and helps meet the IL constraint.
- A **centered junction** maximizes overlap between the depletion region and the optical mode.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/Task_2_Doping_Profile.png" "32e722b67c1540597dcaa68cb2a89419b5e673696b9727901667e61b7219df3b" "eager" >}}
  </div>
</div>
<div class="caption">
  <b>Left:</b> Full device doping map (including heavily doped contacts). <b>Right:</b> Zoom of the waveguide region showing a centered lateral pn junction.
</div>

### Charge solver results {#charge-solver-results}
Reverse bias expands the depletion region and **sweeps carriers out of the waveguide core**.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/electron_density_distribution.png" "82bde5cccb756cd0a2395855f0b383e165165fa42c9428329df244c6a8145a1f" "eager" >}}
  </div>
</div>
<div class="caption">
  Electron density (log scale) at 0 V, 2.5 V, and 5 V reverse bias. The depletion boundary moves laterally with bias.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/hole_density_distribution.png" "6e553cde4182940ac4d9bbf08f993f82ed9b67ba75dd0891ae9903c24d6ff6fb" "eager" >}}
  </div>
</div>
<div class="caption">
  Hole density (log scale) at 0 V, 2.5 V, and 5 V reverse bias. Symmetric depletion behavior is consistent with a centered junction.
</div>

---

## Task 3 — Voltage-dependent optical response {#task-3--voltage-dependent-optical-response}
Carrier depletion changes both:

- the **real part** of $n_{\mathrm{eff}}$ (phase modulation), and
- the **imaginary part** of $n_{\mathrm{eff}}$ (absorption / loss).

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/n_eff_components.png" "c909a15473aa13b871115ec8d2d1e5087a15b33c59d0ce2408bfc85c8ebeac79" "eager" >}}
  </div>
</div>

{{< caption >}}
<b>Left:</b> $\Re\{n_{\mathrm{eff}}\}$ increases with reverse bias as carriers are depleted (plasma dispersion). <b>Right:</b> $\Im\{n_{\mathrm{eff}}\}$ decreases as FCA reduces.
{{< /caption >}}


<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/Loss_dB_per_cm_vs_voltage.png" "11a74dfbe7730d1956db21c0bbae86ea058e56879066c6db3acbf97d1710e2a9" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/permittivity_change.png" "412a0f4e4c2a2e29199b5a5199e1fb8c3a98ad14d97f84dc2d8e9eab1fc8ad06" "eager" >}}
  </div>
</div>
<div class="caption">
  Additional views: waveguide propagation loss decreases with bias (lower FCA), and the permittivity perturbation is localized around the depleted junction region.
</div>

---

## Task 4 — Length optimization and performance metrics {#task-4--length-optimization-and-performance-metrics}
### Length selection {#length-selection}
A length sweep is used to choose a phase-shifter length that yields strong extinction at 0 V while preserving bandwidth.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/Length_Sweep.png" "8b5920a7c0b9e1433e1640ebaa6d16b5e63bb1da69b4934f03495eca74a0aa6e" "eager" >}}
  </div>
</div>

{{< caption >}}
Transmission response vs voltage for several candidate lengths. Longer phase shifters reduce required voltage for a given phase shift, but increase capacitance and reduce $f_{\mathrm{3dB}}$.
{{< /caption >}}


**Selected phase-shifter length:** **$L = 0.90$ cm**

### Final transmission response {#final-transmission-response}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/Final_Intensity_Plot_with_ER_IL.png" "22288fd9bf6db07a31864c9a58aec00bda14f44156e48a731cae14c9616424c2" "eager" >}}
  </div>
</div>

{{< caption >}}
Final MZI transmission curve (selected <b>L = 0.90 cm</b>). The IL threshold is set at <b>−0.5 dB</b>. The measured <b>$V_\pi$</b> is the voltage from the transmission minimum to the IL threshold crossing. ER is the dB difference between peak and minimum.
{{< /caption >}}


### Electrical parasitics and RC bandwidth {#electrical-parasitics-and-rc-bandwidth}
The pn junction capacitance per unit length decreases with reverse bias. At the operating point $V=V_\pi/2$, the extracted capacitance is used to estimate the **RC-limited** electrical bandwidth:

$$
C_\text{device} \approx C_j(V_\pi/2)\,L,\qquad
f_{\mathrm{3dB}} \approx \frac{1}{2\pi R_{\mathrm{sig}} C_\text{device}}
$$

<div class="row">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee548/design-01/capacitance_vs_voltage.png" "00a7a2b80c416972eebd8b89f67b0b9a5f8d29ae02cfd8a07ec6b9796fba1f9b" "eager" >}}
  </div>
</div>
<div class="caption">
  Junction capacitance per cm extracted from the CHARGE solver. Capacitance decreases as the depletion width increases.
</div>

---

## Final results and specification compliance {#final-results-and-specification-compliance}
### Summary table {#summary-table}
| Parameter                       |      Achieved |     Spec | Pass? |
| ------------------------------- | ------------: | -------: | :---: |
| $V_\pi$ (at IL threshold)       |   **3.952 V** |  ≤ 5.0 V |  ✅   |
| Peak IL                         |  **0.302 dB** | ≤ 0.5 dB |  ✅   |
| ER                              |  **22.69 dB** |  ≥ 20 dB |  ✅   |
| $f_{\mathrm{3dB}}$ (RC-limited) | **2.245 GHz** |  ≥ 1 GHz |  ✅   |

**Derived figure-of-merit:**

- $V_\pi\cdot L = 3.56\ \mathrm{V\cdot cm}$ (single-arm phase shifter, $L=0.90$ cm)

### Operating point used for bandwidth calculation {#operating-point-used-for-bandwidth-calculation}
- $V_\pi/2 = 1.98$ V
- $C_j(V_\pi/2) \approx 1.575\ \mathrm{pF/cm}$
- $C_\text{device} \approx 1.418\ \mathrm{pF}$ (for $L=0.90$ cm)
- $R_{\mathrm{sig}} = 50\,\Omega \Rightarrow f_{\mathrm{3dB}} \approx 2.245$ GHz

---

## Design takeaways {#design-takeaways}
- **Low symmetric doping** ($10^{17}$ cm⁻³) is effective for meeting the IL budget, while still providing sufficient phase shift when paired with a longer phase shifter.
- The chosen **9 mm** device length balances:
  - lower $V_\pi$ (longer device),
  - reduced bandwidth (larger capacitance), and
  - ON-state loss (reduced FCA with depletion).

### Potential improvements {#potential-improvements}
- **Asymmetric doping** or **junction offset optimization** could reduce $V_\pi\cdot L$ while preserving IL.
- A more complete RF model (series resistance, electrode geometry, traveling-wave effects) would refine the $f_{\mathrm{3dB}}$ estimate beyond a lumped RC approximation.

---

## Files and reproducibility {#files-and-reproducibility}
This page is built from the finalized (graded) simulation outputs:

- MODE solver results (TE mode, $n_{\mathrm{eff}}$)
- CHARGE solver results (carrier distributions, capacitance)
- Python/Jupyter post-processing (MZI transfer function, ER/IL/Vπ extraction, RC bandwidth)

If you want this page to link to your notebook/report directly, place your PDFs/notebooks in your repo (e.g., `assets/pdf/ee548/design-01/`) and add links here.
