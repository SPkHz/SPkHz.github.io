{
  "title": "Using Chebyshev Polynomials for the Synthesis of Impedance-Matching Networks",
  "url": "/projects/ee456_design_03_10_ghz_to_20_ghz_chebyshev_synthesis/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Wideband 10–20 GHz pHEMT amplifier using Chebyshev (insertion-loss) matching synthesis. 7-element IMN/OMN, MATLAB + ADS verification.",
  "topics": [
    "chebyshev matching",
    "10-20ghz",
    "wideband amplifier",
    "insertion-loss method",
    "phemt",
    "s-parameter synthesis",
    "keysight ads",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "7323114428",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Using Chebyshev Polynomials for the Synthesis of Impedance-Matching Networks",
  "preview": "assets/img/ee456/design03/ADS_Schematic_of_Design.png"
}

## Overview {#overview}
**Course:** EE-456 Microwave Active Circuits
**Project:** Design Project 03
**Author:** Steven Placzek
**Date:** 2025-04-16 9:03 AM
**Tools:** Keysight ADS + MATLAB (Touchstone workflows, Smith chart synthesis, S-parameter comparison)  
**Frequency sweep:** 10–20 GHz (centered at 15 GHz)

This project (EE-456: RF & mm-Wave Active Circuits) implements **wideband matching-network synthesis** using **Chebyshev-polynomial (insertion-loss) methods** to design a **10–20 GHz amplifier** around the **NEC NE321000 ultra-low-noise pseudomorphic pHEMT**, biased at **VDS = 2 V** and **IDS = 10 mA**.

The core requirement was a **flat-ish wideband response**: an amplifier gain of approximately **8.15 dB ± 0.17 dB** across **10–20 GHz**, achieved by synthesizing:

- a **7-element input matching network (IMN)** over **9–20 GHz** with a **sloped response (~6 dB/octave)** and **0.1 dB Chebyshev ripple**
- a **7-element output matching network (OMN)** over **9–20 GHz** with a **non-sloped response** and **0.1 dB ripple**

Both **MATLAB** and **Keysight ADS** were used as independent toolchains. Final MATLAB vs ADS comparisons match extremely closely (reported as <0.0001% difference for the compared metrics in the final summary slide).

---

## Design Objective and Final Network (at a glance) {#design-objective-and-final-network-at-a-glance}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Design_Objective.png" "859ecd338e2e3de08a1027466f9e243834bdb69bfa320bab995f4a473d6f8505" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Design_and_Simulation_Results_Table.png" "c0480f37a1d87d65ede7d172414db201f809364fc13800a9f54e1a4010a10410" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/ADS_Schematic_of_Design.png" "d39f62ddadef1e6879e58f31419b7fa04cb80f7d16283c93b62ae34a01585c93" "eager" >}}
  </div>
</div>

<div class="caption">
  Objective, final element values, and the ADS implementation. Both IMN and OMN use <b>7 reactive elements</b> synthesized from Chebyshev insertion-loss constraints.
</div>

---

## Method: Chebyshev Insertion-Loss Synthesis (What I actually did) {#method-chebyshev-insertion-loss-synthesis-what-i-actually-did}
1. **Set band edges and ripple constraints** (9–20 GHz networks supporting 10–20 GHz amplifier target band).
2. Build the **Chebyshev insertion-loss polynomial** \(IL(s)\) (order determined by element count; 7 elements → 3rd-order Chebyshev form).
3. Solve for the **reflection / impedance functions** and extract elements sequentially (series/shunt L and C ladder synthesis).
4. Apply **impedance scaling + transformer-equivalent steps** to land in a practical **50 Ω environment** while keeping the target response intact.
5. Cascade: **IMN → NE321000 (Touchstone) → OMN**, then compute full **S-parameter response vs frequency**.
6. Rebuild the same network in **ADS**, export Touchstone, and overlay results against MATLAB.

---

## Key Responses (MATLAB + ADS verification) {#key-responses-matlab--ads-verification}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Matlab_S21_Matching_Network.png" "9c75441ae14f64c94e95bb30cb11446a4e1a65d3378b51ee8414b1752e02c0d4" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Matlab_S22_Matching_Network.png" "1a830deb0855da54a456d50b4107f2bb916e47d6c5dff9ab3bbc18aae7647e1e" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Matlab_vs_ADS_Overlay.png" "0c0167dea7771fcc49a78b0ae4ef35a4c49554b1d0f5113e59206872d9315848" "eager" >}}
  </div>
</div>

<div class="caption">
  Wideband response shaping and cross-tool verification. The ADS overlay is used as an independent sanity check on the MATLAB synthesis + ABCD→S implementation.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Noise_Figure_ADS_vs_MATLAB.png" "7023366fde9ad18a9335edae8f7d60ceeb22b6abf43c737bdb136b259bd2b4fb" "eager" >}}
  </div>
  <div class="col-sm-4 mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design03/Simulation_Comparison_Summary.png" "acb44c08ea8998345ff3286b05179183d57532aee60ae4c45d9b8abe26b37138" "eager" >}}
  </div>
</div>

<div class="caption">
  Noise figure was also evaluated and compared across tools. Final summary notes that the design met the required specs and that MATLAB/ADS results agree extremely closely.
</div>

---

## Repository Contents {#repository-contents}
- **MATLAB synthesis + verification**
  - Chebyshev/insertion-loss functions, Z-function, element extraction, ABCD/S-parameter plumbing
  - Full cascade simulation: IMN → NE321000 → OMN
- **GPU-accelerated MATLAB variants**
  - Faster sweeps / search loops for synthesis and validation runs
- **Touchstone**
  - `NE321000.s2p` device file
  - exported network / full-chain `.s2p` used for ADS↔MATLAB overlays
- **ADS project artifacts**
  - Schematic implementation + simulation plots (exported for comparison)
