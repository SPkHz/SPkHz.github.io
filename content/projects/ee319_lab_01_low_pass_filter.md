{
  "title": "Low-Pass Filter Measurement and Analysis",
  "url": "/projects/ee319_lab_01_low_pass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "First-order RC low-pass filter build + Bode measurement (10 Hz–100 kHz) with MATLAB/LTspice validation.",
  "topics": [
    "rc low-pass",
    "first-order filter",
    "bode magnitude",
    "phase response",
    "ltspice",
    "waveforms",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "64198247165515853",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Low-Pass Filter Measurement and Analysis",
  "date": "2024-09-04T00:00:00-04:00",
  "preview": "assets/img/ee319/lab-01/lpf/thumbnail.png"
}

## Overview {#overview}
**Course:** EE 319 — Electrical Engineering Lab I (Western New England University - College of Engineering)  
**Lab:** Lab #01 — Low-Pass Filter Measurements  
**Goal:** build a 1st-order low-pass filter and compare **calculated**, **LTspice simulated**, and **measured** frequency/time-domain behavior.

**Tools:** Digilent WaveForms (Bode + scope), MATLAB (post-processing/plots), LTspice (AC analysis)

---

## Circuit {#circuit}
The lab circuit is a simple RC low-pass with a resistive load:

- \(R_1 = 10\,\text{k}\Omega\)
- \(R_2 = 10\,\text{k}\Omega\)
- \(C_1 = 3.3\,\text{nF}\)

{{< figure "assets/img/ee319/lab-01/lpf/schematic.png" "82c9af9fec3341b428dd07bf6840253faff3268ac830bda25003683e5824e485" "eager" >}}

---

## Transfer function (calculated) {#transfer-function-calculated}
With \(Z_p = R_2 \parallel \frac{1}{j\omega C_1}\), the gain is

\[
H(j\omega) = \frac{V_o}{V_i} = \frac{Z_p}{R_1 + Z_p}
\]

Using \(Z_p = \frac{R_2}{1 + j\omega R_2 C_1}\):

\[
H(j\omega)=\frac{R_2}{R_1 + R_2 + j\omega R_1 R_2 C_1}
\]

For \(R_1 = R_2 = R\):

\[
H(j\omega)=\frac{\tfrac{1}{2}}{1 + j\omega\tfrac{RC_1}{2}}
\]

So the low-frequency gain is \(A_v(\text{LF}) = 0.5\) (\(-6.02\,\text{dB}\)), and the 3 dB frequency is

\[
f_H = \frac{1}{\pi R C_1}
\]

---

## Measurement setup {#measurement-setup}
- **Bode sweep:** 10 Hz → 100 kHz (log sweep)
- **Stimulus:** 1 V sine (WaveForms wavegen)
- **Acquisition:** WaveForms Network Analyzer (gain magnitude + phase)

{{< figure "assets/img/ee319/lab-01/lpf/bode-waveforms.png" "0d42e3b718a0942d6d4a3d3f80dc6a65f876e35a902fb53d2cdca07c42b4e7f3" "eager" >}}

---

## Results {#results}
### Frequency response overlays (calculated vs LTspice vs measured) {#frequency-response-overlays-calculated-vs-ltspice-vs-measured}
<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/lpf/bode-magnitude.jpg" "03a5abad8975f196af543fd50df70ce992f0e79706c15703a22593891768b393" "eager" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/lpf/bode-phase.jpg" "5f102e343140ffae090909a236c293e459bb172365dd67a7b0ccf378e55d9a7b" "eager" >}}
  </div>
</div>

<div class="caption">
  MATLAB overlays of the calculated transfer function, LTspice AC simulation, and the measured WaveForms Bode sweep.
</div>

### Key parameters {#key-parameters}
| Parameter          | Calculated |  LTspice | Measured | Units |
| ------------------ | ---------: | -------: | -------: | ----- |
| \(A_v(\text{LF})\) |   500.0000 | 500.0000 | 498.0422 | mV/V  |
| \(A_v(\text{LF})\) |    -6.0206 |  -6.0206 |  -6.0547 | dB    |
| \(f_H\)            |     9.6458 |   9.6458 |   9.4945 | kHz   |

**Measured vs calculated error:**

- \(A_v(\text{LF})\): 0.39% (mV/V)
- \(f_H\): 1.57%

---

## Time-domain snapshots {#time-domain-snapshots}
Scope captures show the expected behavior: near-constant attenuation \(\approx 0.5\) at low frequency, \(\approx -45^\circ\) around \(f_H\), and strong attenuation with phase approaching \(-90^\circ\) at high frequency.



  

    {{< figure "assets/img/ee319/lab-01/lpf/scope-10Hz.png" "a8cbd69687c807fbb0d67af2a09c1b51318c3f205dbb91ba00db6ac805c72f3a" "eager" >}}
  

  

    {{< figure "assets/img/ee319/lab-01/lpf/scope-fH.png" "15d161e000ff973d83bd65b77a14c31d31ff024b8f7f1f4a57a6ea52eafd0103" "eager" >}}
  

  

    {{< figure "assets/img/ee319/lab-01/lpf/scope-100kHz.png" "8980f6a20617633a4e955ed8fbc35716b8de32b8a3fbdbda8d31e5c7da95453d" "eager" >}}
  




---

## Notes {#notes}
- The **calculated** and **LTspice** curves match essentially perfectly (ideal components).
- The **measured** curve tracks the expected 1st-order response closely; the small shift in \(f_H\) is consistent with component tolerance + measurement non-idealities (source/output impedance, parasitics, etc.).
