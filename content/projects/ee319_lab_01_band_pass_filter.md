{
  "title": "Passive RC Band-Pass Filter Measurement and Analysis",
  "url": "/projects/ee319_lab_01_band_pass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Two-pole passive RC band-pass filter: analytic frequency response + LTspice AC sweep + Analog Discovery Studio measurements (MATLAB post-processing).",
  "topics": [
    "passive band-pass filter",
    "rc filter",
    "bode plot",
    "ltspice",
    "analog discovery",
    "matlab",
    "frequency response"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "58022536485320760",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Passive RC Band-Pass Filter Measurement and Analysis",
  "date": "2024-09-04T00:00:00",
  "preview": "assets/img/ee319/lab-01/bpf/thumbnail.png"
}

## Overview {#overview}
**Course:** EE-319 — Electronics Lab I
**Project/Assignment:** Laboratory 02
**Team:** Steven Placzek, Jeremy Burke  
**Tools:** MATLAB • LTspice • Analog Discovery Studio (WaveForms)

This lab analyzes a **passive RC band-pass filter** using three parallel methods:

1. **Closed-form frequency-domain analysis** (transfer function + Bode asymptotes)
2. **LTspice AC sweep** (SPICE validation)
3. **Hardware measurement** using a **Digilent Analog Discovery Studio**, with MATLAB used for post-processing and overlay plots.

---

## Circuit {#circuit}
The circuit is a **2-pole RC band-pass** formed by a **series coupling capacitor** (sets the low cutoff) and a **shunt capacitor** (sets the high cutoff), with source/load resistances providing the real parts.

| Component |  Value | Role                                    |
| --------: | -----: | --------------------------------------- |
|   \(R_1\) |  10 kΩ | Source series resistance                |
|   \(R_2\) |  10 kΩ | Load resistance (output across \(R_2\)) |
|   \(C_1\) | 3.3 nF | Shunt capacitor → high cutoff           |
|   \(C_2\) |  56 nF | Series capacitor → low cutoff           |

<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/ltspice_schematic.png" "f329c7fc6f0969c729d7d5c8077de9961ac477e49bcda91e03dcdfe16e7ef4af" "eager" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/protoboard_closeup.jpg" "bf9a6fb77e35e25e30830bba09ecd1b863660abf1ad6cf262c0a127de912b027" "eager" >}}
  </div>
</div>

<div class="caption">
  The lab compares theory, LTspice, and hardware measurements of the same passive network.
</div>

---

## Frequency-Domain Model {#frequency-domain-model}
### Midband gain (intuitive check) {#midband-gain-intuitive-check}
Between the two corner frequencies, \(C_2\) behaves approximately like a short and \(C_1\) behaves approximately like an open, so the circuit reduces to a simple divider:

$$
A_v(\text{mid}) \approx \frac{R_2}{R_1 + R_2}
$$

With \(R*1 = R_2\), the \_first-order intuition* is \(A_v(\text{mid})\approx 0.5\) (≈ −6.02 dB). The full network (exact nodal analysis) predicts a slightly smaller midband gain due to loading interaction between \(C_1\) and \(C_2\).

### Corner-frequency estimates {#corner-frequency-estimates}
A useful estimate for the band edges comes from the effective resistance each capacitor “sees” in its limiting regime:

$$
\begin{aligned}
 f_L &\approx \frac{1}{2\pi (R_1 + R_2) C_2} \\
 f_H &\approx \frac{1}{2\pi (R_1 \parallel R_2) C_1}
\end{aligned}
$$

From these, the center frequency and quality factor (using the standard narrow-to-moderate band approximations) are:

$$
\begin{aligned}
 f_0 &\approx \sqrt{f_L f_H} \\
 BW_f &\approx f_H - f_L \\
 Q &\approx \frac{f_0}{BW_f}
\end{aligned}
$$

---

## LTspice Simulation {#ltspice-simulation}
An AC sweep from **10 Hz → 100 kHz** validates the analytic response.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/ltspice_ac_sweep.png" "83f213eccdc66ecdccaee90573ca0d728ee6669ba3579a2e7a29271e255e3d3c" "eager" >}}
  </div>
</div>

---

## Hardware Measurement Setup {#hardware-measurement-setup}
The filter was built directly on the **Analog Discovery Studio protoboard** and characterized using the WaveForms instruments (scope + Bode tools).

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/protoboard_diagram.png" "550d3cbaf2d750e02571aa285e31635f6d02fbbad09dfe303435ae704895e61f" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/protoboard_layout.jpg" "bdd99a219ab1f9f839516f348a72d5d6199df742f6a015250dda1bfe1a32e2f2" "eager" >}}
  </div>
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/measured_bode.png" "4ab965a4b552e8e74b94bb51b48d920890cdbad9123608226ce433a6a71b6c72" "eager" >}}
  </div>
</div>

---

## Results {#results}
### Bode magnitude + phase overlays {#bode-magnitude--phase-overlays}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/bode_mag_calc_sim_meas.jpg" "93dfa437a528d860213535b747b167a7d82b704b7abe9cf88c839328b1171ced" "eager" >}}
  </div>
</div>

<div class="caption">
  Overlay comparison of the band-pass magnitude response. The measured trace tracks the predicted curve closely, with small shifts consistent with component tolerance and instrument loading.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/bode_mag_zoom.jpg" "64e45ecc95fc3149bddc7b3cc1f19619a34686842f12ea4810ae221f721c5c51" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/phase_unwrapped.jpg" "e79ba47ad6ea7ff3bba50188f13b15847f8d94cd503ad0cbe43f9dd0665cbfc0" "eager" >}}
  </div>
</div>

### Key numeric results {#key-numeric-results}
| Metric | Calculated | Simulated | Measured | Units |
| ------------------- | --------------: | --------: | -------: | ------- | ------- | --- |
| \(A_v(\text{mid})\) | 485.6895 | 485.6895 | 483.2372 | mV/V |
| {{< texspan "IHwgQV92KFx0ZXh0e21pZH0pIHwgXF97ZEJ9" >}} | −6.2728 | −6.2728 | −6.3168 | dB |
| \(f_L\) | 136.1683 | 136.1683 | 131.6514 | Hz |
| \(f_0\) | 1.1708 | 1.1708 | 1.0906 | kHz |
| \(f_H\) | 10.0661 | 10.0661 | 9.8537 | kHz |
| \(BW_f\) | 9.9210 | 9.9210 | 9.7221 | kHz |
| \(Q\) | 0.1179 | 0.1179 | 0.1122 | Hz/Hz |

**Notes:**

- Calculated vs simulated matched essentially identically.
- The maximum measured deviation was at \(f_0\) (≈ 7.09%), which is consistent with component tolerance and practical measurement non-idealities.

---

## Time-Domain Spot Checks {#time-domain-spot-checks}
Oscilloscope captures at representative frequencies show the expected behavior: strong attenuation at very low / very high frequency, with near-max output around \(f_0\).

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/scope_10Hz.png" "16df0d8b16bce7b490e778e42e5fc5aa9d62f2c688eae3d41c6b1e53565ef730" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/scope_fL_131_6514Hz.png" "b63804d4be3ab0e094de93d92ee9960b38fcbad8c6b6f589f7710c017a19c7ec" "eager" >}}
  </div>
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/scope_f0_1_0906kHz.png" "dc062c0f8e22e31ecb95e62c6f21d52c79b08eb6aae51667f36177e99aa9d2a6" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/scope_fH_9_8537kHz.png" "6831ee54407c8e5a5a36e55a7811b395a14426133d17e5b434961058fe42d3ca" "eager" >}}
  </div>
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/bpf/scope_100kHz.png" "eb78b14514f7486dc5762988023ce936e3e0beb163d85d57a791ce03860279ab" "eager" >}}
  </div>
</div>

---

## Downloads {#downloads}
- **Presentation PDF:** <a href="/assets/img/ee319/lab-01/bpf/files/EE319_Lab01_BPF_Presentation.pdf">EE319_Lab01_BPF_Presentation.pdf</a>
- **MATLAB script:** <a href="/assets/img/ee319/lab-01/bpf/files/EE_319_Lab_01_BPF_Placzek.m">EE_319_Lab_01_BPF_Placzek.m</a>
- **LTspice schematic:** <a href="/assets/img/ee319/lab-01/bpf/files/EE319_Lab01_BPF_Bode.asc">EE319_Lab01_BPF_Bode.asc</a>
- **Measured Bode data (CSV):** <a href="/assets/img/ee319/lab-01/bpf/files/EE319_Lab01_Measured_Bode.csv">EE319_Lab01_Measured_Bode.csv</a>
- **Results sheet (XLSX):** <a href="/assets/img/ee319/lab-01/bpf/files/EE319_Lab01_BPF_Results.xlsx">EE319_Lab01_BPF_Results.xlsx</a>
