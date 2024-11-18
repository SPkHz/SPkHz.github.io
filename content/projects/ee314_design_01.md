{
  "title": "Millimeter-Wave Impedance Matching Network Designs",
  "url": "/projects/ee314_design_01/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Transmission-line impedance matching in Keysight ADS — shunt-stub + quarter-wave transformer designs (ideal + microstrip), with Smith-chart synthesis and layout verification.",
  "topics": [
    "millimeter-wave",
    "impedance matching",
    "shunt stub",
    "quarter-wave transformer",
    "smith chart",
    "keysight ads",
    "microstrip layout"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "553355078410098",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Millimeter-Wave Impedance Matching Network Designs",
  "preview": "assets/img/ee314/Microstrip_1_Layout.JPG"
}

## Overview {#overview}
**Course:** EE-314 Electromagnetic Fields and Waves
**Project:** Final Design Project - Design of mmWave Impedance Matching Networks
**Author:** Steven Placzek
**Date:** 2024-11-18 9:00 AM

This project is my **EE-314 (Electromagnetic Fields and Waves)** final design project. The goal was to design and verify **two transmission-line matching networks** in the GHz range:

1. **Shunt-stub matching network** (multiple valid solutions)
2. **Quarter-wave transformer matching network** (short/long line solutions)

Each network was completed in two forms:

- **Ideal transmission-line (TL)** design and simulation in **Keysight ADS**
- **Microstrip (MStrip)** physical design using a defined substrate stackup, with **layout-level verification** and S-parameter performance checks.

---

## Tools + Workflow {#tools--workflow}
- **Smith chart synthesis** to determine electrical lengths and characteristic impedances
- **ADS S-parameter simulations** over a GHz sweep (project spans a 3.5–4.5 GHz style range in the provided schematics)
- **Microstrip implementation** using the specified substrate parameters (shown in the ADS setup screenshots)
- **Layout generation** and geometry verification (line widths/lengths, connectivity, ports)

---

## Results Summary {#results-summary}
### Shunt-Stub Matching {#shunt-stub-matching}
- Multiple solutions were produced (e.g., **open-circuit vs short-circuit stubs**, and alternative placements/lengths).
- Each solution was validated in:
  - **ADS ideal TL**
  - **ADS microstrip**
  - **Layout view**

### Quarter-Wave Transformer Matching {#quarter-wave-transformer-matching}
- Implemented using standard **λ/4 transformer logic**, with **two valid line-length choices** (short/long alternatives).
- Verified in:
  - **ADS ideal TL**
  - **ADS microstrip**
  - **Layout view**

---

## Substrate / Stackup Used (Microstrip) {#substrate--stackup-used-microstrip}
The ADS microstrip designs use a defined substrate setup (shown in the ADS schematics), including:

- dielectric thickness and permittivity settings
- conductor thickness
- loss tangent / conductivity style parameters

This ensures the microstrip results reflect realistic dispersion/loss compared to ideal TL models.

---

## Design Artifacts (Gallery) {#design-artifacts-gallery}
### 1. Shunt-Stub Solutions {#1-shunt-stub-solutions}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_1_OC_Schematic.JPG" "062cb9df527d913e11fd0c41b7140de367c6ae964faf6a1912461a79a0d351c8" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_1_OC_Plots.JPG" "4672a590501ae4b4051c6f269d9d0d4bd6afc07034eb58d885563853ee310116" "eager" >}}
  </div>
</div>
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_2_SC_Schematic.JPG" "a8c3812bf9705277a7237ec7c91b76b2c03053e665b0a16f4f2d14b5ba0533a1" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_2_SC_Plots.JPG" "1fe3768643b1d8f8311a8171c87e7ee344b5dea192c9812eb8ae3b05043c3b2d" "eager" >}}
  </div>
</div>
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_3_SC_Schematic.JPG" "9a43c2a2514614fa7e423db0f4a4b8a9c65bf652f7397ed930bc1291dbe4e2f8" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_3_SC_Plots.JPG" "a23676ccd68a16da12cc82b2bba2b8f0b9e110934fbdcf02e4d04266d1b4e363" "eager" >}}
  </div>
</div>
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_4_OC_Schematic.JPG" "aea69d613435e822990d0e6508502bd90f26dbf53e3904d383e116f8392b377b" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Shunt_Stub_Soln_4_OC_Plots.JPG" "a64a95ad33dc097f0e18ca20294293047b7f6ee7ae817ac53c002557808732e7" "eager" >}}
  </div>
</div>

<div class="caption">
  Four shunt-stub matching solutions showing both open-circuit (OC) and short-circuit (SC) stub configurations with their corresponding S-parameter plots.
</div>

---

### 2. Quarter-Wave Transformer Solutions {#2-quarter-wave-transformer-solutions}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/QWT_Soln_1_Schematic.JPG" "787327b24b3ea00f848b971ea1c41d45ffe877cbc3e77e553888517ec0bb1a59" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/QWT_Soln_1_Plots.JPG" "dbb8f70bbe044c505d9d29b7b08c513eea51045af6988651700c9f22517bc593" "eager" >}}
  </div>
</div>
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/QWT_Soln_2_Schematic.JPG" "6449b12b84746cad9a29ae56d2e2ee112c30af74383f597f2955cad11495fc27" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/QWT_Soln_2_Plots.JPG" "c8b37a470c0e7c34f478aedc5e2115e2b07dbd66b482124531abfe4b4b5290b4" "eager" >}}
  </div>
</div>

<div class="caption">
  Two quarter-wave transformer matching solutions with their corresponding S-parameter plots.
</div>

---

### 3. Microstrip (MStrip) Implementation + Layout {#3-microstrip-mstrip-implementation--layout}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_1_Schematic.JPG" "183cfbd202f2605a68a488f0088624eebde632a97ff1b6012201de59264b32e5" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_1_Layout.JPG" "feff385dcd830cad638aa9bf00acd8c952d6b354c388f6285ceee54fff99067e" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_1_Plots.JPG" "34daa247c1c18fae0ec9548882492cdc0818835140e8a880fcfbd16177a2fa9b" "eager" >}}
  </div>
</div>
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_2_Schematic.JPG" "7616a9bd607b0e5c5714afff19b39be40030451f5dd2e14af575a6f0cdab290b" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_2_Layout.JPG" "503d697b3cb5069fcd4c7fbd2c9825c1e929b0cbe5e0047d1c0b3698fe32a5d9" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee314/Microstrip_2_Plots.JPG" "31a27f5d4daa375136a3398962384c5b1ade1772aa83a4bca05af346e0f6c37b" "eager" >}}
  </div>
</div>

<div class="caption">
  Microstrip lines were dimensioned from the substrate definition, then verified in layout to ensure physical realizability and correct connectivity.
</div>

---

---

## Repository Contents {#repository-contents}
This repo is organized so someone can reproduce the work end-to-end:

- `report/` — final submitted PDF
- `ads/` — ADS workspace(s): ideal TL + microstrip + layouts
- `images/` — exported figures used on this page
- `notes/` — Smith-chart scans + handwritten derivations (as images/PDF)

---

## Download {#download}
- **Full report PDF:** [EE_314_Design_Project_Placzek.pdf](</assets/pdf/ee314/EE_314_Design_Project_Placzek.pdf>)
