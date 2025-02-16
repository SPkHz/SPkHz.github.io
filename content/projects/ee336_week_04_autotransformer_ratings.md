{
  "title": "Autotransformer Power Rating",
  "url": "/projects/ee336_week_04_autotransformer_ratings/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Isolation transformer to autotransformer conversion analysis (3:1 turns ratio • power rating comparison • step-up vs step-down configurations).",
  "topics": [
    "autotransformer",
    "power rating",
    "turns ratio",
    "step-up step-down",
    "apparent power",
    "transformer analysis"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "904225214604",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Autotransformer Power Rating",
  "preview": "assets/img/ee336/assignment-04/04_power_comparison.png"
}

This assignment analyzes how a **3:1 isolation transformer** rated at **10 kVA** can be rewired as an **autotransformer** to achieve higher power capacity. The key insight is that **two distinct autotransformer configurations exist**, and identifying the **maximum power rating** requires evaluating both.

**Author:** Steven Placzek  
**Course:** EE-336 — Electrical Energy Systems  
**Date:** 2025-02-16

---

## Problem Statement {#problem-statement}
Consider a two-winding transformer with turns ratio **N₁ = 3** and **N₂ = 1** (3:1 step-down), rated at **10 kVA** when used as an isolation transformer. Determine the **maximum power rating** when this transformer is rewired as an autotransformer.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-04/01_isolation_transformer.png" "eef3489c6d7e15510290ec0f63ea22ae60085cd6aa48517b0cfc557d05e38596" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Isolation Transformer:</b> Standard configuration with electrically isolated primary (N₁=3) and secondary (N₂=1) windings. Power rating S<sub>iso</sub> = 10 kVA.
</div>

---

## Fundamental Relationships {#fundamental-relationships}
For an ideal transformer operating as an **isolation transformer**:

$$
\frac{V_1}{V_2} = \frac{N_1}{N_2} = 3 \quad \Rightarrow \quad V_2 = \frac{V_1}{3}
$$

$$
\frac{I_1}{I_2} = \frac{N_2}{N_1} = \frac{1}{3} \quad \Rightarrow \quad I_2 = 3I_1
$$

The apparent power is constrained by the winding ratings:

$$
S_{\text{iso}} = V_1 I_1 = V_2 I_2 = 10 \text{ kVA}
$$

---

## Autotransformer Configurations {#autotransformer-configurations}
When windings are connected in series-additive configuration, an autotransformer is formed. **Two distinct configurations** are possible depending on which terminals serve as input/output.

### Configuration A — Step-Down (Input Across Full Winding) {#configuration-a--step-down-input-across-full-winding}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-04/02_autotransformer_config_a.png" "19b68c77516e84794fe6afd426fa5eb6935fdfa2ee8b31d7615eb08908c5efe2" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Configuration A:</b> Input applied across both windings (V<sub>H</sub> = V₁ + V₂), output tapped from N₂ only. This creates a <b>step-down</b> autotransformer.
</div>

**Voltage Analysis:**

$$
V_H = V_1 + V_2 = V_1 + \frac{V_1}{3} = \frac{4}{3}V_1
$$

$$
V_X = V_1
$$

**Power Calculation:**

The input current equals the primary current (series path):

$$
I_H = I_1 = \frac{10\text{ kVA}}{V_1}
$$

Therefore:

$$
S_A = V_H \cdot I_H = \frac{4}{3}V_1 \cdot \frac{10\text{ kVA}}{V_1} = \frac{40}{3} \text{ kVA} = 13.33 \text{ kVA}
$$

This represents a **+33.3%** increase over the isolation rating.

---

### Configuration B — Step-Up (Input Across N₂ Only) ✓ MAXIMUM {#configuration-b--step-up-input-across-n-only--maximum}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-04/03_autotransformer_config_b.png" "96840f6ecbaa78708151ea384c0dc63294d5eea219b85920b232e1177aebe56c" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Configuration B:</b> Input applied across N₂ only (V<sub>H</sub> = V₂), output taken across both windings. This creates a <b>step-up</b> autotransformer with <b>maximum power transfer</b>.
</div>

**Voltage Analysis:**

$$
V_H = V_2 = \frac{V_1}{3}
$$

$$
V_X = V_1 + V_2 = \frac{4}{3}V_1
$$

**Power Calculation:**

The key insight is that in this configuration, the input current is the **sum** of both winding currents:

$$
I_H = I_1 + I_2
$$

From the isolation transformer ratings:

$$
I_1 = \frac{10\text{ kVA}}{V_1}, \quad I_2 = \frac{10\text{ kVA}}{V_2} = \frac{10\text{ kVA}}{V_1/3} = \frac{30\text{ kVA}}{V_1}
$$

Therefore:

$$
I_H = \frac{10\text{ kVA}}{V_1} + \frac{30\text{ kVA}}{V_1} = \frac{40\text{ kVA}}{V_1}
$$

And the autotransformer power rating:

$$
S_B = V_H \cdot I_H = \frac{V_1}{3} \cdot \frac{40\text{ kVA}}{V_1} = \frac{40}{3} \cdot 3 \text{ kVA} = \boxed{40 \text{ kVA}}
$$

This represents a **+300%** increase over the isolation rating.

---

## General Formula {#general-formula}
The autotransformer power rating can be expressed as:

$$
S_{\text{auto}} = S_{\text{iso}} \times \frac{x + 1}{x}
$$

where $$x$$ is the **effective turns ratio** for the given configuration.

| Configuration | Turns Ratio x |    S<sub>auto</sub>    | Increase |
| :-----------: | :-----------: | :--------------------: | :------: |
| A (Step-Down) |   N₁/N₂ = 3   | 10 × (4/3) = 13.33 kVA |  +33.3%  |
|  B (Step-Up)  |  N₂/N₁ = 1/3  |  10 × (4/1) = 40 kVA   |  +300%   |

The formula shows that **smaller values of x yield larger power ratings**. For a step-up configuration where x < 1, the multiplier (x+1)/x becomes large.

---

## Results Summary {#results-summary}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-04/04_power_comparison.png" "69284e3f964e32b5d8c1759ba1d48ba9fbff10e14cf2b262101b3010818c6255" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Comparison:</b> The step-up autotransformer configuration (B) achieves the maximum power rating of <b>40 kVA</b>, a 4× improvement over the isolation transformer.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-04/05_autotransformer_principles.png" "63081dd219f2fb767903b69daffa30e2417b4f7564b63941fa6925a88d5bd110" "eager" >}}
  </div>
</div>

<div class="caption">
  <b>Key Principle:</b> Autotransformers achieve higher power ratings by utilizing <i>conduction</i> (direct electrical connection) in addition to <i>transformation</i> (magnetic coupling). The step-up configuration maximizes this benefit.
</div>

---

## Key Takeaways {#key-takeaways}
1. **Two configurations exist**: Any two-winding transformer can be rewired as either a step-up or step-down autotransformer.

2. **Maximum power occurs in step-up mode**: For a 3:1 isolation transformer, the step-up autotransformer achieves **40 kVA** (4× the isolation rating).

3. **The original submission error**: Finding only one configuration (13.33 kVA) missed the maximum power rating by not considering the step-up arrangement.

4. **Physical interpretation**: Autotransformers handle more power because part of the energy transfer occurs via direct electrical conduction rather than magnetic coupling, reducing the VA burden on the windings.

---

## Correction Notes {#correction-notes}
The original submission calculated **S = 13.33 kVA** using only Configuration A. The correct answer requires recognizing that **Configuration B yields the maximum** at **S = 40 kVA**.

> **Maximum Power Rating as Autotransformer: 40 kVA**
