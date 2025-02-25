{
  "title": "15 GHz HEMT Amplifier with IMN/OMN Synthesis and ADS/MATLAB Verification",
  "url": "/blog/2025/ee456-design-project-01/",
  "layout": "fullpage",
  "collection": "posts",
  "description": "",
  "topics": [
    "rf",
    "microwave",
    "amplifier",
    "hemts",
    "matching-networks",
    "s-parameters",
    "ads",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "",
  "inline": false,
  "featured": true,
  "old_heading": "",
  "nav_title": "15 GHz HEMT Amplifier with IMN/OMN Synthesis and ADS/MATLAB Verification",
  "date": "2025-02-25T09:24:33-05:00",
  "preview": "assets/img/ee456/design01/ADS_all_TRL_Simulation.png"
}

I’ve published **EE-456 Microwave Active Circuits — Design Project 01**: a **15 GHz single-stage amplifier** designed around the **MGF4941AL super–low-noise InGaAs HEMT** at **VDS = 2 V** and **IDS = 10 mA**.

The objective was **maximum transducer gain at 15 GHz** by selecting the **optimal source/load terminations** (ΓS, ΓL) from the device S-parameters, then synthesizing **TL-based input/output matching networks** and validating performance using **two independent toolchains**: **Keysight ADS** and **MATLAB Touchstone workflows**.

---

## Design flow (what was actually done) {#design-flow-what-was-actually-done}
- **Extract / target terminations at f0 = 15 GHz**
  - Selected ΓS and ΓL for maximum gain operation at the specified bias point
- **Synthesize matching networks**
  - Implemented **IMN + OMN** using **ideal transmission-line sections** (series lines + shunt stubs) plus DC blocks
- **Cross-verify in ADS and MATLAB**
  - ADS: simulated the complete matched amplifier across **14–16 GHz**
  - MATLAB: parsed exported Touchstone files and regenerated plots for direct overlay / consistency checks

---

## Representative results (14–16 GHz sweep) {#representative-results-1416-ghz-sweep}
Near **15 GHz**, the design exhibits a strong conjugate-match condition and produces near-maximum gain for the chosen device/bias point:

- **Peak gain (|S21|):** ~12.9 dB near 15 GHz
- **Input match:** deep |S11| notch near 15 GHz (well below −30 dB)
- **Output match:** deep |S22| notch near 15 GHz (well below −30 dB)
- **Reverse transmission:** |S12| in the mid −10s dB range near 15 GHz

The MATLAB/ADS overlays confirm the Touchstone workflow and the ideal-TL network implementation are consistent.

---

## What’s included in the repo {#whats-included-in-the-repo}
- ADS workspace (complete schematic + standalone IMN/OMN)
- MATLAB scripts for Touchstone parsing + plotting (macOS + Windows variants)
- Touchstone exports for IMN / OMN / full amplifier
- Comparison tables (Γ targets, VSWR, gain consistency)

---

## Notes / limitations {#notes--limitations}
This version intentionally uses **ideal transmission lines** to isolate **matching synthesis + verification**. A layout-ready revision would require physical line models (microstrip/CPW), substrate definition, loss/dispersion, discontinuities, and full stability/noise evaluation using the complete device model.
