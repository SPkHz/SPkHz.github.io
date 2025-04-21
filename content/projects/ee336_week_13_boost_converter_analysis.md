{
  "title": "Boost Converter Analysis",
  "url": "/projects/ee336_week_13_boost_converter_analysis/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "DC waveform analysis and boost converter duty cycle calculations (Week 13 Assignment • DC-DC Converters • Switching Power Supplies).",
  "topics": [
    "boost converter",
    "duty cycle",
    "inductor current ripple",
    "dc-dc converter",
    "power electronics",
    "switching waveforms"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "8720809056",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Boost Converter Analysis",
  "preview": "assets/img/ee336/assignment-13/boost_converter_circuit.png"
}

This assignment explores **DC-DC power conversion** fundamentals, focusing on **boost converters** and their operating characteristics. The problems cover waveform DC value analysis and a complete boost converter design calculation including duty cycle determination and average current analysis.

**Author:** Steven Placzek  
**Course:** EE-336 Electrical Energy Systems  
**Date:** April 21, 2025

---

## Problem 1: Waveform DC Value Comparison {#problem-1-waveform-dc-value-comparison}
Given three periodic waveforms (A, B, and C), determine which has the highest and lowest DC (average) value.

### Solution {#solution}
The **DC value** of a periodic waveform is simply its **time-average** over one complete period:

$$
V_{DC} = \frac{1}{T} \int_0^T v(t) \, dt
$$

Graphically, this corresponds to the horizontal line that makes the area above and below it equal.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/waveform_dc_comparison.png" "0ca025e675654681c77f4746ca364cef99fafc7050ed0093db3c9881b7bcfc35" "eager" >}}
  </div>
</div>

<div class="caption">
  Three waveforms with different DC offsets. Waveform A (blue) has the highest DC value at 3.0V, while Waveform C (orange) has the lowest at -1.0V. The dashed red lines indicate the average (DC) value of each waveform.
</div>

**Answer:**

- **Waveform A** has the **highest** DC value
- **Waveform C** has the **smallest** DC value

---

## Problem 2: Boost Converter Analysis {#problem-2-boost-converter-analysis}
A boost converter circuit is given with the following specifications:

| Parameter                                          | Value |
| :------------------------------------------------- | ----: |
| Input Voltage $$V_{in}$$                           |   9 V |
| Output Voltage $$V_{out}$$                         |  12 V |
| Average Output Current $$\langle I_{out} \rangle$$ |   9 A |

### Circuit Topology {#circuit-topology}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/boost_converter_circuit.png" "ca304ba78662f09c85e146c7e8a1bbff5ce9724a6f52aeacf0d90706022b986d" "eager" >}}
  </div>
</div>

<div class="caption">
  Boost converter topology showing the inductor L, main switch SW1, freewheeling diode SW2, output capacitor C, and load resistor R. The input supplies 9V and the output delivers 12V.
</div>

### Part A: Duty Cycle Calculation {#part-a-duty-cycle-calculation}
The boost converter voltage transfer function in **continuous conduction mode (CCM)** is:

$$
\frac{V_{out}}{V_{in}} = \frac{1}{1-D}
$$

where $$D$$ is the duty cycle (fraction of the switching period that SW1 is closed).

**Solution:**

$$
\frac{12}{9} = \frac{1}{1-D}
$$

$$
1-D = \frac{9}{12} = 0.75
$$

$$
\boxed{D = 0.25 = 25\%}
$$

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/voltage_gain_vs_duty_cycle.png" "e9db5e6a339f78d4d0d35c5d720d2823f1d50437d4c13337d837be5c8e99cd29" "eager" >}}
  </div>
</div>

<div class="caption">
  Voltage gain characteristic of a boost converter. The operating point at D = 25% yields a gain of 1.33, stepping up 9V to 12V. Higher duty cycles produce larger voltage boosts but increase component stress.
</div>

### Part B: Switch Timing Analysis {#part-b-switch-timing-analysis}
Since $$D = 25\%$$:

- **SW1 (main switch)** is closed for $$D \cdot T = 0.25T$$ each period
- **SW2 (diode)** conducts for $$(1-D) \cdot T = 0.75T$$ each period

**Conclusion:** SW1 is closed for a **shorter** duration than SW2 conducts each switching period. In other words, **SW2 conducts longer than SW1 is closed**.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/switching_waveforms.png" "7f99596c39fa91390fd05528f40ee87955895e2f94e3281e683d22990d172054" "eager" >}}
  </div>
</div>

<div class="caption">
  Complementary switching waveforms for SW1 and SW2. With D = 25%, SW1 is ON for only 25% of each period while SW2 (the diode path) conducts for the remaining 75%.
</div>

### Part C: Average Inductor Current {#part-c-average-inductor-current}
In steady-state, the average inductor current relates to the average output current by:

$$
\langle I_L \rangle = \frac{\langle I_{out} \rangle}{1-D}
$$

This relationship arises because current flows to the output **only** when SW2 is conducting (the $$(1-D)$$ portion of each cycle).

**Solution:**

$$
\langle I_L \rangle = \frac{9\text{ A}}{1-0.25} = \frac{9\text{ A}}{0.75} = \boxed{12\text{ A}}
$$

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/inductor_current_waveform.png" "ece6ebdfed72093aee4174bb2dbb98d5b7defc25780ce591ce5814bdd105ace6" "eager" >}}
  </div>
</div>

<div class="caption">
  Inductor and output current waveforms. The inductor current has a triangular ripple with an average of 12A. Output current only flows during the SW2 conduction interval (75% of each period), resulting in a 9A average.
</div>

---

## Summary of Results {#summary-of-results}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee336/assignment-13/boost_converter_summary.png" "c502f1f37bc177685684fc43625fc78d4cc5df30623d81fd74081baa714d5e19" "eager" >}}
  </div>
</div>

<div class="caption">
  Complete summary of the boost converter analysis showing given values, key equations, solution steps, and final answers.
</div>

| Problem | Question                      | Answer          |
| :------ | :---------------------------- | :-------------- |
| 1       | Highest DC waveform           | **Waveform A**  |
| 1       | Smallest DC waveform          | **Waveform C**  |
| 2a      | Duty cycle $$D$$              | **25%**         |
| 2b      | Which switch conducts longer? | **SW2** (diode) |
| 2c      | Average inductor current      | **12 A**        |

---

## Key Equations Reference {#key-equations-reference}
**Boost Converter (CCM):**

$$
\frac{V_{out}}{V_{in}} = \frac{1}{1-D}
$$

$$
\langle I_L \rangle = \frac{\langle I_{out} \rangle}{1-D} = \langle I_{in} \rangle
$$

$$
P_{in} = P_{out} \quad \Rightarrow \quad V_{in} \cdot \langle I_L \rangle = V_{out} \cdot \langle I_{out} \rangle
$$

---

## Notes {#notes}
- All analysis assumes **continuous conduction mode (CCM)** where the inductor current never falls to zero.
- Ideal components are assumed (no losses in switches, inductor, or capacitor).
- The duty cycle $$D$$ must remain below 1 for proper boost operation; practical designs typically limit $$D < 0.8$$ to avoid excessive component stress.
