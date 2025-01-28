{
  "title": "Integrated Circuit Biasing Techniques",
  "url": "/projects/ee322_lab_02_ic_biasing_techniques/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "MOSFET-resistor bias vs. beta-multiplier bias using ALD1106/ALD1105 (LTSpice + breadboard). Focus: operating point accuracy and power-supply sensitivity.",
  "topics": [
    "ic biasing",
    "beta multiplier",
    "mosfet bias",
    "ald1105",
    "ald1106",
    "operating point",
    "supply sensitivity",
    "ltspice"
  ],
  "groups": [
    "coursework"
  ],
  "toc": true,
  "importance": "66",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Integrated Circuit Biasing Techniques",
  "date": "2025-01-28T11:15:37-05:00",
  "preview": "assets/img/ee322/lab-02/lab02_cover.png"
}

## Overview {#overview}
- **Course:** EE-322 — Electronics Lab II
- **Project:** Laboratory Portfolio Notebook Entry
- **Title:** Lab 02 -- Integrated Circuit Biasing Techniques
- **Author:** Steven Placzek
- **Date:** 2025-01-28 11:15:37-05:00
- **Tools:** LTspice • MATLAB • LaTeX

---

This page summarizes **Lab 02 (2025-01-28)** for **EE-322 - Electrical Engineering Lab II**.

**Topic:** Compare two IC biasing approaches:

1. **MOSFET-resistor bias** (simple, but typically supply-sensitive)
2. **Beta-multiplier bias** (feedback-based, typically more supply/process robust)



---

## Results snapshot {#results-snapshot}
All comparisons below are for a target bias of **~500 µA** at **$V\_{DD}=10\,\text{V}$**.

| Metric @ $V_{DD}=10\,\text{V}$ | Experiment 1 (MOSFET-R) | Experiment 2 (Beta multiplier) |
| ------------------------------ | ----------------------: | -----------------------------: |
| Tuned resistor (measured)      |               16.003 kΩ |                      1.0361 kΩ |
| Bias current (measured)        |              504.477 µA |                     506.814 µA |
| Bias current error vs sim      |                  +0.90% |                         +1.36% |

**Takeaway:** The **beta-multiplier** configuration exhibited stronger resistance to dynamic changes in **$V\_{DD}$** in the sweep/derivative analysis.

---

## Goals {#goals}
Bias networks establish a **repeatable operating point** (current/voltages) so analog stages behave predictably despite variations in **$V\_{DD}$**, device parameters, and temperature.

In this lab, both bias circuits were:

- **Simulated in LTSpice**
- **Built and measured** using the **ALD1106/ALD1105** MOSFET array
- Swept across **$V\_{DD}=0 \rightarrow 15\,\text{V}$** to evaluate **power-supply sensitivity**

---

## Hardware reference: ALD1106 / ALD1105 pinout {#hardware-reference-ald1106--ald1105-pinout}
<div class="row">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_ald110x_pinout.png" "fd19365651d938ffd6bf86b367a6286998f7e8d4a2bbbf4511c13b25cbf0988c" "eager" >}}
  </div>
</div>

<div class="caption">
  Pinout + internal device diagrams used throughout the lab setup.
</div>

---

## Experiment 1 — MOSFET-resistor bias characterization {#experiment-1--mosfet-resistor-bias-characterization}
### Circuit concept {#circuit-concept}
A diode-connected NMOS (gate tied to drain) with a resistor from **$V\_{DD}$ → drain/gate node** sets a bias current.

**Procedure summary**

- Set **$V\_{DD}=10\,\text{V}$**
- Replace the resistor with a **20 kΩ potentiometer**
- Tune $R$ until **$I_D \approx 500\,\mu\text{A}$**
- Record the **DC operating point**
- Sweep **$V\_{DD}=0 \rightarrow 15\,\text{V}$** and record $I_D(V_{DD})$

### Wiring + build {#wiring--build}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_exp1_wiring_diagram.png" "ee617d59cb9e58797f32d17dee2322300cca3a4291ac4ce9738f2ac3aaf89ec4" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_breadboard_setup_2.jpg" "44204c7577f6705eb78e46187fd6672257fb823705f7a333f8e5f9e72b80bb21" "eager" >}}
  </div>
</div>


{{< caption >}}
The potentiometer was tuned at <b>$V_{DD}=10\,\text{V}$</b> to achieve <b>$I_D \approx 500\,\mu\text{A}$</b>, then $V_{DD}$ was swept to observe sensitivity.
{{< /caption >}}


### Operating point summary (Simulated vs. Measured) {#operating-point-summary-simulated-vs-measured}
| Quantity  | Simulated | Measured | Units |
| --------- | --------: | -------: | ----- |
| $R$       |    16.200 |   16.003 | kΩ    |
| $V_{GS1}$ |     1.910 |    1.940 | V     |
| $V_{DS1}$ |     1.910 |    1.940 | V     |
| $V_{OV1}$ |     1.337 |    1.341 | V     |
| $I_{D1}$  |   499.999 |  504.477 | µA    |

**Notes**

- **Current target accuracy:** simulated vs. measured differs by ~**0.90%** ($\approx 4.48\,\mu\text{A}$).
- **Tuned resistor:** measured $R$ is ~**1.22%** lower than simulated.

### $V_{DD}$ sweep (measured vs simulated) {#v_dd-sweep-measured-vs-simulated}
<div class="row">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_exp1_measured_vs_sim.png" "6da78f522e67e6d7c68258a8618b10b7b251205551a8a316db43ec47bbd3c2c3" "eager" >}}
  </div>
</div>


{{< caption >}}
MOSFET-resistor bias shows a noticeable dependency of current on $V_{DD}$.
{{< /caption >}}


---

## Experiment 2 — Beta-multiplier bias characterization {#experiment-2--beta-multiplier-bias-characterization}
### Circuit concept {#circuit-concept-1}
A beta multiplier uses **device sizing + feedback** to create a self-biased reference current.

**Implementation details**

- Set **$V\_{DD}=10\,\text{V}$**
- Replace the resistor with a **5 kΩ potentiometer**
- Tune $R$ until **$I\_{D2} \approx 500\,\mu\text{A}$**
- Record DC operating point for multiple devices in the loop
- Sweep **$V\_{DD}=0 \rightarrow 15\,\text{V}$** and record currents

**Sizing ratio**

$Q_2$ was implemented as **4×** the width of $Q_1$ by wiring **four NMOS devices in parallel**.

### Wiring + build {#wiring--build-1}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_exp2_wiring_diagram.png" "0894a99333235fea641d3ad9a66d0887e67e44d08dc345a00aa36bd433b9e63d" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_breadboard_setup_1.jpg" "44204c7577f6705eb78e46187fd6672257fb823705f7a333f8e5f9e72b80bb21" "eager" >}}
  </div>
</div>

<div class="caption">
  Beta-multiplier wiring using the ALD1106/ALD1105 array (including parallel NMOS devices to realize the 4× width ratio).
</div>

### Operating point summary (Simulated vs. Measured) {#operating-point-summary-simulated-vs-measured-1}
| Quantity | Simulated | Measured | Units |
| ----------------- | --------: | -------: | ----- | ----- | --- |
| $R$ | 1.254 | 1.0361 | kΩ |
| $V_{GS1}$ | 1.980 | 1.985 | V |
| $V_{DS1}$ | 1.980 | 1.985 | V |
| $V_{OV1}$ | 1.407 | 1.370 | V |
| $I_{D1}$ | 552.000 | 506.814 | µA |
| $V_{GS2}$ | 1.350 | 1.496 | V |
| $V_{DS2}$ | 6.420 | 6.646 | V |
| $V_{OV2}$ | 0.644 | 0.685 | V |
| $I_{D2}$ | 500.000 | 506.814 | µA |
| $V_{SG3}$ | 2.960 | 2.861 | V |
| $V_{SD3}$ | 8.020 | 8.006 | V |
| {{< texspan "IHwgVlxfe09WM30gfCA=" >}} | 2.313 | 2.406 | V |
| $I_{D3}$ | 552.000 | 506.814 | µA |
| $V_{SG4}$ (row 1) | 2.960 | 2.862 | V |
| $V_{SG4}$ (row 2) | 2.960 | 2.882 | V |
| {{< texspan "IHwgVlxfe09WNH0gfCA=" >}} | 2.313 | 1.441 | V |
| $I_{D4}$ | 500.000 | 506.814 | µA |

Notes:

- The source table lists **$V\_{SG4}$ twice**; both rows are preserved here as recorded.
- At the bias point, the **current target** is still close: $I_{D2}$ is about **+1.36%** above 500 µA.

### $V_{DD}$ sweep (measured vs simulated) {#v_dd-sweep-measured-vs-simulated-1}
<div class="row">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_exp2_measured_vs_sim.png" "a1975ded0f3fac8b79f6faf5be74c9fa39f51adc2cc2350727cf649551cded7a" "eager" >}}
  </div>
</div>


{{< caption >}}
Beta-multiplier bias current tracks the target region more consistently across $V_{DD}$ compared with the simple MOSFET-resistor bias.
{{< /caption >}}


### Supply sensitivity visualization (derivative) {#supply-sensitivity-visualization-derivative}
<div class="row">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab-02/lab02_exp2_supply_sensitivity.png" "ef1ad8d62bfe46b05d803562e2b401a34977bdda3c08afd65129eecd61754a1e" "eager" >}}
  </div>
</div>


{{< caption >}}
The derivative curve illustrates how the simulated current's sensitivity to $V_{DD}$ changes across the sweep (qualitative stability indicator).
{{< /caption >}}


---

## Discussion: Which bias is more supply-robust? {#discussion-which-bias-is-more-supply-robust}
From the measured/simulated sweeps and the post-lab analysis, the **beta-multiplier configuration** is the more supply-robust option in this lab setup.

Why (conceptually):

- **Negative feedback** adjusts gate-source voltages to counter supply-driven current changes.
- A mirror/cascode-like structure can present a **higher small-signal impedance** at the bias node, reducing coupling from $V_{DD}$.

---
