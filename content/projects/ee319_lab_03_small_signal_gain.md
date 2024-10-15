{
  "title": "Utilizing Bode Plots to Determine Small-Signal Gain",
  "url": "/projects/ee319_lab_03_small_signal_gain/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Calculated vs LTspice vs Analog Discovery measurements for a diode-biased LM741 amplifier (mid-band gain, cutoff frequencies, and small-signal limits).",
  "topics": [
    "small-signal gain",
    "diode-biased amplifier",
    "lm741",
    "bode plot",
    "cutoff frequency",
    "ltspice",
    "analog discovery",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "5395968192889915",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Utilizing Bode Plots to Determine Small-Signal Gain",
  "date": "2024-10-15T00:11:30-04:00",
  "preview": "assets/img/ee319/lab-03/midband-gain.png"
}

## Overview {#overview}
This lab characterizes the frequency response of a diode-biased op-amp amplifier and compares results across three workflows:

- **Calculated:** small-signal (hand) analysis
- **Simulated:** LTspice AC analysis
- **Measured:** Digilent Analog Discovery (Bode tool + scope/FFT)

The primary deliverables were the **mid-band gain**, the **low/high cutoff frequencies** (_f_<sub>L</sub>, _f_<sub>H</sub>), and a **small-signal verification** showing where the diode network begins to introduce nonlinearity.

### Key results at a glance {#key-results-at-a-glance}
- **Mid-band gain** (V/V): calculated **-3.8391**, simulated **-3.8563**, measured **-4.2132**
- **Mid-band gain** (dB): calculated **11.6845 dB**, simulated **11.7235 dB**, measured **12.4923 dB**
- **Cutoffs (measured):** _f_<sub>L</sub> ≈ **5.43 Hz**, _f_<sub>H</sub> ≈ **89.46 kHz**

---

## Mid-band gain response {#mid-band-gain-response}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/midband-gain.png" "e0e512bb066eba33524197369a227831c844d35c8c61df25a6fe1cb2cd67f15d" "eager" >}}
  </div>
</div>

<div class="caption">
  Bode magnitude showing the mid-band gain plateau and the measured/simulated cutoff markers.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/midband-gain-zoom.png" "80ab418ee8a713f2d63ce8418645904940f2f90fdd701b51f7162957d99378fa" "lazy" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/phase-response.png" "89f5aec673d008300e0f8bdc4d2c1ed3da82194d45a4d977621ff1339a128d64" "lazy" >}}
  </div>
</div>

<div class="caption">
  Left: zoomed magnitude response around the passband. Right: phase response across frequency.
</div>

---

## Circuit under test {#circuit-under-test}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/ltspice-schematic.png" "f770f3f013ce1c9a0d6cf25f0a406ff4f91ab2ab960b06d1677e074287f790b5" "lazy" >}}
  </div>
</div>

<div class="caption">
  LTspice schematic used for AC analysis (LM741 model), including coupling capacitors and a diode bias network.
</div>

**Nominal component values (from schematic):**

- _R_<sub>sig</sub> = 330 Ω
- _R_<sub>D</sub> = 20 kΩ
- _R_<sub>1</sub> = 1 kΩ
- _R_<sub>2</sub> = 10 kΩ
- _C_<sub>B1</sub> = 100 µF
- _C_<sub>B2</sub> = 100 µF
- Diodes: 1N914 (×3)
- Op-amp: LM741, supplies ±12 V

---

## Simulation vs measurement workflow {#simulation-vs-measurement-workflow}
### LTspice AC analysis {#ltspice-ac-analysis}
<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/ltspice-bode-plot.png" "12e0c344c673823c297fd55299230de6a885660c0e554de3d8c971e9c45024ef" "lazy" >}}
  </div>
</div>

<div class="caption">
  LTspice AC sweep (1 Hz to 1 MHz) used to extract mid-band gain and cutoff frequencies.
</div>

### Analog Discovery measurement {#analog-discovery-measurement}
<div class="row justify-content-sm-center">
  <div class="col-sm-5 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/analog-discovery-small-signal-note.png" "0e1bec9af53e07310fa75b92ee380be4d82d51cbb3bfbd96bfce125d954d5f7c" "lazy" >}}
  </div>
  <div class="col-sm-7 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/measured-bode-plot.png" "f1f1fca79c580a4c008171cc24e93299f2de30868aa080feec0133c8621f0552" "lazy" >}}
  </div>
</div>

<div class="caption">
  Input amplitude selection (100 mV) and measured Bode magnitude/phase (1 Hz to 1 MHz).
</div>

---

## Results summary {#results-summary}
### Gain and bandwidth metrics {#gain-and-bandwidth-metrics}
| Metric                                               | Calculated | Simulated (LTspice) | Measured (AD) | Units |
| ---------------------------------------------------- | ---------: | ------------------: | ------------: | ----- |
| Mid-band gain, _G_<sub>v(mid)</sub>                  |    -3.8391 |             -3.8563 |       -4.2132 | V/V   |
| Mid-band gain, \|_G_<sub>v(mid)</sub>\|              |    11.6845 |             11.7235 |       12.4923 | dB    |
| Low cutoff, _f_<sub>L</sub>                          |          — |              3.5456 |        5.4261 | Hz    |
| Reference mid-band test frequency, _f_<sub>x</sub>   |          — |            599.5625 |      872.8567 | Hz    |
| High cutoff, _f_<sub>H</sub>                         |          — |            106.0952 |       89.4605 | kHz   |
| Bandwidth, BW<sub>f</sub>                            |          — |            106.0917 |       89.4551 | kHz   |
| Quality factor, _Q_ = _f_<sub>x</sub>/BW<sub>f</sub> |          — |              0.0057 |        0.0098 | Hz/Hz |

> **Note on units:** Some source tables label _f_<sub>x</sub> as “kHz”; the values (≈600–873) are treated as **Hz** (consistent with the bandwidth and _Q_ values).

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/results-summary.png" "990191511a1748260a8500bc1a648a7523cb739cd5cd1b40c4885c08afe438db" "lazy" >}}
  </div>
</div>

<div class="caption">
  Slide summary table (included as an image for parity with the original report).
</div>

### Percent differences (gain only) {#percent-differences-gain-only}
For comparisons, percent difference was computed using the symmetric “average denominator” form:

\[
\%\,\mathrm{diff} = \frac{|a-b|}{\tfrac{|a|+|b|}{2}} \times 100\%
\]

| Comparison              | Metric                        |   Diff |  % diff |
| ----------------------- | ----------------------------- | -----: | ------: |
| Calculated vs Simulated | _G_<sub>v(mid)</sub> (V/V)    | 0.0172 | 0.4470% |
| Calculated vs Simulated | \|_G_<sub>v(mid)</sub>\| (dB) | 0.0390 | 0.3332% |
| Calculated vs Measured  | _G_<sub>v(mid)</sub> (V/V)    | 0.3741 | 9.2918% |
| Calculated vs Measured  | \|_G_<sub>v(mid)</sub>\| (dB) | 0.8078 | 6.6824% |

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/excel-percent-differences.png" "2589cd9a5a61627187eee10352d1fa105992e95eeca1f79caefbbf6d80d94c9a" "lazy" >}}
  </div>
</div>

<div class="caption">
  Excel sheet used to compute differences and percent differences.
</div>

---

## Small-signal verification {#small-signal-verification}
Because the circuit includes diodes, the small-signal model is only valid within a region where the diodes stay near their operating point.

A mid-band reference frequency was selected at **f**<sub>x</sub> = **872.8567 Hz** using a **100 mV** input, then the gain was re-measured for frequency multiples/divisions of **f**<sub>x</sub>.

<div class="row justify-content-sm-center">
  <div class="col-sm-12 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/small-signal-gain-table.png" "4f7701fc62bdc5d37900f629f0323f4487880884373bfa0d0753c4aad0560b71" "lazy" >}}
  </div>
</div>

<div class="caption">
  Gain extracted from measured scope amplitudes across multiples of f\_x, with color-coded regions indicating where the system begins leaving the small-signal regime.
</div>

### Example scope/FFT captures {#example-scopefft-captures}
<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/scope-fx-872hz.png" "40e8f861dd41ba6fade1cbe8f1a5cd2bc0e14e8180cf9b5bc5545171ce452e7a" "lazy" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/spectrum-fx-872hz.png" "55e65309ace1f8198ae978b729289e0b0b99c3115b2b10bd2797a811aa9e9992" "lazy" >}}
  </div>
</div>

<div class="caption">
  f\_x = 872.8567 Hz: sinusoidal waveforms and a spectrum dominated by the fundamental.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/scope-1-32fx-27hz.png" "bf5ea0d9e14126c39049650139b55ea8e4861b4f729c3cdbab11e1eceeadb43a" "lazy" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/spectrum-1-32fx-27hz.png" "d31d21155946aac4b60675795b85431ed2b21336db5113d0d8518f9da935cccc" "lazy" >}}
  </div>
</div>

<div class="caption">
  (1/32)f\_x = 27.2768 Hz: gain begins drifting as the circuit approaches the edge of the small-signal region.
</div>

<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/scope-64fx-56khz.png" "3e3f3a5dd35e80ad62eb7998d925cc0320a688b8222ec5df22468e2eaa1b8861" "lazy" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-03/spectrum-64fx-56khz.png" "84c7bddf74e4843319b9530b48a800c43532ac9505bca982e8d778ebb0e70185" "lazy" >}}
  </div>
</div>

<div class="caption">
  64f\_x = 55.8628 kHz: gain drop is consistent with approaching the high-frequency roll-off.
</div>

---
