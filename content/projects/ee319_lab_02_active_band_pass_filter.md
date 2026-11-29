{
  "title": "Active Band-Pass Filter Measurement and Analysis",
  "url": "/projects/ee319_lab_02_active_band_pass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Measurement + modeling of a 2nd-order active band-pass filter (LM741). Bode sweep (10 Hz–100 kHz), time-domain validation, and harmonic/spectrum analysis (MATLAB + LTspice + Digilent WaveForms).",
  "topics": [
    "active band-pass filter",
    "second-order filter",
    "lm741",
    "bode plot",
    "harmonic analysis",
    "ltspice",
    "analog discovery",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "6178927185569738",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Active Band-Pass Filter Measurement and Analysis",
  "date": "2024-10-01T00:11:30-04:00",
  "preview": "assets/img/ee319/lab-02/thumbnail.png"
}

## Overview {#overview}
**Course:** EE-319 Electronics Lab I (WNEU • Fall 2024)  
**Lab:** #02 — Measurements  
**Focus:** Active band-pass filter characterization (magnitude/phase, time-domain, and frequency spectrum)

This lab builds and characterizes a 2nd-order **active band-pass filter** using an **LM741** op-amp. The workflow:

1. Build the circuit and measure the **Bode response** from 10 Hz to 100 kHz.
2. Post-process the measured data in **MATLAB** (magnitude + phase).
3. Extract key band-pass parameters (mid-band gain, fL, f0, fH, BW, Q).
4. Validate behavior in the time domain at key frequencies.
5. Run **spectrum/harmonic** measurements for a 1.5 kHz test tone and square wave.

---

## Circuit {#circuit}
Component values used in the build:

- R1 = 1 kΩ
- R2 = 68 kΩ
- R3 = 22 kΩ
- C1 = 4.7 nF
- C2 = 47 nF
- Op-amp: LM741, powered at ±12 V

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/schematic_active_bpf.png" "3559281fd91c9cc5196cd84497918da1165acbbdcb6433b889ad57f6af3bde50" "eager" >}}
  </div>
</div>

<div class="caption">
  Active band-pass filter used for the lab.
</div>

A compact transfer-function form (idealized):

- Let G1 = 1/R1, G2 = 1/R2, G3 = 1/R3.
- Av(s) = - (G1*C1*s) / (C1*C2*s^2 + G2*(C1+C2)*s + G2\*(G1+G3))

---

## Bode sweep (10 Hz → 100 kHz) {#bode-sweep-10-hz--100-khz}


  
{{< figure "assets/img/ee319/lab-02/measured_bode_waveforms.png" "f671c9b41f0dc8cee62568f62f7af21ecf210e5abf1a00b6fb9f684f24e8b02b" "eager" >}}

  
{{< figure "assets/img/ee319/lab-02/bode_magnitude_measured_vs_calculated.png" "3312544f6468d233d301206806cdec22376bb120fdc8ad10344121805ec3bed3" "eager" >}}

  
{{< figure "assets/img/ee319/lab-02/bode_phase_measured_vs_calculated.png" "620e12a2ee3caea3c725fcce245acdf2d62639798c90029fd4859a24174b4f2f" "eager" >}}

  
{{< figure "assets/img/ee319/lab-02/bode_magnitude_key_frequencies.png" "080ad9c4428357562a804a687e8f34c1371bfcc6ff3668b9309a6259d5723fe2" "eager" >}}

  
{{< figure "assets/img/ee319/lab-02/bode_magnitude_matlab.jpg" "a39344b6d457e1cd90f5c6b0b18a38035cd7252a6c8916be7f6d1b28ea8339c0" "eager" >}}

  
{{< figure "assets/img/ee319/lab-02/bode_phase_matlab.jpg" "4c033356cb9414eb209d57d940456d00a2aa5747744094b728bf23bd736a0dbd" "eager" >}}




<div class="caption">
  Bode magnitude/phase across 10 Hz–100 kHz. The clean plots are regenerated directly from the WaveForms CSV export and compared to the ideal transfer function.
</div>

---

## Extracted band-pass parameters {#extracted-band-pass-parameters}
The table below summarizes the key filter metrics (calculated vs LTspice vs measured). For readability, fL/f0/fH are shown in kHz.

| Metric | Calculated | LTspice | Measured | Units | Calc vs LTspice (% diff) | Calc vs Measured (% diff) |
| ------- | ---------: | ------: | -------: | ------- | -----------------------: | ------------------------: | -------- | ------ |
| Av(mid) | -6.1818 | -6.1811 | -6.8075 | V/V | 0.0118% | 9.634% |
| | Av(mid) | | 15.8223 | 15.8213 | 16.6598 | dB | 0.00649% | 5.157% |
| fL | 1.0818 | 1.0802 | 1.0038 | kHz | 0.150% | 7.484% |
| f0 | 1.3278 | 1.3253 | 1.5000 | kHz | 0.186% | 12.18% |
| fH | 1.6296 | 1.6261 | 1.5409 | kHz | 0.215% | 5.594% |
| BW | 547.78 | 545.89 | 537.14 | Hz | 0.345% | 1.961% |
| Q | 2.4239 | 2.4278 | 2.2957 | — | 0.159% | 5.433% |

---

## Time-domain validation at key frequencies {#time-domain-validation-at-key-frequencies}
Measured v_i(t) and v_o(t) at fL, f0, and fH.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_fl.png" "f249b7c6d577f856fdd8d034a292b9bc3cfb13c624607732b56517e07efe612d" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_f0.png" "fdbc9b9d722fdfd76f834a6c4ee881d4abd8768b1f54a618b1dbbb77c9d34631" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_fh.png" "3b31a089a038e94370b8eaa287792b8ffde9f4ed2ea74201d6f6b496deea52e3" "eager" >}}
  </div>
</div>

<div class="caption">
  Output amplitude peaks near the band center and rolls off toward the -3 dB edges.
</div>

---

## Square-wave test at 1.5 kHz {#square-wave-test-at-15-khz}
A 1 V input square wave at 1.5 kHz is strongly band-limited by the filter, producing a waveform that resembles a sine with transient droop/rounding at each transition.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_square_1p5khz.png" "4e0dd9964e236a32b416015a8f157bcf1602e36d4953285aa3101a3bb5bd667e" "eager" >}}
  </div>
</div>

### Spectrum (input vs output) {#spectrum-input-vs-output}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/spectrum_vi.png" "e16ba67f0a44adcb619b2b5d464e5f6a620529ac5da55dd30c2c08ac4f0df484" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/spectrum_vo.png" "ba773d539aa6643480194d8262e3530d50d58a9d2f7b39c9ebada754208c18dd" "eager" >}}
  </div>
</div>

<div class="caption">
  The band-pass response emphasizes the fundamental and nearby odd harmonics while strongly suppressing components outside the passband.
</div>



{{< panel "Input (Vi)" >}}

| Harmonic | f   | Calc (dBV) | LTspice (dBV) | Measured (dBV) |
| -------: | --- | ---------: | ------------: | -------------: |
|        1 | fT  |     2.0982 |        2.0966 |         1.3860 |
|        2 | 2fT |  -313.0712 |      -67.9588 |       -63.6707 |
|        3 | 3fT |    -7.4442 |       -7.4445 |        -7.4166 |
|        4 | 4fT |  -313.0712 |      -67.9588 |       -65.4525 |
|        5 | 5fT |   -11.8812 |      -11.8794 |       -11.2048 |
|        6 | 6fT |  -313.0712 |      -67.9588 |       -60.6109 |
|        7 | 7fT |   -14.8038 |      -14.8033 |       -13.2164 |
|        8 | 8fT |  -313.0712 |      -67.9610 |       -68.7340 |
|        9 | 9fT |   -16.9866 |      -16.9849 |       -14.1555 |

{{< /panel >}}

{{< panel "Output (Vo)" >}}

| Harmonic | f   | Calc (dBV) | LTspice (dBV) | Measured (dBV) |
| -------: | --- | ---------: | ------------: | -------------: |
|        1 | fT  |    16.6128 |       16.5551 |        13.6300 |
|        2 | 2fT |  -310.3439 |      -67.5827 |       -54.6211 |
|        3 | 3fT |    -9.1994 |       -9.2110 |        -9.5560 |
|        4 | 4fT |  -317.6435 |      -73.3917 |       -59.0701 |
|        5 | 5fT |   -18.5360 |      -18.5771 |       -19.1350 |
|        6 | 6fT |  -321.3872 |      -79.2754 |       -76.6658 |
|        7 | 7fT |   -24.5053 |      -24.6480 |       -25.8916 |
|        8 | 8fT |  -323.9626 |      -79.4775 |       -64.8928 |
|        9 | 9fT |   -28.9217 |      -28.8643 |       -31.1326 |

{{< /panel >}}

{{< panel "Gain (Av)" >}}

| Harmonic | f   | Calc (dB) | LTspice (dB) | Measured (dB) |
| -------: | --- | --------: | -----------: | ------------: |
|        1 | fT  |   14.5146 |      14.4586 |       13.3551 |
|        2 | 2fT |    2.7273 |       0.3761 |        2.3803 |
|        3 | 3fT |   -1.7552 |      -1.7665 |       -1.7593 |
|        4 | 4fT |   -4.5723 |      -5.4329 |       -4.4253 |
|        5 | 5fT |   -6.6548 |      -6.6977 |       -6.4363 |
|        6 | 6fT |   -8.3160 |     -11.3166 |       -8.0471 |
|        7 | 7fT |   -9.7015 |      -9.8446 |       -9.3926 |
|        8 | 8fT |  -10.8914 |     -11.5165 |      -10.5499 |
|        9 | 9fT |  -11.9351 |     -11.8794 |      -11.5648 |

{{< /panel >}}



---

## LTspice (sanity-check simulation) {#ltspice-sanity-check-simulation}
LTspice was used as a simulation cross-check (AC + transient) against the bench measurements and MATLAB model.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/ltspice_schematic.jpg" "f770f3f013ce1c9a0d6cf25f0a406ff4f91ab2ab960b06d1677e074287f790b5" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/ltspice_bode.jpg" "9a3605394e7091cede58ebd3085cee3b9f9baa9d93e2d9ecece39b81c221bc21" "eager" >}}
  </div>
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/ltspice_transient_schematic.jpg" "de1c0f3cdfe823ec5f0274ddc95209f2047da881201fb69c270a2dde127e1f64" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/ltspice_transient_vi_vo.jpg" "47b291d5c7f9077dca8d3c3ba0118afa8ffd3b319a61dc6cd0952da3b59a786b" "eager" >}}
  </div>
</div>

---

## Appendix (extra captures) {#appendix-extra-captures}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_10hz.jpg" "af368dfcc847050509c44f7a849910d8b0cecfd2c3101aacd15c928a8a6b10f6" "lazy" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-02/scope_100khz.jpg" "cb05182fb04fcf1eba9e4bf0761cc0423ef5380d641eb733ed0ed0f314050ab9" "lazy" >}}
  </div>
</div>

---

## Reproducibility {#reproducibility}
If you want to reproduce the plots on your own machine:

- MATLAB script: `EE_319_Lab_02_Placzek_fT_1500_Hz.m`
- Measured WaveForms exports: `Measured Data/*.csv`
- LTspice schematics: `LTspice/*.asc` (+ `LM741_Model.txt`)
