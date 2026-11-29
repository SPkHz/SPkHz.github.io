{
  "title": "Electronics Laboratory Portfolio: MOSFET Characterization through S-Parameter De-Embedding",
  "url": "/projects/ee322_final_lab_portfolio/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A complete compendium of labs from the spring '25 semester, lab 01 through lab 08 (Please use ToC to navigate, everything is hyperlinked!) --> MOSFET characterization → amplifier design → differential pairs → VNA S-parameter de-embedding (LTspice • Python • LaTeX).",
  "topics": [
    "ee322 portfolio",
    "mosfet characterization",
    "amplifier design",
    "differential pair",
    "vna",
    "s-parameters",
    "de-embedding",
    "ltspice",
    "python"
  ],
  "groups": [
    "coursework"
  ],
  "toc": true,
  "importance": "4",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Electronics Laboratory Portfolio: MOSFET Characterization through S-Parameter De-Embedding",
  "preview": "assets/img/ee322/hero/Lab_05_Bode_Sim_Vs_Meas_Gain_Phase.png"
}

## Overview {#overview}
- **Course:** EE-322 — Electrical Engineering Lab II (WNEU)
- **Project:** Final Laboratory Portfolio Notebook
- **Title:** EE-322 Final Lab Portfolio — Spring 2025
- **Author:** Steven Placzek
- **Date:** Spring 2025
- **Tools:** Analog Discovery Studio • LTspice • Python (NumPy/Pandas/Matplotlib) • LaTeX • VNA (S-parameters)
- **Core themes:** measurement vs simulation, biasing, small-signal gain, frequency response (Bode), feedback, differential operation, de-embedding

This project is my **EE-322 (Electrical Engineering Lab II)** final portfolio: a full arc from **device-level MOSFET characterization** to **analog amplifier design**, **differential signaling + CMRR**, and **RF measurement workflows** using **S-parameters** and **de-embedding**.

---

## Quick Links {#quick-links}
<a href="https://spkhz.github.io/EE-322-Electrical-Engineering-Lab-II--Final-Portfolio/" target="_blank" rel="noopener noreferrer">Interactive Viewer</a> · [Source Repo](https://github.com/SPkHz/EE-322-Electrical-Engineering-Lab-II--Final-Portfolio/)

> **Note:** Update the GitHub link if your repo name/username differs.  
> For the PDF button to work, place the PDF at: `assets/pdf/ee322/EE_322_Final_Lab_Portfolio_Placzek.pdf`

---

## Skills Demonstrated {#skills-demonstrated}
- **MOSFET characterization:** extracting trends from sweeps; connecting measured curves to device behavior
- **Biasing + operating point:** targeting stable DC operating conditions, validating with simulation
- **Small-signal thinking:** relating measured frequency response to gain/bandwidth tradeoffs
- **Negative feedback:** stabilizing bias and gain, and observing bandwidth expansion
- **Differential circuits:** differential vs common-mode response, **CMRR** as a performance metric
- **Active loads + current mirrors:** converting differential to single-ended while improving gain
- **RF measurement workflow:** VNA fundamentals, interpreting **S11/S21**, fixture effects, **de-embedding**
- **Reproducible analysis:** Python scripts generating tables/plots; LaTeX for clean technical reporting

---

## Portfolio Contents {#portfolio-contents}
| Lab | Topic                                   | What it Proves                                                                |
| --: | --------------------------------------- | ----------------------------------------------------------------------------- |
|  01 | NMOS characterization                   | Device behavior from sweeps; grounding “models” in data                       |
|  02 | IC biasing techniques                   | Bias strategies + simulation/measurement cross-checks                         |
|  03 | Actively-loaded common-source amplifier | Gain creation with active loads; early frequency behavior                     |
|  04 | Common-source frequency response        | Practical Bode measurement; added caps to emulate parasitics                  |
|  05 | Feedback amplifier                      | Bias stabilization + gain/bandwidth tradeoff under feedback                   |
|  06 | MOS differential pair                   | Differential vs single-ended operation; CMRR measurement workflow             |
|  07 | Differential pair + current mirror load | Differential-to-single-ended stage; mismatch sensitivity; CMRR                |
|  08 | VNA + de-embedding (LPF/HPF)            | S-parameters, fixture removal via **Open/Short/Thru**, corrected DUT response |

---

## Highlights by Lab {#highlights-by-lab}
### Lab 01 — NMOS Characterization (Device-Level Ground Truth) {#lab-01--nmos-characterization-device-level-ground-truth}
Goal: measure NMOS behavior directly and connect the observed curves to thresholding, conduction regions, and sensitivity to bias.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab01/Lab_01_1_3.png" "dc623639e2424baa74057ee824c4d62a79c8633bde5a2d4d6e52059b4b193926" "eager" >}}
  </div>
</div>

<div class="caption">
  Representative Lab 01 output plots from measurement sweeps. (Copy from your portfolio repo into <code>assets/img/ee322/lab01/</code>.)
</div>

---

### Lab 03 — Actively-Loaded Common-Source Amplifier (Gain + Load Strategy) {#lab-03--actively-loaded-common-source-amplifier-gain--load-strategy}
Goal: implement an actively-loaded common-source amplifier and evaluate gain behavior and frequency response.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab03/Lab_03_Bode_Plot.png" "7e3d4f700abe0a01cd29c39aaa3fc52a61dc1cbe73dd3ba44207747fb2692e3c" "eager" >}}
  </div>
</div>

<div class="caption">
  Measured/simulated frequency response for the actively-loaded common-source stage.
</div>

---

### Lab 04 — Common-Source Frequency Response (Measured Bode Reality) {#lab-04--common-source-frequency-response-measured-bode-reality}
Goal: measure the **mid-band gain**, cutoff frequencies, and bandwidth; compare against LTspice.
Because intrinsic device capacitances can be too small to observe cleanly with lab equipment, **discrete capacitors** were added to mimic parasitic behavior and force measurable poles.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab04/Lab_04_Sim_vs_Meas.png" "45247b5378f54ef06d42a936341955b57a4a1899d5c60d2c26b6769ab5b6f8c9" "eager" >}}
  </div>
</div>

---

### Lab 05 — Feedback Amplifier (Stability + Bandwidth Tradeoff) {#lab-05--feedback-amplifier-stability--bandwidth-tradeoff}
Goal: apply **negative feedback** to stabilize DC bias and make gain less device-dependent.

A standard outcome shows up clearly:

- Feedback **reduces gain** (often)
- Feedback **increases bandwidth** (often)
- Gain becomes more dependent on the feedback network than raw device variation

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab05/Lab_05_Bode_Sim_Vs_Meas_Gain_Phase.png" "ecd8a95d73651e9134c93062eba0bdb9888867e32113c51dbff6f1447af31ebb" "eager" >}}
  </div>
</div>

<div class="caption">
  Feedback reshapes the frequency response: the “more stable, wider, less peaky” signature shows up in the Bode curves.
</div>

---

### Lab 06 — MOS Differential Pair (Differential vs Common-Mode) {#lab-06--mos-differential-pair-differential-vs-common-mode}
Goal: quantify differential operation and noise rejection using **CMRR**.

Key metric:

\[
\mathrm{CMRR} = \left|\frac{A*d}{A*{cm}}\right|, \qquad \mathrm{CMRR*{dB}} = 20\log*{10}(\mathrm{CMRR})
\]

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab06/Lab-06-LTSpice-Plot.png" "d58ca74bcd9cdbd7b3ce16beb6a84cdd8dd12a3955a271bb826882a268dc5a76" "eager" >}}
  </div>
</div>

---

### Lab 07 — Differential Pair + Current Mirror Load (Diff → Single-Ended Stage) {#lab-07--differential-pair--current-mirror-load-diff--single-ended-stage}
Goal: build a differential pair with an **active (current mirror) load** to convert differential current into a single-ended voltage output, and evaluate **CMRR** and mismatch sensitivity.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab07/Lab_07_CM_vs_Diff_Plot.png" "539f6587fca0a489468ff056af28a7d932afb08b961b96a91cd811b2e259c4d4" "eager" >}}
  </div>
</div>

---

### Lab 08 — VNA + De-embedding (LPF/HPF S-Parameters) {#lab-08--vna--de-embedding-lpfhpf-s-parameters}
Goal: measure LPF/HPF responses using a **VNA**, interpret **S-parameters**, and remove fixture influence via **de-embedding** (Open/Short/Thru).

What changes after de-embedding:

- The DUT response becomes less “polluted” by fixture resonances/parasitics
- Stopband artifacts and weird notches often clean up
- Passband behavior aligns better with the expected filter topology

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab08/Lab_08_lpf_deembedded_comparison.png" "cbee6225656a9d2b1e542ea15699cefd728d696414116946342a2c0c068294f7" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee322/lab08/Lab_08_hpf_deembedded_comparison.png" "98cec1601dede530fa966c5dbe8cc5a0e85361ffcbd376f2793003da82506ba8" "eager" >}}
  </div>
</div>

---

## Full PDF (Embedded Preview) {#full-pdf-embedded-preview}
If you want the entire document visible directly on this page, put the PDF at:
`assets/pdf/ee322/EE_322_Final_Lab_Portfolio_Placzek.pdf` and keep the embed below.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    
  </div>
</div>

---

## Reproducibility (Where the Work Lives) {#reproducibility-where-the-work-lives}
Follow this link to visit the <a href="https://github.com/SPkHz/EE-322-Electrical-Engineering-Lab-II--Final-Portfolio" target="_blank" rel="noopener noreferrer">EE-322 - Electrical Engineering Lab II: Final Lab Portfolio Public Repository</a>, all of the analysis scripts will be kept public so that all the plots and tables from each lab will remain auditable.

This portfolio is built from:

- **LaTeX source:** `main.tex` + per-lab chapter files (`Chapter_*/*.tex`)
- **Python analysis scripts:** `Appendix/Python_Code/*.py`
- **S-parameter data:** `Chapter_8/sparam_files/*.s2p`

---
