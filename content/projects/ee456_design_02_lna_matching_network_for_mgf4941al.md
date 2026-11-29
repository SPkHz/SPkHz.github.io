{
  "title": "15 GHz Low-Noise Amplifier Input/Output Matching Network Design",
  "url": "/projects/ee456_design_02_lna_matching_network_for_mgf4941al/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "15 GHz LNA IMN/OMN for the MGF4941AL (VDS = 2 V, IDS = 10 mA). Joint gain/NF/VSWR optimization with MATLAB + Keysight ADS cross-verification.",
  "topics": [
    "lna matching",
    "mgf4941al",
    "noise figure optimization",
    "vswr",
    "smith chart",
    "15ghz",
    "keysight ads",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "877106395259590",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "15 GHz Low-Noise Amplifier Input/Output Matching Network Design",
  "preview": "assets/img/ee456/design02/Stab_Cirs.png"
}

## Overview {#overview}
**Course:** EE-456 Microwave Active Circuits
**Project:** Design Project 02 - 15 GHz LNA Matching Network Design
**Author:** Steven Placzek
**Date:** 2024-11-18 9:00 AM
**Tools:** Keysight ADS (circuit verification) + MATLAB (Touchstone workflows, Smith chart synthesis, S-parameter comparison)  
**Frequency:** \(f_0 = 15~\text{GHz}\) (sweep ~14–16 GHz)

Design Project 02 for EE-456 (RF & mm-Wave Active Circuits): a **15 GHz LNA matching design** for the **MGF4941AL InGaAs HEMT** at **\(V\_{DS}=2~\text{V}\)** and **\(I\_{DS}=10~\text{mA}\)**.

Unlike a pure max-gain match, this design targets the _intersection_ of constraints: **transducer gain**, **noise figure**, and **input/output VSWR**, then validates the final solution independently in **MATLAB** and **Keysight ADS**.

**Project Targets @ \(f_0\):**

- \(G_T \ge 12~\text{dB}\)
- \(NF \le 0.6~\text{dB}\)
- \(\text{VSWR} \le 1.5\) (input + output)

The design flow is simple: start from device **S-parameters + noise parameters** at 15 GHz, map the design space with Smith-chart geometry, and choose \(\Gamma_S\) and \(\Gamma_L\) from the feasible region defined by **available gain circles**, **noise-figure circles**, and **stability constraints**.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/ADS_Complete_Schematic.png" "ee6aef5ecd67e62a3b9f0e783cef03bafe84183d2674b7ee2f53a163e7a73b20" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/Stab_Cirs.png" "75e3480d7abbf4aa9a7f5b3ccae2c9543993e9417c1cd5eb181fbe4f4cdb58df" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/Gamma_A_and_Gamma_S.png" "64f749a6614eadf9f6bb590f20ca4feed83c4ef2e311f759dba4931edd159576" "eager" >}}
  </div>
</div>


{{< caption >}}
Final layout and selection logic: \(\Gamma_S\) and \(\Gamma_L\) are chosen from the feasible gain–NF–stability intersection, then realized with compact single-stub transmission-line networks (IMN + OMN).
{{< /caption >}}


At \(15~\text{GHz}\), the selected terminations are:

- \(\Gamma_S = 0.4256 \angle -136.02^\circ\)
- \(\Gamma_L = 0.2904 \angle +146.09^\circ\)

…and the verified performance is:

- \(G_T = \mathbf{12.26~dB}\)
- \(NF = \mathbf{0.580~dB}\)
- VSWR (IMN) \(= \mathbf{1.50}\)
- VSWR (OMN) \(= \mathbf{1.39}\)

**Electrical lengths (open-stub TL networks):**

- **IMN:** \(\theta*{I1}=43.25^\circ\) (series TL), \(\theta*{I2}=10.42^\circ\) (open shunt stub)
- **OMN:** \(\theta*{O1}=31.26^\circ\) (series TL), \(\theta*{O2}=53.52^\circ\) (open shunt stub)

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/S21_dB---ADSvsMtLb.jpg" "614f648bd9f3d524721b55a587d6f1ed08784e3810f44b12832f1dcfb909444a" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/NF_ADSvsMtLB.jpg" "06ca6a4a3ad9158a0349f6000adc0f54c32f5798134905323eed5fb4830d4059" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee456/design02/VSWR_OMN__ADSvsMtLb.jpg" "4d997dddfcbd420a1fcd511821e6bcc1343958e962471ae7a66aa271e2b50ec3" "eager" >}}
  </div>
</div>

<div class="caption">
  Cross-verification: MATLAB and ADS were run as independent toolchains (Touchstone export + re-plot). Overlays confirm the same operating point and consistent behavior near 15 GHz.
</div>

**Repository Contents:**

- Slides (**PDF/PPTX**) + plots/screenshots used in slide deck
- **MATLAB** (design + verification scripts)
- **ADS** project (schematics + simulations)
- **Excel** summary tables (trade-space + final selection)
- Touchstone files (**.s2p**) for IMN, OMN, and full network + exported noise data (**.csv**)

This is an **ideal transmission-line** matching exercise to isolate the gain–NF–match trade-space cleanly. A layout-ready version would add substrate-backed lines (microstrip/CPW), losses/discontinuities, wideband stability checks, a full bias network, and EM-aware validation.
