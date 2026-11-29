{
  "title": "FIR Filter-Bank for Hearing Aid Audio Response",
  "url": "/projects/ee302_design_01_fir_filterbank_for_hearing_aid/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Audiogram-driven FIR filter-bank audio equalizer (MATLAB • fir1/fir2 • linear-phase FIR).",
  "topics": [
    "fir filter bank",
    "hearing aid",
    "audiogram compensation",
    "linear-phase",
    "matlab",
    "fir1",
    "fir2",
    "equalization"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "9885046005",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "FIR Filter-Bank for Hearing Aid Audio Response",
  "preview": "assets/img/ee302/design01/design1/Audiogram__FilterBank_Response_Direct_Sum.png"
}

## Overview {#overview}
**Course:** EE-302 Introduction to Digital Signal Processing
**Project:** Design Project 01 - FIR Filter Bank for Hearing Aid Audio Response
**Team:** Steven Placzek, Bryam Garcia Yanza
**Date:** 2025-04-29

This project designs a **personalized "virtual hearing aid" audio equalizer** using **FIR filter-banks**. Given a user audiogram (hearing loss vs. frequency), the goal is to generate a composite FIR response that **adds frequency-dependent gain** to counteract the loss—ideally pulling the effective response back toward **0 dB** across the audible band of interest (0–10 kHz at **fs = 20 kHz**).

**Tools:** MATLAB (`fir1`, `fir2`, `freqz`, `pwelch`, `audioread`, `audiowrite`)

---

## Problem Setup: Audiogram → Compensation Target {#problem-setup-audiogram--compensation-target}
The audiogram is represented by key loss points (dB) and then smoothed using **PCHIP interpolation** with a small ±200 Hz padding around each point to avoid sharp transitions. Gains are mapped from loss in dB to linear amplitude via:

\[
G_{\text{linear}} = 10^{(\text{Loss}_{dB}/20)}
\]

| Frequency (Hz) | Loss (dB) |
| -------------: | --------: |
|              0 |         0 |
|           1250 |        20 |
|           2500 |        10 |
|           3750 |        30 |
|           5000 |        15 |
|           6250 |        45 |
|           7500 |         5 |
|           8750 |        70 |
|          10000 |        80 |

---

## Two Filter-Bank Architectures {#two-filter-bank-architectures}
### Design 1 — Band-Based FIR Filter-Bank (fir2, N = 300) {#design-1--band-based-fir-filter-bank-fir2-n--300}
A straightforward approach: **8 overlapping band filters** spanning 0–10 kHz. Each band is shaped using `fir2` (frequency-sampling method) with a custom amplitude “plateau/triangle” profile, then scaled by the corresponding audiogram gain. This tends to produce a **smoother overall correction**, at the cost of more filters.

### Design 2 — Center-Frequency Band-Pass FIR Filter-Bank (fir1, N = 51) {#design-2--center-frequency-band-pass-fir-filter-bank-fir1-n--51}
A more efficient approach: **5 Hamming-window band-pass filters** designed with `fir1`, centered near key audiogram regions. Bandwidths are chosen so that a single filter can cover multiple audiogram points where reasonable. This reduces computational load but can **approximate** (rather than explicitly hit) every point.

---

## Results (Frequency Response) {#results-frequency-response}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/design1/Audiogram_with_Bandwidth-Expanded_Key_Points.png" "fbc6bc38525e5192cb520de82c26b67e45e4626aaa3e509d8d6fc355d977ba77" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/design1/Individual_Filter_Responses_v2.png" "6b33789191466410ac4203915dae64d3baed7ab8b080bfb5db9ad3c273da9827" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/design1/Audiogram__FilterBank_Response_Direct_Sum.png" "def50b7fdbb869dce47a37be0166824fdf9a407b32dc6e798fe5c5386e33dd75" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Design 1:</b> The smoothed audiogram drives 8 overlapping FIR bands. The direct-sum plot verifies compensation by adding the filter-bank magnitude (dB) to the inverse audiogram; the target is a curve near <b>0 dB</b>.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design2/Individual_Band-Pass_Filters_Centered_at_Specific_Frequencies.png" "bc043d1fbbd72c78e806427249bab820406e9b576b1092b8eacc4bfe65787d7a" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design2/Combined_FilterBank_Response.png" "452967e7feb589c21b9924b3937711badf35e96ea5422ef88003aabe16cbaa57" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design2/Audiogram__FilterBank_Response_Design_2.png" "706709d7468268612c83b33fb8d64f5c4a68831134d0669ca3993f924fba2dfb" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Design 2:</b> Fewer filters (5 total) using <code>fir1</code> + Hamming window. The combined response still tracks the compensation target while reducing filter-bank complexity.
</div>

---

## Real Audio Processing (Time + Spectrum) {#real-audio-processing-time--spectrum}
To validate practical behavior, the composite FIR filter-bank was applied to real audio (speech/music/noise). Spectral comparisons use **Welch PSD** with a **Taylor window**.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/Fur_Spec.jpg" "78895a695ef32a5d63831c60d4ebf4ac50a9665bfb7de6fb4e2e0bb0fdd963aa" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/Beethoven_Spec.jpg" "93be5ff100a94d8fc1de218cff114592ee1482e7502a63f0f4194b7522ec1eb5" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee302/design01/Bensound_Spec.jpg" "e0eae91b3d09f2a00f8f84e78ca58c53633f5383826779a75f0316c81070fdd9" "eager" >}}
  </div>
</div>

<div class="caption">
  Filter-bank equalization shifts spectral energy upward in frequency regions associated with higher hearing-loss compensation targets.
</div>

---

## Reproducibility {#reproducibility}
- **Design 1 (fir2):** Appendix/Matlab/Design_1_Final.m
- **Design 2 (fir1):** Appendix/Matlab/Design_2_Final.m

---

## Notes {#notes}
This is a DSP design study and not a medical device. Real hearing aids must also address loudness growth, compression, feedback, latency constraints, and safety limits.
