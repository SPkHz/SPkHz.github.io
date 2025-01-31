{
  "title": "Faraday's Law, Synchronous Generator Speed, and Phasor Analysis",
  "url": "/projects/ee336_week_02_faradays_law/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Faraday's Law, Synchronous Generator Speed, and Phasor Analysis",
  "topics": [
    "faradays law",
    "synchronous speed",
    "phasor analysis",
    "generator fundamentals",
    "power systems"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "7737497135077",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Faraday's Law, Synchronous Generator Speed, and Phasor Analysis",
  "preview": "assets/img/ee336/assignment-02/problem4_phasor.png"
}

## Course Information {#course-information}
**Course:** EE-336 — Electrical Energy Systems  
**Assignment:** Week 2 Assignment  
**Date:** January 31, 2025  
**Author:** Steven Placzek

---

## Problem 1: Faraday's Law and Induced Voltage {#problem-1-faradays-law-and-induced-voltage}
### Problem Statement {#problem-statement}
Consider a conductive loop in a time-varying magnetic field $$\vec{B}$$. Given Faraday's Law:

$$\oint \vec{E} \cdot d\vec{l} = -\frac{d}{dt} \iint \vec{B} \cdot d\vec{S}$$

Draw the time-domain voltage $$V(t)$$ with correct phase with respect to $$B(t)$$, and draw the phasor $$\tilde{V}$$ with correct phase with respect to phasor $$\vec{B}$$.

### Solution {#solution}
For a sinusoidal magnetic field with period $$T = 6$$ seconds:

$$B(t) = B_0 \sin(\omega t)$$

where the angular frequency is:

$$\omega = \frac{2\pi}{T} = \frac{2\pi}{6} = \frac{\pi}{3} \text{ rad/s}$$

Therefore:

$$B(t) = B_0 \sin\left(\frac{\pi t}{3}\right)$$

By Faraday's Law, the induced voltage is the negative time derivative of the magnetic flux. Assuming the flux is proportional to the magnetic field:

$$\tilde{V}(t) = -\frac{d\Phi}{dt} \propto -\frac{dB}{dt} = -\frac{B_0 \pi}{3} \cos\left(\frac{\pi t}{3}\right)$$

This can be rewritten using the identity $$-\cos(\theta) = \sin(\theta - 90°)$$:

$$\tilde{V}(t) \propto \sin\left(\frac{\pi t}{3} - \frac{\pi}{2}\right)$$

**Key Observation:** The induced voltage **lags** the magnetic field by **90°**.

<div class="row justify-content-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-02/problem1_waveforms.png" "58ee5917c93e0e5390a441684be16742f9a76042b9c2989a9c0534805eb3b39c" "eager" >}}
    </div>
</div>

<div class="caption">
    Time-domain representation showing B(t) (dashed) and V(t) (solid blue). Note the 90° phase lag of V(t) relative to B(t).
</div>

<div class="row justify-content-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-02/problem1_phasor.png" "b00b0461c2c67f449abb1678253dd2d589cfc74e8e6d6de53bdc29e064280296" "eager" >}}
    </div>
</div>


{{< caption >}}
Phasor diagram showing the 90° phase relationship between \(\vec{B}\) and \(\tilde{V}\). The voltage phasor lags the magnetic field phasor by 90°.
{{< /caption >}}


---

## Problem 2: Synchronous Generator Speed {#problem-2-synchronous-generator-speed}
### Problem Statement {#problem-statement-1}
What is the mechanical speed in RPM of a 2-pole synchronous generator?

### Solution {#solution-1}
The synchronous speed of an AC machine is given by:

$$N_s = \frac{120 f}{P}$$

where:

- $$N_s$$ = synchronous speed (RPM)
- $$f$$ = electrical frequency (Hz)
- $$P$$ = number of poles

Assuming the standard North American grid frequency of $$f = 60$$ Hz:

$$N_s = \frac{120 \times 60}{2} = \frac{7200}{2} = \boxed{3600 \text{ RPM}}$$

---

## Problem 3: Minimum Number of Poles {#problem-3-minimum-number-of-poles}
### Problem Statement {#problem-statement-2}
Consider that due to vibration issues, a turbine has a maximum speed of 1,000 RPM. What is the minimum number of poles that a synchronous machine must have to be able to use this turbine as its prime mover?

### Solution {#solution-2}
Rearranging the synchronous speed equation to solve for the number of poles:

$$P = \frac{120 f}{N_s}$$

#### For 60 Hz System (North America) {#for-60-hz-system-north-america}
$$P = \frac{120 \times 60}{1000} = 7.2$$

Since the number of poles must be an **even integer**, we round up:

$$\boxed{P_{\min} = 8 \text{ poles at } 60 \text{ Hz}}$$

This gives an actual synchronous speed of:

$$N_s = \frac{120 \times 60}{8} = 900 \text{ RPM} \leq 1000 \text{ RPM} \checkmark$$

#### For 50 Hz System (Europe/Asia) {#for-50-hz-system-europeasia}
$$P = \frac{120 \times 50}{1000} = 6$$

$$\boxed{P_{\min} = 6 \text{ poles at } 50 \text{ Hz}}$$

This gives an actual synchronous speed of:

$$N_s = \frac{120 \times 50}{6} = 1000 \text{ RPM} \leq 1000 \text{ RPM} \checkmark$$

| # of Poles | $$N_s$$ at 60 Hz (RPM) |
| :--------: | :--------------------: |
|     2      |          3600          |
|     4      |          1800          |
|     6      |          1200          |
|   **8**    |       **900** ✓        |

---

## Problem 4: Synchronous Generator Phasor Diagram {#problem-4-synchronous-generator-phasor-diagram}
### Problem Statement {#problem-statement-3}
Consider the following model of a synchronous generator connected to a load $$\tilde{Z}_L$$ where:

$$\tilde{Z}_L = |\tilde{Z}_L| \cos(45°) + j|\tilde{Z}_L| \sin(45°) = |\tilde{Z}_L| \angle 45° \, \Omega$$

Using phasor $$\tilde{V}_t$$ as reference, draw the remaining phasors $$\tilde{E}_g$$, $$\tilde{I}_a$$, and $$jX_s\tilde{I}_a$$ with correct phase and reasonable magnitudes.

<div class="row justify-content-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-02/generator_circuit.png" "d8971301c174920d431ff69ede8472adfd3a011ffad27b5bff2e36c1c5c61742" "eager" >}}
    </div>
</div>


{{< caption >}}
Synchronous generator equivalent circuit with internal EMF \(\tilde{E}_g\), synchronous reactance \(jX_s\), and load impedance \(\tilde{Z}_L\).
{{< /caption >}}


### Solution {#solution-3}
**Step 1: Establish the reference**

Let $$\tilde{V}_t = |V_t| \angle 0°$$ (terminal voltage along the positive real axis)

**Step 2: Find the armature current**

$$\tilde{I}_a = \frac{\tilde{V}_t}{\tilde{Z}_L} = \frac{|V_t| \angle 0°}{|\tilde{Z}_L| \angle 45°} = \frac{|V_t|}{|\tilde{Z}_L|} \angle -45°$$

The current **lags** the terminal voltage by 45° (lagging power factor load).

**Step 3: Find the voltage drop across synchronous reactance**

$$jX_s \tilde{I}_a = X_s \angle 90° \cdot |\tilde{I}_a| \angle -45° = X_s |\tilde{I}_a| \angle 45°$$

This voltage is **90° ahead** of the armature current.

**Step 4: Apply KVL to find the internal EMF**

$$\tilde{E}_g = \tilde{V}_t + jX_s \tilde{I}_a$$

The internal EMF leads the terminal voltage by the power angle $$\delta$$.

<div class="row justify-content-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-02/problem4_phasor.png" "2d0503fe3d19304e8c9a7ca492b7432c0fee6178f1b16816d750ed10670e4158" "eager" >}}
    </div>
</div>


{{< caption >}}
Phasor diagram for the synchronous generator with a load impedance of \(\tilde{Z}_L = |\tilde{Z}_L| \angle 45°\, \Omega\). The terminal voltage is the reference, current lags by 45°, and \(jX_s\tilde{I}_a\) leads the current by 90°.
{{< /caption >}}


---

## Problem 5: Generator Operating Conditions Analysis {#problem-5-generator-operating-conditions-analysis}
### Problem Statement {#problem-statement-4}
Consider a generator model operating under two different loading conditions represented by the following phasor diagrams:

<div class="row justify-content-center">
    <div class="col-sm-12 mt-3 mt-md-0">
        {{< figure "assets/img/ee336/assignment-02/problem5_conditions.png" "7a15e108ffe881443f406dae6b6f2be9002c38f204b338e3cf347dc18541b064" "eager" >}}
    </div>
</div>

<div class="caption">
    Phasor diagrams for Condition A (underexcited) and Condition B (overexcited) generator operation.
</div>

Which condition(s):

- Supply real power?
- Supply reactive power?
- Are underexcited?
- Supplies more real power than the other?

### Solution {#solution-4}
#### Real Power Analysis {#real-power-analysis}
Real power transfer from the generator is given by:

$$P = \frac{|E_g||V_t|}{X_s} \sin(\delta)$$

where $$\delta$$ is the power angle (angle between $$\tilde{E}_g$$ and $$\tilde{V}_t$$).

**Both conditions A and B supply real power** because $$\delta > 0$$ in both cases ($$\tilde{E}_g$$ leads $$\tilde{V}_t$$).

$$\boxed{\text{Real Power: Conditions A and B}}$$

#### Reactive Power Analysis {#reactive-power-analysis}
Reactive power depends on the relative magnitudes of $$|\tilde{E}_g|$$ and $$|\tilde{V}_t|$$:

- **Condition A:** $$|\tilde{E}_g| < |\tilde{V}_t|$$ — The generator **absorbs** reactive power (appears as a lagging load to the system)
- **Condition B:** $$|\tilde{E}_g| > |\tilde{V}_t|$$ — The generator **supplies** reactive power (appears as a leading load to the system)

$$\boxed{\text{Supplies Reactive Power: Condition B}}$$

#### Excitation State {#excitation-state}
The excitation state is determined by comparing $$|\tilde{E}_g|$$ to $$|\tilde{V}_t|$$:

- **Underexcited:** $$|\tilde{E}_g| < |\tilde{V}_t|$$
- **Overexcited:** $$|\tilde{E}_g| > |\tilde{V}_t|$$

$$\boxed{\text{Underexcited: Condition A}}$$

#### Comparison of Real Power {#comparison-of-real-power}
Since $$P \propto \sin(\delta)$$ and observing that $$\delta_B > \delta_A$$:

$$P_B > P_A$$

$$\boxed{\text{More Real Power: Condition B}}$$

### Summary Table {#summary-table}
| Property                | Condition A | Condition B |
| :---------------------- | :---------: | :---------: |
| Supplies Real Power     |      ✓      |      ✓      |
| Supplies Reactive Power | ✗ (absorbs) |      ✓      |
| Underexcited            |      ✓      |      ✗      |
| More Real Power         |      ✗      |      ✓      |

---

## Key Concepts Summary {#key-concepts-summary}
1. **Faraday's Law:** Induced voltage is the negative time derivative of magnetic flux, creating a 90° phase lag between voltage and magnetic field.

2. **Synchronous Speed:** $$N_s = \frac{120f}{P}$$ — Speed is inversely proportional to the number of poles.

3. **Pole Count:** Must be an even integer; for speed-limited prime movers, more poles reduce the required speed.

4. **Phasor Relationships in Generators:**
   - $$\tilde{E}_g = \tilde{V}_t + jX_s\tilde{I}_a$$
   - $$jX_s\tilde{I}_a$$ always leads $$\tilde{I}_a$$ by 90°

5. **Generator Excitation:**
   - Overexcited ($$|\tilde{E}_g| > |\tilde{V}_t|$$): Supplies reactive power
   - Underexcited ($$|\tilde{E}_g| < |\tilde{V}_t|$$): Absorbs reactive power

6. **Power Angle:** The angle $$\delta$$ between $$\tilde{E}_g$$ and $$\tilde{V}_t$$ determines real power transfer; larger $$\delta$$ means more real power (up to stability limits).
