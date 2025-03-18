{
  "title": "Frequency Response Analysis of a Common-Source Amplifier with Feedback",
  "url": "/projects/ee322_lab_05_frequency_response_of_common_source_amplifier_with_feedback/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Measured Bode magnitude/phase, −3 dB bandwidth, and gain-bandwidth product for a drain-to-gate feedback common-source MOSFET amplifier (ALD1105).",
  "topics": [
    "common-source amplifier",
    "drain-to-gate feedback",
    "bode magnitude",
    "-3db bandwidth",
    "gain-bandwidth product",
    "ald1105",
    "ltspice",
    "bench measurement"
  ],
  "groups": [
    "coursework"
  ],
  "toc": true,
  "importance": "60397079021",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Frequency Response Analysis of a Common-Source Amplifier with Feedback",
  "date": "2025-03-18T00:11:30-04:00",
  "preview": "assets/img/ee322/lab-05/cover.png"
}

## Overview {#overview}
- **Course:** EE-322 — Electronics Lab II
- **Project:** Laboratory Portfolio Notebook Entry
- **Title:** Lab 05 -- Frequency Response Analysis of a Common-Source Amplifier with Feedback
- **Author:** Steven Placzek
- **Date:** 2025-03-18
- **Tools:** Bench measurement (oscilloscope + function generator) • LTspice • Python

---

## Objectives {#objectives}
1. Modify the common-source amplifier (from Lab 04) by adding **drain-to-gate negative feedback**.
2. Adjust the bias network so the circuit operates at the specified DC current (handout target: **$I\_{Total}=1\,\mathrm{mA}$**).
3. Measure the amplifier’s frequency response and extract:
   - midband gain $|G_v(\mathrm{mid})|$
   - cutoff frequencies $f_L$, $f_H$
   - bandwidth $BW$
   - gain-bandwidth product $GBP$

---

## Circuit {#circuit}
<div class="row">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-05/circuit_schematic.png" "7289bd1d7d0826b8e397001c986588d21185276e08cf9bb0e257f49070db5ca4" "eager" >}}
  </div>
  <div class="col-sm-4 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-05/ald1105_pinout.png" "2e805681d6a3c80c50c703025de88df7aea0e42bb61d97ebd8590375696a8b54" "eager" >}}
  </div>
</div>

<div class="caption">
  The feedback resistor <code>R<sub>F</sub></code> returns a portion of the output voltage to the MOSFET gate node, implementing negative feedback.
</div>

### Key parameters {#key-parameters}
| Parameter           |         Value |
| ------------------- | ------------: |
| $V_{DD}$            |          10 V |
| $R_F$               |        330 kΩ |
| $R_{sig}$           |        100 kΩ |
| $R$ (potentiometer) |         25 kΩ |
| $R_L$ (probe)       |         10 MΩ |
| $C_B$               |      0.022 µF |
| $C_1$               |         10 pF |
| $C_2$               |        3.3 pF |
| $C_3$ (probe)       | 22 pF + 15 pF |
| $C_4$               |        3.3 pF |
| $C_5$               |         22 pF |

---

## Measurement workflow {#measurement-workflow}
### DC operating point {#dc-operating-point}
Per the handout, the potentiometer was adjusted to set the total current to approximately **1 mA**, then node voltages/currents were recorded.

### AC / frequency-response measurement {#ac--frequency-response-measurement}
- Instrument method: oscilloscope frequency-response / Bode function (input on **C1**, output on **C2**).
- Sweep range (exported dataset): **10 Hz → 1 MHz**.
- Input amplitude in the exported dataset: **100 mVpp**.

---

## Data processing {#data-processing}
### Phase correction {#phase-correction}
The oscilloscope export reports phase in a **0° to 360°** format. For standard Bode interpretation of an inverting amplifier (phase near **−180°** in the midband), the plotted phase was shifted by **−360°**:

$$
\phi_{plot}(f)=\phi_{export}(f)-360^\circ
$$

### −3 dB cutoffs {#3-db-cutoffs}
- Midband gain $|G_v(\mathrm{mid})|$ was computed as the **average gain from 1 kHz to 10 kHz**.
- The −3 dB cutoff frequencies were found by interpolating the gain crossings of:

$$
G_{dB}(f)=G_{dB}(\mathrm{mid})-3\,\mathrm{dB}
$$

---

## Results {#results}
### Measured magnitude and phase {#measured-magnitude-and-phase}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-05/bode_gain_phase_measured.png" "07d1f5330c8c180680a9db28f22bd1a5a5261e438b3b4d7559a52653d14495ac" "eager" >}}
  </div>
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-05/bode_gain_measured.png" "f8d5db57029dc356aef394ba150f1c339874129d48c18bf59862e479293aeec3" "lazy" >}}
  </div>
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-05/bode_phase_measured.png" "f4a57364ff71912f4d8cd5ce7974a17b2cc296f604286fb014836b5c1cd7625b" "lazy" >}}
  </div>
</div>

### Extracted metrics (measured) {#extracted-metrics-measured}
| Quantity | Measured value |
| ---------------- | ----------------: | --------- | -------- |
| {{< texspan "IHwgR192KFxtYXRocm17bWlkfSkgfCA=" >}} (V/V) | 3.05 V/V |
| {{< texspan "IHwgR192KFxtYXRocm17bWlkfSkgfCA=" >}} (dB) | 9.67 dB |
| $f_L$ | 79.8 Hz |
| $f_H$ | 71.8 kHz |
| $BW = f_H - f_L$ | 71.7 kHz |
| {{< texspan "R0JQID0gfCBHX3YoXG1hdGhybXttaWR9KSB8IFxjZG90IEJX" >}} | 218 kHz |

---

## Discussion {#discussion}
### Feedback-set gain (ideal expectation) {#feedback-set-gain-ideal-expectation}
With drain-to-gate feedback and a large gate impedance, the closed-loop midband gain is approximately set by the resistor ratio:

$$
|G_v| \approx \frac{R_F}{R_{sig}}
$$

Using $R_F = 330\,\mathrm{k\Omega}$ and $R_{sig}=100\,\mathrm{k\Omega}$:

$$
|G_v|_{ideal} = 3.3\;\mathrm{V/V} \;\Rightarrow\; 20\log_{10}(3.3)=10.37\,\mathrm{dB}
$$

The measured midband gain (9.67 dB) is slightly lower than this ideal estimate, which is consistent with:

- finite open-loop gain of the MOSFET stage,
- device variation and bias-point sensitivity,
- loading and parasitic capacitances (including the probe model capacitance in the handout).

### Bandwidth and phase behavior {#bandwidth-and-phase-behavior}
- The response is effectively **band-pass** over the sweep range: low-frequency rise (coupling/bypass caps), midband plateau, and high-frequency roll-off.
- The midband phase is near **−180°**, consistent with an **inverting** common-source stage.

---

## Files {#files}
All figures and supporting files are intended to live under:

- `assets/img/ee322/lab-05/`

Included in the provided asset pack:

- Plots (generated from the exported CSV):
  - `bode_gain_measured.png`
  - `bode_phase_measured.png`
  - `bode_gain_phase_measured.png`
- Circuit / device figures:
  - `circuit_schematic.png`
  - `ald1105_pinout.png`
- Raw data:
  - `data/Lab_05_Bode_Phase.CSV`
  - `data/Lab_05_WFM02.CSV`
  - `data/LAB5IM01.CSV`
- PDFs:
  - `docs/EE322_Lab_5.pdf` (handout)
  - `docs/EE322_Lab_5_with_Bode.pdf` (notebook copy with plots)

---

## Reproducibility notes {#reproducibility-notes}
If re-processing the Bode export in Python, the main steps are:

1. Load the CSV.
2. Compute midband gain from a flat region (here: 1–10 kHz).
3. Interpolate the −3 dB crossings for $f_L$ and $f_H$.
4. Shift phase by −360° (or unwrap) if the instrument exports phase in 0–360°.

<details>
  <summary><b>Minimal Python snippet</b> (click to expand)</summary>

```python
import pandas as pd
import numpy as np

df = pd.read_csv("Lab_05_Bode_Phase.CSV")
f = df["Frequency in Hz"].to_numpy()
g_db = df["Gain in dB"].to_numpy()
phase = df["Phase in °"].to_numpy() - 360  # phase correction

# midband (example): average 1 kHz to 10 kHz
mid_mask = (f >= 1e3) & (f <= 1e4)
mid_db = g_db[mid_mask].mean()
lvl = mid_db - 3

# find -3 dB crossings and linearly interpolate
idx_l = np.where(g_db >= lvl)[0][0]
fl = np.interp(lvl, [g_db[idx_l-1], g_db[idx_l]], [f[idx_l-1], f[idx_l]])

idx_r = np.where(g_db >= lvl)[0][-1]
fh = np.interp(lvl, [g_db[idx_r], g_db[idx_r+1]], [f[idx_r], f[idx_r+1]])

bw = fh - fl
mid_vv = 10**(mid_db/20)
gbp = mid_vv * bw
```

</details>
