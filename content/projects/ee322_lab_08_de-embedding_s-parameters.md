{
  "title": "De-Embedding Device S-Parameters from Vector Network Analyzer Measurments",
  "url": "/projects/ee322_lab_08_de-embedding_s-parameters/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Vector Network Analyzer (VNA) measurements of LPF/HPF frequency response with 2x-thru de-embedding (Touchstone • Python • SciPy).",
  "topics": [
    "vna",
    "s-parameter de-embedding",
    "2x-thru",
    "touchstone",
    "python",
    "scipy",
    "lpf hpf measurement"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "5597803095",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "De-Embedding Device S-Parameters from Vector Network Analyzer Measurments",
  "preview": "assets/img/ee322/lab-08/thumbnail.png"
}

## Overview {#overview}
- **Course:** EE-322 — Electronics Lab II
- **Project:** Laboratory Portfolio Notebook Entry
- **Title:** Lab 08 -- Vector Network Analyzer Basics and S-Parameter De-Embedding
- **Author:** Steven Placzek
- **Date:** 2025-04-28
- **Tools:** Keysight P9371A VNA • Keysight ECal • RF demo board (LPF/HPF) • Python (NumPy/SciPy/Matplotlib) • Touchstone (.s1p/.s2p)

---

This lab focused on using a **Vector Network Analyzer (VNA)** to measure **S-parameters** and then applying **de-embedding** to remove the measurement fixture’s influence from the results.

Two devices on an RF demo board were characterized over a **1–60 MHz** sweep:

- **Low‑Pass Filter (LPF)** section of the demo board
- **High‑Pass Filter (HPF)** section of the demo board

The main deliverable was a repeatable workflow that:

1. Loads VNA-exported **Touchstone** data.
2. Converts the measured **S-parameters** into a cascaded form (**chain-scattering / T-parameters**).
3. Uses a **2x‑Thru** fixture measurement to estimate **half‑fixtures** via a matrix square root.
4. Removes the fixture halves from both sides of the DUT measurement.
5. Plots and compares **raw vs. de‑embedded** responses.

> **Correction applied:** An initial draft computed `thru_half` but did not use it. This page uses the **Thru** measurement directly (2x‑thru / half‑fixture method), so the fixture’s transmission line effects are actually removed.

---

## Measurement Setup {#measurement-setup}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/setup_overview.png" "03dcbbebdba72f4a0df5b95ebc5c0bdefa5bec84e5c2e15957d3499f5d5b57b1" "eager" >}}
  </div>
</div>

<div class="caption">
  Keysight P9371A VNA with ECal module and RF demo board sections used for the LPF/HPF measurements.
</div>

### Calibration / reference measurements {#calibration--reference-measurements}
The dataset includes fixture reference structures measured on the same sweep grid:

- **Open** (reflection standard)
- **Short** (reflection standard)
- **Thru** (2‑port “fixture + fixture” path)

For the de‑embedding shown on this page, the **Thru** measurement is treated as a **2x‑thru** structure:

- `Thru ≈ Fixture_half ∘ Fixture_half`

---

## Theory Snapshot {#theory-snapshot}
A VNA measures the cascaded network it “sees” between its two ports:

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/measurement_topology.png" "a47c2e6a900d40e5baa2ca91504a5f076b0848f4ae229f2f57092bff74dae4e7" "lazy" >}}
  </div>
</div>

### S-parameters {#s-parameters}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/sparameter_directions.png" "3a61b9d17420c9ddc7db170215719212ea5ba1f11ca0785787fd00e9020dfe41" "lazy" >}}
  </div>
</div>

### Cascading via chain-scattering (T) parameters {#cascading-via-chain-scattering-t-parameters}
S-parameters do **not** cascade by simple matrix multiplication. To cascade/de-cascade fixture networks, we convert to **T** (chain-scattering) parameters:

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/s_to_t_conversion.png" "b755cf370e1d9dd92638fe043d18109b0f9a40e2b05bb821d348accbfe96eefb" "lazy" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/deembed_equation.png" "e70c4769d3d93c704fb20ea2ed574a5859dedbc1fc200289847f96e90cc2b68f" "lazy" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/t_to_s_conversion.png" "dd32efb84a78261597e363dfb0fea113c5d50810c457d41a86f76dfa49849923" "lazy" >}}
  </div>
</div>

<div class="caption">
  The conversion relationships used in the Python workflow (matching the lab handout). After de-embedding in the T-domain, we convert back to S-parameters for plotting.
</div>

---

## Data Processing Workflow {#data-processing-workflow}
### 1) Load Touchstone data {#1-load-touchstone-data}
- `Thru.s2p` (fixture + fixture)
- `lpf.s2p` (fixture + LPF + fixture)
- `hpf.s2p` (fixture + HPF + fixture)

> **Note (data hygiene):** some VNA exports may contain placeholder values for `S12`/`S22` if only forward terms were enabled during capture. In this dataset, the LPF + Thru files include placeholder reverse terms, so the processing step enforces a **reciprocal/symmetric** two-port model (`S12 = S21`, `S22 = S11`) before the T‑conversion.

### 2) 2x-thru de-embedding steps {#2-2x-thru-de-embedding-steps}
For each frequency point:

1. Convert `S_thru → T_thru`
2. Compute half‑fixture: `T_half = sqrtm(T_thru)`
3. Convert measured DUT network: `S_meas → T_meas`
4. De‑embed: `T_dut = inv(T_half) · T_meas · inv(T_half)`
5. Convert back: `T_dut → S_dut`

---

## Results — Low‑Pass Filter (LPF) {#results--lowpass-filter-lpf}
Key metrics extracted from the de‑embedded response:

- **Passband insertion loss (1–10 MHz, mean):** ~**−0.09 dB**
- **−3 dB cutoff frequency:** **~24.84 MHz**
- **Stopband attenuation at 60 MHz:** ~**−21.8 dB**

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/lpf_s21_raw_vs_deembedded.png" "663cd4a32b3191170fc4e1d36afcb4b188e96ee279ed5467b7e2cf3bb3da2f3e" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/lpf_s11_raw_vs_deembedded.png" "102932dff26a9c1e4b94deeee340e3bec8024cbec551901f73a8a028eb9acca7" "eager" >}}
  </div>
</div>

<div class="caption">
  LPF transmission (S21) and input reflection (S11) before and after 2x‑thru de‑embedding.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-7 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/lpf_s11_complex_plane.png" "fe5920dabf536a58b242e525b6639d94c31f8d292351e82234adb7d731bced0d" "lazy" >}}
  </div>
</div>

<div class="caption">
  Complex-plane view of S11 (unit circle reference). De‑embedding shifts the apparent reflection trajectory by removing the fixture contribution.
</div>

---

## Results — High‑Pass Filter (HPF) {#results--highpass-filter-hpf}
Within the **1–60 MHz** sweep, the HPF is still in its rising transition region (the board’s HPF corner is higher than this sweep), so a **−3 dB corner is not observed** in the captured data.

A practical summary from the measured sweep:

- **S21 @ 1 MHz:** ~**−93 dB** (deep attenuation)
- **S21 @ 60 MHz:** ~**−9.4 dB** (still attenuated)
- **S21 crosses −10 dB:** ~**58.4 MHz**

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/hpf_s21_raw_vs_deembedded.png" "774546dc2efecc5a2e5629dcce3489a9f8e5cb7306055995a8d8116d5707f7ca" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/hpf_s11_raw_vs_deembedded.png" "4b5ab1db1ecb8585c5db7ea77783fe0057297b7a952b7dc28c763ea872f14f73" "eager" >}}
  </div>
</div>

<div class="caption">
  HPF transmission (S21) and input reflection (S11) before and after 2x‑thru de‑embedding.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-7 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/hpf_s11_complex_plane.png" "b1c334157fa35cd0e8f26e0d29425480373d218f9117b4e49aad1edbda8c676d" "lazy" >}}
  </div>
</div>

---

## ADS Cross‑Check (Optional) {#ads-crosscheck-optional}
The same Touchstone files can be imported into ADS and de‑embedded using its built‑in **De_Embed2** block.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/ads_LPF_OST_S21.png" "c7c5db43e2745a94d8c83a32b7c01ff901d6ff2ca66ce542eb793a7264c921fb" "lazy" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-08/ads_De_Embedded_vs_Embed_1.png" "7d3e24d2adc787d02c8811ca15e8bbae91769c5fcdc705202dde0e68592f6051" "lazy" >}}
  </div>
</div>

<div class="caption">
  Example ADS outputs using the same measurement data.
</div>

---

## Reproducibility (Python) {#reproducibility-python}
The following snippet shows the core of the processing pipeline used to generate the plots on this page (Touchstone parsing omitted for brevity):

```python
import numpy as np
import scipy.linalg

# S is a complex 2x2 matrix at one frequency:
# S = [[S11, S12],
#      [S21, S22]]

def s_to_t(S):
    S11, S12, S21, S22 = S[0,0], S[0,1], S[1,0], S[1,1]
    det = S11*S22 - S12*S21
    T11 = -det/S21
    T12 =  S11/S21
    T21 = -S22/S21
    T22 =  1.0/S21
    return np.array([[T11, T12], [T21, T22]], dtype=complex)

def t_to_s(T):
    T11, T12, T21, T22 = T[0,0], T[0,1], T[1,0], T[1,1]
    S21 = 1.0/T22
    S11 = T12/T22
    S22 = -T21/T22
    S12 = (T11*T22 - T12*T21)/T22
    return np.array([[S11, S12], [S21, S22]], dtype=complex)

# 2x-thru de-embedding for one frequency point
T_thru = s_to_t(S_thru)
T_half = scipy.linalg.sqrtm(T_thru)
T_meas = s_to_t(S_measured)

T_dut  = np.linalg.inv(T_half) @ T_meas @ np.linalg.inv(T_half)
S_dut  = t_to_s(T_dut)
```

---

## Files {#files}
Measurement files used (Touchstone):

- `Open.s2p`, `short.s2p`, `Thru.s2p`
- `lpf.s2p`, `hpf.s2p`

Generated artifacts (this page):

- All plots and figures are stored under `assets/img/ee322/lab-08/`.

---

## References {#references}
- IEEE 370-2020: _Standard for Electrical Characterization of Printed Circuit Board and Related Interconnects at Frequencies up to 50 GHz_.
- Additional background papers on de-embedding and fixture removal are included in the lab’s source package.
