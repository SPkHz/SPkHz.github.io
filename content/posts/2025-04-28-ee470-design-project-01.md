{
  "title": "Discrete-Time Control for Receiver Positioning and Satellite Tracking",
  "url": "/blog/2025/ee470-design-project-01/",
  "layout": "fullpage",
  "collection": "posts",
  "description": "Discrete-time state-space controller (pole placement) for a servo-driven receiver positioning system. Validated in MATLAB/Simulink across multiple sampling rates.",
  "topics": [
    "control-systems",
    "discrete-control",
    "digital-control",
    "state-space",
    "pole-placement",
    "zoh",
    "matlab",
    "simulink",
    "satellite-tracking"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "",
  "inline": false,
  "featured": true,
  "old_heading": "",
  "nav_title": "Discrete-Time Control for Receiver Positioning and Satellite Tracking",
  "date": "2025-04-28T10:01:48-05:00",
  "preview": "assets/img/ee470/Position_Full_Plot.jpg"
}

I've published **EE-470 (Discrete Digital Computer Control Systems) - Final Design Project 01**: a **discrete-time controller** for a **servo-driven receiver positioning system** (satellite-tracking use case). The design target was a tight transient response - **~1% overshoot** and **~0.05 s peak time** - so the actuator can reposition quickly without hunting or ringing that would break alignment.

If you maintain alignment to a moving satellite, the control loop is the difference between _tracking_ and _chasing_. This project is about making the digital controller behave like the continuous design **on purpose**, not by luck.

---

## Design targets {#design-targets}
- **Plant:** 2nd-order servo positioning dynamics (position + velocity state model)
- **Controller:** discrete-time state feedback via **pole placement** (`acker`)
- **Nominal sampling:** **T_s = 0.01 s (100 Hz)**
- **Transient spec:** **PO ~ 1%**, **T_p ~ 0.05 s**
- **Validation:** MATLAB + Simulink, including a sampling-rate sweep (**50 Hz -> 500 Hz**)

---

## System model (plant) {#system-model-plant}
The servo actuator was modeled from the open-loop transfer function:

$$
G_p(s) = \frac{6776.29}{s(s+48.27)}
$$

A continuous-time state-space model was constructed using states $x_1 = \theta$ and $x_2 = \dot{\theta}$, then discretized using **zero-order hold (ZOH)** for digital implementation.

---

## Digital control design (discrete pole placement) {#digital-control-design-discrete-pole-placement}
The continuous transient specs were converted into desired pole locations.

From percent overshoot and peak time:

$$
\zeta = -\frac{\ln(PO/100)}{\sqrt{\pi^2 + \ln^2(PO/100)}}
$$

$$
T_p = \frac{\pi}{\omega_n\sqrt{1-\zeta^2}}
\quad\Rightarrow\quad
\omega_n = \frac{\pi}{T_p\sqrt{1-\zeta^2}}
$$

Desired continuous poles:

$$
s_{1,2} = -\zeta\omega_n \pm j\,\omega_n\sqrt{1-\zeta^2}
$$

Mapped into the z-plane at the chosen sample time $T_s$:

$$
z_{1,2} = e^{s_{1,2}T_s}
$$

State-feedback gains were computed by discrete pole placement (MATLAB `acker`). For implementation, the controller was expressed in an output-feedback form:

$$
u(k) = -G_1\,y_1(k) - G_2\,y_2(k) + r(k)
$$

where $y_1(k)$ is position and $y_2(k)$ is velocity.

---

## Implementation view (Simulink) {#implementation-view-simulink}
<div class="row justify-content-sm-center">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee470/EE470_Final_Design_Simulink_Screenshot1.png" "6f9c9acdc5c76e3903857624587e32d0676da12887283444b021dea0f17d88d1" "eager" >}}
  </div>
  <div class="col-sm-4 mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Continous_Sys_TF.png" "1e130cb5b7ffc701cd974779c6cba90ccaa0d47dd1f3928e9f4ce71d30c6d6c1" "eager" >}}
  </div>
</div>
<div class="caption">
  Simulink was used to validate both the continuous reference design and the discrete controller behavior at the chosen sampling rate.
</div>

---

## Sampling-rate sensitivity (50 Hz -> 500 Hz) {#sampling-rate-sensitivity-50-hz---500-hz}
Sampling rate is not a cosmetic setting - it changes the closed-loop behavior because the controller only updates at sample instants. This project explicitly swept sampling frequency to show how discretization artifacts appear and then disappear as $f_s$ increases.

### Position step response sweep {#position-step-response-sweep}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Figure_1_Step_response_Pos_50Hz.png" "05ff60ce1764257e6258fa4bbdf690d5bedcd22f73ed612b6c7af7012cabaffd" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Position_Full_Plot.jpg" "8034687caf0b679652c37d58232e4e14bdbf7ebcc8224e88ac1eca80d62c5da2" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Sweep_500Hz_Pos.jpg" "5feed1c6c48f12f34e8351dfa70a89694cea161e3f28580992cdb0deba30d7b8" "eager" >}}
  </div>
</div>
<div class="caption">
  Position response sweep: increasing sampling frequency reduces discretization artifacts and improves overlay with the continuous reference.
</div>

### Velocity step response sweep {#velocity-step-response-sweep}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Figure_2_Step_Response_Vel_50Hz.png" "5aff5ab543bb1ef940227ef79906c704c0af218c58ae9c02b07088fb1cc2d6db" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Velocity_Full_Plot.jpg" "1699b79faefd0cf78594f979d184268ea2d1797017cbf688d12878c77ded08b7" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee470/Sweep_500Hz_Vel.jpg" "2d493335bce3bbf498dc736ec244bf5d68c0fee0f2055bf9427909b3eb5cfecd" "eager" >}}
  </div>
</div>
<div class="caption">
  Velocity response sweep: discrete velocity feedback can amplify measurement noise in real hardware, so filtering and timing discipline matter.
</div>

---

## Performance summary (100 Hz design point) {#performance-summary-100-hz-design-point}
At the nominal design rate (**100 Hz**), the discrete controller closely matches the continuous transient performance.

| Metric             | Continuous | Discrete |
| ------------------ | ---------: | -------: |
| Peak time          |    0.049 s |  0.050 s |
| Settling time (2%) |    0.061 s |  0.060 s |
| Percent overshoot  |      0.98% |    1.02% |

---

## Hardware feasibility notes {#hardware-feasibility-notes}
The report also documents what changes when you leave MATLAB:

- **Sampling/timing:** interrupt-driven timing to maintain a stable 100 Hz loop (jitter shows up as phase noise in the control loop)
- **Noise:** velocity measurement filtering (derivative channels punish noise)
- **Limits:** saturation handling and anti-windup (for typical +/- 6 V drive constraints)
- **Deployment readiness:** I/O scaling and code-generation / rapid-prototyping considerations

---

## What's included {#whats-included}
- Full technical report (PDF + source)
- MATLAB scripts: discretization, pole placement, and plotting
- Simulink model(s) + scope plots (position/velocity/control input)
- Motor + gearhead specification appendix and compliance checks
