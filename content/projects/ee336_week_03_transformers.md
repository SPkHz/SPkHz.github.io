{
  "title": "Delta-Y Transformer Analysis",
  "url": "/projects/ee336_week_03_transformers/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Three-phase transformer voltage analysis for Δ-Y configuration (Electrical Energy Systems • 480V line-to-line • Turns ratio derivation).",
  "topics": [
    "delta-wye transformer",
    "line-to-line voltage",
    "turns ratio",
    "three-phase",
    "phasor analysis",
    "power systems"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1213772857596",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Delta-Y Transformer Analysis",
  "preview": "assets/img/ee336/assignment-03/circuit_diagram.png"
}

This assignment analyzes a **three-phase Delta-Y (Δ-Y) transformer** to determine the secondary line-to-line voltage magnitude given the primary configuration and voltage.

**Course:** EE-336 – Electrical Energy Systems  
**Date:** 2025-01-31  
**Author:** Steven Placzek

---

## Problem Statement {#problem-statement}
Consider a three-phase transformer with the following configuration:

- **Primary:** Delta (Δ) connected at $$V_{LL} = 480V$$ line-to-line
- **Secondary:** Wye (Y) connected
- **Turns ratio:** $$N_1 \neq N_2$$

**Find:** The magnitude of the secondary line-to-line voltage $$|V_{L'L'}|$$.

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-03/circuit_diagram.png" "af3aa29d03ce59e801201d0d713cf43f23b6f2316fc0214277e76712021065e5" "eager" >}}
    </div>
</div>


{{< caption >}}
Three-phase Delta-Y transformer showing primary (Δ) and secondary (Y) windings with turns $N_1$ and $N_2$ respectively.
{{< /caption >}}


---

## Solution Approach {#solution-approach}
The solution requires understanding the voltage relationships in both delta and wye configurations, combined with the ideal transformer turns ratio.

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-03/solution_flowchart.png" "58daaa916adb321c32615f100057ae44d5289bcebf6a8cb52ca6b3e098bd28c9" "eager" >}}
    </div>
</div>

<div class="caption">
    Step-by-step solution methodology with key three-phase transformer relationships.
</div>

### Step 1: Identify the Configuration {#step-1-identify-the-configuration}
|   Side    | Connection |      Voltage Relationship       |       Current Relationship        |
| :-------: | :--------: | :-----------------------------: | :-------------------------------: |
|  Primary  | Delta (Δ)  |     $$V_{LL} = V_{phase}$$      | $$I_{line} = \sqrt{3} I_{phase}$$ |
| Secondary |  Wye (Y)   | $$V_{LL} = \sqrt{3} V_{phase}$$ |     $$I_{line} = I_{phase}$$      |

### Step 2: Primary Side Analysis (Delta) {#step-2-primary-side-analysis-delta}
For a **delta-connected** winding, the phase voltage equals the line-to-line voltage:

$$
V_{phase,1} = V_{LL,1} = 480V
$$

This is because each winding in a delta configuration is connected directly across two line terminals.

### Step 3: Apply Transformer Turns Ratio {#step-3-apply-transformer-turns-ratio}
The ideal transformer voltage relationship is:

$$
\frac{V_{phase,2}}{V_{phase,1}} = \frac{N_2}{N_1}
$$

Therefore, the secondary phase voltage is:

$$
V_{phase,2} = \frac{N_2}{N_1} \cdot V_{phase,1} = \frac{N_2}{N_1} \cdot 480V
$$

### Step 4: Secondary Side Analysis (Wye) {#step-4-secondary-side-analysis-wye}
For a **wye-connected** winding, the line-to-line voltage is $$\sqrt{3}$$ times the phase voltage:

$$
V_{LL,2} = \sqrt{3} \cdot V_{phase,2}
$$

Substituting the expression from Step 3:

$$
|V_{L'L'}| = \sqrt{3} \cdot \frac{N_2}{N_1} \cdot 480V
$$

---

## Final Answer {#final-answer}
$$
\boxed{|V_{L'L'}| = 480\sqrt{3}\frac{N_2}{N_1} \text{ Volts}}
$$

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-03/voltage_relationships.png" "7047b31d3f77beab4fe72ff6cb603725a1988d828f0c07b9e429a8e575766ac9" "eager" >}}
    </div>
</div>

<div class="caption">
    Visual representation of voltage transformation through the Delta-Y configuration.
</div>

---

## Phasor Analysis {#phasor-analysis}
The phasor diagrams below illustrate the voltage relationships on both the primary and secondary sides of the transformer.

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-03/phasor_diagram.png" "e571c7d8db84e8494544fc689b7590ddd21d44669b64172407f75ce962f8acfb" "eager" >}}
    </div>
</div>

<div class="caption">
    <b>Left:</b> Primary (Delta) voltages where phase voltage equals line voltage. <b>Right:</b> Secondary (Wye) voltages showing phase (L-N) and line (L-L) voltage phasors with the √3 magnitude relationship.
</div>

### Key Observations from Phasor Analysis {#key-observations-from-phasor-analysis}
**Primary (Delta):**

- All three phase voltages ($$V_{ab}$$, $$V_{bc}$$, $$V_{ca}$$) have magnitude 480V
- Phase voltages are displaced by 120° from each other
- In delta: $$|V_{LL}| = |V_{phase}| = 480V$$

**Secondary (Wye):**

- Phase voltages ($$V_{a'n}$$, $$V_{b'n}$$, $$V_{c'n}$$) are measured line-to-neutral
- Line voltages ($$V_{a'b'}$$, $$V_{b'c'}$$, $$V_{c'a'}$$) are $$\sqrt{3}$$ times larger
- Line voltages lead their corresponding phase voltages by 30°

---

## Summary of Three-Phase Relationships {#summary-of-three-phase-relationships}
| Configuration |    Line Voltage     | Phase Voltage |    Line Current     | Phase Current |
| :-----------: | :-----------------: | :-----------: | :-----------------: | :-----------: |
| **Delta (Δ)** |       $$V_L$$       |    $$V_L$$    | $$\sqrt{3} I_{ph}$$ |  $$I_{ph}$$   |
|  **Wye (Y)**  | $$\sqrt{3} V_{ph}$$ |  $$V_{ph}$$   |       $$I_L$$       |    $$I_L$$    |

For a **Δ-Y transformer** with turns ratio $$a = N_1/N_2$$:

$$
\frac{V_{LL,secondary}}{V_{LL,primary}} = \frac{\sqrt{3}}{a} = \sqrt{3} \cdot \frac{N_2}{N_1}
$$

---

## Notes {#notes}
- This analysis assumes an **ideal transformer** (no losses, infinite permeability core, no leakage flux).
- The $$\sqrt{3}$$ factor arises from the geometric relationship between phase and line quantities in three-phase systems.
- Delta-Y transformers are commonly used in power distribution to step down transmission voltages and provide a neutral point for single-phase loads.
