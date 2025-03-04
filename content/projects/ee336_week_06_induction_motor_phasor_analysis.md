{
  "title": "Induction Motor Phasor Analysis",
  "url": "/projects/ee336_week_06_induction_motor_phasor_analysis/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Phasor diagram analysis of induction motor equivalent circuit at multiple operating points (MATLAB • Python • Complex Impedance Analysis).",
  "topics": [
    "induction motor",
    "phasor analysis",
    "equivalent circuit",
    "slip",
    "torque",
    "matlab",
    "complex impedance"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "97253416240",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Induction Motor Phasor Analysis",
  "preview": "assets/img/ee336/assignment-06/phasor_all_points.png"
}

This assignment analyzes an **induction motor per-phase equivalent circuit** by computing and visualizing **phasor diagrams** for stator voltage ($\bar{V}_s$), air-gap voltage ($\bar{V}_r$), and load voltage ($\bar{V}_L$) at four different operating points on the motor's speed-torque characteristic curve.

**Author:** Steven Placzek  
**Course:** EE-336 Electrical Energy Systems  
**Date:** March 4, 2025  
**Tools:** MATLAB, Python (`numpy`, `matplotlib`)

---

## Problem Statement {#problem-statement}
Given an induction motor with the following **per-phase equivalent circuit parameters**:

| Parameter             | Symbol | Value | Description        |
| :-------------------- | :----: | ----: | :----------------- |
| Stator Resistance     | $R_s$  | 0.5 Ω | Winding resistance |
| Stator Reactance      | $X_s$  | 1.0 Ω | Leakage reactance  |
| Magnetizing Reactance | $X_m$  |  25 Ω | Core magnetization |
| Rotor Resistance      | $R_r$  | 0.6 Ω | Referred to stator |
| Rotor Reactance       | $X_r$  | 1.2 Ω | Referred to stator |
| Stator Voltage        | $V_s$  | 220 V | Phase voltage      |

<div class="row justify-content-sm-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/equivalent_circuit.png" "bfe8651aead8d0ee8a556fcb7ca525eb8be0490e79ada1cc7b27b7ed988049df" "eager" >}}
    </div>
</div>


{{< caption >}}
Per-phase equivalent circuit of the induction motor with stator impedance ($R_s + jX_s$), magnetizing branch ($jX_m$), and rotor branch ($R_r/s + jX_r$).
{{< /caption >}}


---

## Operating Points on Speed-Torque Curve {#operating-points-on-speed-torque-curve}
The speed-torque curve defines four operating points with different **slip values** ($s$):

| Operating Point | Slip ($s$) | Operating Condition                 |
| :-------------: | :--------: | :---------------------------------- |
|      **A**      |    0.80    | Near stall (high slip, low speed)   |
|      **B**      |    0.15    | Loaded operation                    |
|      **C**      |    0.05    | Light load                          |
|      **D**      |    0.01    | Near no-load (low slip, high speed) |

<div class="row justify-content-sm-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/speed_torque_curve.png" "8618fed60ea7e2e147d70acea3cbc9c3ab5a6f0d40851307e91c3467179aa19b" "eager" >}}
    </div>
</div>

<div class="caption">
    Induction motor speed-torque curve showing operating points A (stall region), B (peak torque), C (normal operation), and D (no-load).
</div>

---

## Circuit Analysis Method {#circuit-analysis-method}
The equivalent circuit is solved using **complex impedance analysis**. For each slip value $s$:

$$
Z_r = \frac{R_r}{s} + jX_r \quad \text{(rotor branch impedance)}
$$

$$
Z_{\text{parallel}} = \frac{jX_m \cdot Z_r}{jX_m + Z_r} \quad \text{(magnetizing || rotor)}
$$

$$
Z_{\text{total}} = (R_s + jX_s) + Z_{\text{parallel}}
$$

The **stator current** and **voltages** are then:

$$
\bar{I}_s = \frac{\bar{V}_s}{Z_{\text{total}}}, \quad
\bar{V}_r = \bar{I}_s \cdot Z_{\text{parallel}}, \quad
\bar{V}_L = \bar{I}_r \cdot \frac{R_r}{s}
$$

---

## Part 1: Phasor Diagrams for Each Operating Point {#part-1-phasor-diagrams-for-each-operating-point}
<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/phasor_op_A.png" "2485d15111e0465c47d3a89982ae5c656e2e8c726daf53ee0e7a15b7b239d1f7" "eager" >}}
    </div>
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/phasor_op_B.png" "486173ceabd64a5d7bc634f56fc82b6d5c65b4e4db877c169d0abf4c35b6ab22" "eager" >}}
    </div>
</div>


{{< caption >}}
<b>Left:</b> Operating Point A (high slip) — large stator current with significant phase lag; $V_L$ is small due to high rotor current. <b>Right:</b> Operating Point B (loaded) — moderate current with balanced voltage distribution.
{{< /caption >}}


<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/phasor_op_C.png" "4f1f2de1ab49ee15b428720f83374e2efa2699e4c7f8fd3228604f6183fddfe8" "eager" >}}
    </div>
    <div class="col-sm mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/phasor_op_D.png" "57061887c1da361113ccc02410b3421154782c9c44b533cc721e34ec900a401c" "eager" >}}
    </div>
</div>


{{< caption >}}
<b>Left:</b> Operating Point C (light load) — smaller current, voltages converging toward $V_s$. <b>Right:</b> Operating Point D (no-load) — minimum current, $V_r \approx V_L \approx V_s$.
{{< /caption >}}


### Combined Phasor Diagram {#combined-phasor-diagram}
<div class="row justify-content-sm-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/phasor_all_points.png" "5b979b1a7ffe636fe2b3d3b69b8f198bef2afbc3a03f265d503a073503ce5e47" "eager" >}}
    </div>
</div>

<div class="caption">
    Overlay of all four operating points showing the progression of phasor magnitudes and angles as slip decreases from stall (A) to no-load (D).
</div>

---

## Part 2: Stator Current Magnitude Analysis {#part-2-stator-current-magnitude-analysis}
**Question:** Which operating point has the largest stator current magnitude $\|I_s\|$?

**Answer: Operating Point A** (slip = 0.80) has the **largest stator current** at **89.20 A**.

### Physical Interpretation {#physical-interpretation}
At **high slip** (low rotor speed), the effective rotor impedance $R_r/s$ becomes **small**, causing:

$$
\text{As } s \uparrow \implies \frac{R_r}{s} \downarrow \implies Z_{\text{total}} \downarrow \implies |I_s| \uparrow
$$

This explains why **inrush current at startup** (when $s = 1$) can be 5-8× the rated full-load current.

### Numerical Results {#numerical-results}
| Operating Point | Slip | {{< texspan "XHxJX3NcfA==" >}} (A) | {{< texspan "XHxWX3JcfA==" >}} (V) | {{< texspan "XHxWX0xcfA==" >}} (V) | $\angle I_s$ (°) |
| :-------------: | :--: | :-----------: | :-----------: | :-----------: | :--------------: |
|      **A**      | 0.80 |   **89.20**   |    120.39     |     63.81     |      -61.36      |
|        B        | 0.15 |     45.19     |    178.00     |    170.50     |      -33.52      |
|        C        | 0.05 |     19.27     |    201.64     |    200.64     |      -33.39      |
|        D        | 0.01 |     9.15      |    209.79     |    209.75     |      -67.36      |

<div class="row justify-content-sm-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-06/stator_current_comparison.png" "8f6acd68e58e55d1ae4726cb7bdeb5ab5065ad2476d2a3da517c5bb74b2ca585" "eager" >}}
    </div>
</div>

<div class="caption">
    Bar chart comparing stator current magnitudes across operating points. The inverse relationship between slip and rotor impedance causes current to increase dramatically at high slip values.
</div>

---

## Key Observations {#key-observations}
1. **Voltage Behavior:** As slip decreases (motor speeds up), $V_r$ and $V_L$ approach $V_s$ in both magnitude and phase angle.

2. **Current Behavior:** Stator current is **maximum at high slip** (near stall) and **minimum at no-load** — this is why motor protection circuits monitor startup current.

3. **Phase Angle:** The stator current lags the voltage significantly at both high and low slip, but for different reasons:
   - High slip: Large reactive current through rotor inductance
   - Low slip: Magnetizing current dominates (mostly reactive)

4. **No-Load Condition (Point D):** When $s \approx 0$, the rotor branch opens ($R_r/s \to \infty$), so $I_s$ becomes primarily the **magnetizing current** through $X_m$.

---

## MATLAB Implementation {#matlab-implementation}
```matlab
% Motor parameters
Rs = 0.5; Xs = 1.0; Rr = 0.6; Xr = 1.2; Xm = 25;
Vs = 220;
Vs_complex = complex(Vs, 0);

% Operating point slips
slips = [0.8, 0.15, 0.05, 0.01];

for i = 1:length(slips)
    s = slips(i);
    Rr_s = Rr/s;
    Zr = complex(Rr_s, Xr);
    Zm = complex(0, Xm);
    Zs = complex(Rs, Xs);

    Z_parallel = (Zm * Zr) / (Zm + Zr);
    Ztotal = Zs + Z_parallel;

    Is_complex(i) = Vs_complex / Ztotal;
    Vr_complex(i) = Is_complex(i) * Z_parallel;

    % Current through rotor branch
    Ir = Vr_complex(i) / Zr;
    VL_complex(i) = Ir * complex(Rr_s, 0);
end
```

---

## Notes {#notes}
- The **per-phase equivalent circuit** assumes balanced three-phase operation with all core losses neglected.
- Real motors exhibit additional effects: saturation, skin effect, and mechanical losses.
- The slip values chosen represent typical points on a NEMA Design B motor characteristic.
