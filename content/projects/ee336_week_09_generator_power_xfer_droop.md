{
  "title": "Power Transfer & Frequency Droop Analysis",
  "url": "/projects/ee336_week_09_generator_power_xfer_droop/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Generator power transfer calculation via transformer and frequency droop characteristic analysis for parallel generators (Per-unit analysis • Power-angle relationship • Droop control).",
  "topics": [
    "power transfer",
    "frequency droop",
    "per-unit system",
    "power-angle equation",
    "parallel generators",
    "power systems"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "16581919891",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Power Transfer & Frequency Droop Analysis",
  "preview": "assets/img/ee336/assignment-09/problem1_power_angle.png"
}

This assignment analyzes **real power transfer** from a generator to the grid through a transformer using **per-unit analysis**, and examines **frequency droop characteristics** for parallel generator operation.

**Author:** Steven Placzek  
**Course:** EE-336 — Electrical Energy Systems  
**Date:** March 25, 2025

---

## Problem 1: Generator Power Transfer via Transformer {#problem-1-generator-power-transfer-via-transformer}
### Problem Statement {#problem-statement}
Consider a generator connected to the transmission system via a transformer:

| Parameter               |     Value |
| :---------------------- | --------: |
| Generator base voltage  |     23 kV |
| Transformer reactance   | 5% (p.u.) |
| Transformer turns ratio |       1:5 |
| System base power       |   200 MVA |

**Question:** How much real power does the generator transfer to the grid when its voltage is **22.5 kV** and **leads** the grid voltage by **5 degrees**?

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/problem1_circuit.png" "d2ff27d8870f5a8722c2a54ed8fc85dcfcdce7f185c6e9fd5ff533e1d866c23c" "eager" >}}
  </div>
</div>

<div class="caption">
  Single-line diagram of the generator connected to the infinite bus (grid) via a step-up transformer.
</div>

---

### Solution {#solution}
#### Step 1: Establish Base Values {#step-1-establish-base-values}
The transformer has a 1:5 turns ratio, which sets up two voltage zones:

$$
V_{base,1} = 23 \text{ kV} \quad \text{(generator side)}
$$

$$
V_{base,2} = 23 \times 5 = 115 \text{ kV} \quad \text{(grid side)}
$$

$$
S_{base} = 200 \text{ MVA}
$$

#### Step 2: Convert to Per-Unit Values {#step-2-convert-to-per-unit-values}
**Generator voltage:**

$$
\tilde{V}_{gen} = \frac{22.5}{23} \angle 5° = 0.9783 \angle 5° \text{ p.u.}
$$

**Grid voltage** (given as 112.5 kV on the HV side):

$$
\tilde{V}_{grid} = \frac{112.5}{115} \angle 0° = 0.9783 \angle 0° \text{ p.u.}
$$

**Transformer reactance:**

$$
X_{g1} = 0.05 \text{ p.u.}
$$

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/problem1_pu_circuit.png" "0bcbf60bb8c98f5ef4ab463ab1158c0854269d69a4793cbc1ba5404900634287" "eager" >}}
  </div>
</div>

<div class="caption">
  Per-unit equivalent circuit for power transfer analysis. The transformer is represented by its series reactance.
</div>

#### Step 3: Apply Power Transfer Formula {#step-3-apply-power-transfer-formula}
For a lossless transmission element, real power transfer is given by:

$$
P = \frac{V_{gen} \cdot V_{grid}}{X} \sin(\delta)
$$

where $\delta = 5°$ is the power angle (phase difference between generator and grid voltages).

Substituting values:

$$
P_{pu} = \frac{0.9783 \times 0.9783}{0.05} \sin(5°)
$$

$$
P_{pu} = \frac{0.9571}{0.05} \times 0.0872 = 19.14 \times 0.0872 = 1.668 \text{ p.u.}
$$

#### Step 4: Convert to Physical Units {#step-4-convert-to-physical-units}
$$
\boxed{P = 1.668 \times 200 \text{ MVA} = 333.6 \text{ MW} \approx 334 \text{ MW}}
$$

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/problem1_power_angle.png" "9976263626ed374e0a013f0e2ffb5ed700bec8c3c22fbbe69f2a56cd2e8a0472" "eager" >}}
  </div>
</div>

<div class="caption">
  Power-angle (P-δ) curve showing the operating point at δ = 5°. The sinusoidal relationship governs steady-state power transfer between synchronous machines.
</div>

---

## Problem 2: Frequency Droop Characteristics {#problem-2-frequency-droop-characteristics}
### Problem Statement {#problem-statement-1}
Consider the following frequency droop characteristics for two generators with the **same no-load frequency** $f_{NL}$:

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/problem2_droop.png" "10461a5219ddc9bc5d841d8312524e28e7206769de97f058b8e19d8a6adc444f" "eager" >}}
  </div>
</div>

<div class="caption">
  Frequency droop characteristics for generators A and B. Generator A has a shallower slope (2% droop), while Generator B has a steeper slope (4% droop).
</div>

**Questions:**

1. Which generator is **more heavily loaded** compared to its rating?
2. When $f_{grid}$ changes, which generator has a **larger change in load** compared to its rating?

---

### Solution {#solution-1}
#### Droop Control Fundamentals {#droop-control-fundamentals}
The frequency droop characteristic relates generator frequency to power output:

$$
f = f_{NL} - R \cdot P
$$

where $R$ is the droop coefficient (slope). **Droop percentage** is defined as:

$$
\text{Droop \%} = \frac{f_{NL} - f_{FL}}{f_{NL}} \times 100\%
$$

where $f_{FL}$ is the frequency at full load.

#### Analysis of the Droop Curves {#analysis-of-the-droop-curves}
From the characteristic curves at grid frequency $f_{grid}$:

| Generator | Droop          | Loading at $f_{grid}$ |
| :-------- | :------------- | --------------------: |
| A         | 2% (shallower) |                  ~50% |
| B         | 4% (steeper)   |                  ~25% |

#### Answer 1: More Heavily Loaded Generator {#answer-1-more-heavily-loaded-generator}
$$
\boxed{\textbf{Generator A}}
$$

**Reasoning:** At the operating frequency $f_{grid}$, Generator A intersects at approximately **50% of its rated capacity**, while Generator B operates at only **25%**. Therefore, A is more heavily loaded relative to its rating.

#### Answer 2: Larger Load Change with Frequency {#answer-2-larger-load-change-with-frequency}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/problem2_frequency_change.png" "455d421c5350c6c5d3c2a4c1d4351f31edc857d9c1abacbbc8a224bf60bce1e7" "eager" >}}
  </div>
</div>

<div class="caption">
  When grid frequency drops from f₁ to f₂, Generator A experiences a larger percentage change in power output due to its shallower droop slope.
</div>

$$
\boxed{\textbf{Generator A}}
$$

**Reasoning:** A shallower droop slope means that for the same frequency deviation $\Delta f$, the generator experiences a **larger change in power output** (as a percentage of rating):

$$
\Delta P = \frac{\Delta f}{R}
$$

Since $R_A < R_B$ (shallower slope = smaller droop coefficient), we have:

$$
\Delta P_A > \Delta P_B
$$

Generator A is **more responsive** to frequency changes, making it pick up (or shed) a larger share of load during transients.

---

## Key Concepts Summary {#key-concepts-summary}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-09/solution_summary.png" "c502f1f37bc177685684fc43625fc78d4cc5df30623d81fd74081baa714d5e19" "eager" >}}
  </div>
</div>

### Power Transfer (Problem 1) {#power-transfer-problem-1}
- Per-unit analysis simplifies calculations across transformer voltage zones
- Power transfer follows $P = \frac{V_1 V_2}{X} \sin(\delta)$
- Small angles: $\sin(\delta) \approx \delta$ provides good approximation

### Droop Control (Problem 2) {#droop-control-problem-2}
- **Less droop (shallower slope):** More responsive, larger load share changes
- **More droop (steeper slope):** Less responsive, more stable load sharing
- Droop control enables **automatic load sharing** among parallel generators

---

## Notes {#notes}
This analysis assumes ideal conditions (lossless transformer, infinite bus). In practice, transformer resistance, line impedance, and generator dynamics introduce additional considerations for power system stability analysis.
