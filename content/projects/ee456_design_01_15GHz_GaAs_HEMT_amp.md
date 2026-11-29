{
  "title": "15 GHz GaAs HEMT Amplifier Design",
  "url": "/projects/ee456_design_01_15GHz_GaAs_HEMT_amp/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "15 GHz GaAs HEMT amplifier (MGF4941AL) with TL-based input/output matching. MATLAB + Keysight ADS (ideal TRLs) verification.",
  "topics": [
    "15ghz amplifier",
    "gaas hemt",
    "mgf4941al",
    "input matching network",
    "output matching network",
    "s-parameter simulation",
    "keysight ads",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "6",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "15 GHz GaAs HEMT Amplifier Design",
  "preview": "assets/img/ee456/design01/All_Params_vs_Frequency_ADS_ALL_TRLs.png"
}

## Overview {#overview}
**Course:** EE-456 Microwave Active Circuits
**Project:** Design Project 01
**Author:** Steven Placzek
**Date:** 2025-02-25 9:00 AM
**Tools:** Keysight ADS + MATLAB (Touchstone workflows, Smith chart synthesis, S-parameter comparison)  
**Frequency sweep:** 14–16 GHz (centered at 15 GHz)

This project (completed for the EE-456/556: RF & Microwave Active Circuit Design course at Western New England University College of Engineering) designs a **15 GHz microwave amplifier** using the **MGF4941AL super–low-noise InGaAs HEMT**, biased at **V<sub>DS</sub> = 2 V** and **I<sub>DS</sub> = 10 mA**. The design goal was **maximum gain at 15 GHz** by synthesizing **input and output matching networks** using transmission-line sections, then validating performance with **S-parameter simulations** in both **MATLAB** and **Keysight ADS**.

---

## Design Strategy {#design-strategy}
### 1. Find the optimum source/load terminations (for max gain) {#1-find-the-optimum-sourceload-terminations-for-max-gain}
The amplifier is designed around the device S-parameters at 15 GHz, selecting the **target source and load reflection coefficients** (Γ<sub>S</sub>, Γ<sub>L</sub>) for maximum gain operation.

### 2. Synthesize IMN + OMN with transmission lines {#2-synthesize-imn--omn-with-transmission-lines}
Both the **Input Matching Network (IMN)** and **Output Matching Network (OMN)** are implemented using **ideal transmission-line (TRL/TLIN) models** (series lines + shunt stubs) and DC blocks to realize the target Γ<sub>S</sub> and Γ<sub>L</sub> at **f<sub>0</sub> = 15 GHz**.

### 3. Verify in two independent toolchains {#3-verify-in-two-independent-toolchains}
- **MATLAB:** compute/plot S-parameters and gain vs. frequency from Touchstone files
- **ADS:** simulate the matching networks and complete amplifier schematic (ideal TLs), then export Touchstone and compare directly to MATLAB

---

## Schematics (ADS) {#schematics-ads}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/ALL_TRLs_Schematic_ADS.png" "46134f820a7b995a48eb541c0b703423904121d90e62d434a666347ed81cf989" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/ADS_IMN_SCHEMATIC.png" "f71e9400f567b98dd2caa3efc62f8bec1f75db00c9681b8e2a9c8391070fc666" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/ADS_OMN_Schematic.png" "1758f4a1699c5e420e3a7a88afb4951a1e891a9f0ba3f75d03073f31bf67332a" "eager" >}}
  </div>
</div>

<div class="caption">
  ADS schematics for the complete amplifier and the standalone IMN/OMN. Simulations use ideal transmission-line models at <b>f<sub>0</sub> = 15 GHz</b>.
</div>

---

## Results: Matching + Gain (14–16 GHz) {#results-matching--gain-1416-ghz}
At 15 GHz, the design hits a strong conjugate-match condition and produces near-theoretical maximum transducer gain for the chosen device/bias point.

**Representative performance near 15 GHz (from the final simulations):**

- **Peak gain:** peak |S21| / gain = ~12.9 dB near 15 GHz
- **Input return loss:** deep notch near 15 GHz (|S11| well below −30 dB)
- **Output return loss:** deep notch near 15 GHz (|S22| well below −30 dB)
- **Reverse transmission:** |S12| around the mid −10s dB near 15 GHz

<div class="row justify-content-sm-center">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/ADS_all_TRL_Simulation.png" "b258141f96f53ac74979ef463dac26fa96acbab12b6f5021d7f991f19c7c0879" "eager" >}}
  </div>
  <div class="col-sm-4 mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/S21.png" "ada026c10d14326b4fd9a93fd8ce5d54e62b20e2f7526671c69b348af7c23824" "eager" >}}
  </div>
</div>

<div class="caption">
  Full-design ADS outputs (Smith + S-parameters) and a direct MATLAB-vs-ADS overlay for |S21|. The agreement confirms the Touchstone workflow and the ideal-TL implementation.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/S11.png" "fc22e17ac7f02058155e8bbf39bc4bcafc1127bafceef0795ab8cdfbefeb798c" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/S21.png" "d8529a6a2423550978a97e3d1137032a50f54cfebaa016996afc2555fe29c992" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design01/S22.png" "9a78a483c53655bfd29d698d4ca8a344ad4c61bf9d6bc78e962ca2acefabbc33" "eager" >}}
  </div>
</div>

<div class="caption">
  MATLAB and ADS comparisons for the key S-parameters, verifying that both toolchains predict essentially the same matching behavior and gain across 14–16 GHz.
</div>

---

## Repository Contents {#repository-contents}
- **ADS workspace** (schematics + ideal TL networks)
- **MATLAB scripts** (Touchstone parsing + plotting, design verification)
  - `Design_Project_1_Final_Draft_vMacOS.m`
  - `Design_Project_1_Final_Draft_vWindows.m`
- **Touchstone exports** (IMN / OMN / full amplifier)
  - `EE456_DsgnPrjct1_Placzek_ADS_Ideal_TRLs_IMN.s2p`
  - `EE456_DsgnPrjct1_Placzek_ADS_Ideal_TRLs_OMN.s2p`
  - `EE456_DsgnPrjct1_Placzek_ADS_Ideal_TRLs_All.s2p`
- **Comparison tables** (CSV/XLSX) used to summarize Γ targets, VSWR, and gain consistency

---

## Notes / Limitations {#notes--limitations}
This project intentionally uses **ideal transmission lines** (lossless, dispersion-free) to focus on **matching synthesis and verification**. A layout-ready version would require physical line models (microstrip/CPW), substrate definition, losses, discontinuities, and stability/noise analysis with the full device model.

---

## Download {#download}
- **Full report PDF:** [EE_456_Design_Project_01_Placzek_Presentation.pdf](</assets/pdf/ee456/design01/EE_456_Design_Project_01_Placzek_Presentation.pdf>)
