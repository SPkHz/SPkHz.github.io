{
  "title": "WR-62 Waveguide Aperture Antenna Design (14 GHz)",
  "url": "/projects/ee457_design_01_waveguide_aperture_antenna/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "HFSS + MATLAB design of a two-section quarter-wave transformer to match a WR-62 waveguide aperture to free space.",
  "topics": [
    "EE-457",
    "waveguide",
    "antenna",
    "impedance-matching",
    "quarter-wave-transformer",
    "HFSS",
    "MATLAB"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "WR-62 Waveguide Aperture Antenna Design (14 GHz)",
  "date": "2025-10-03T00:00:00",
  "preview": "assets/img/ee457/design-01/thumbnail.png"
}

## Overview {#overview}
**Course:** EE-457 — Wave Transmission and Reception  
**Project:** Design Project 01
**Author:** Steven Placzek
**Date:** 2025-10-03
**Tools:** MATLAB (closed-form sizing + efficiency iteration), Ansys HFSS (3D full-wave EM)

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/thumbnail.png" "d8805767dc63bf451db0ad70d3964048946d0b8eeba8886a47b8bbe5e8edd415" "eager" >}}
  </div>
</div>
<div class="caption">
  Overview: HFSS geometry (left), matched return loss (center), and 3D realized gain at 14&nbsp;GHz (right).
</div>

---

## Project summary {#project-summary}
This design project models a **WR-62 open-ended rectangular waveguide** radiating into free space (an _aperture antenna_) and then designs a **two-section matching network** to reduce the input reflection at **14&nbsp;GHz**.

Key outcomes (HFSS results):

| Metric | Result | Notes |
| --------------------------------------------- | ------------------------------------: | ------------------------------ | ---------------------------- | --------------------------------------- |
| Aperture reflection (unmatched) @ 14&nbsp;GHz | {{< texspan "IHwgXEdhbW1hX0wgfCA9IDAuMjU2XGFuZ2xlIC04OC4xN15cY2lyYw==" >}} | Return loss \(\approx 11.8\,\text{dB}\) |
| Matched return loss @ 14&nbsp;GHz | \(S\_{11} \approx -35.06\,\text{dB}\) | {{< texspan "IHwgXEdhbW1hIHwgXGFwcHJveCAwLjAxNzc=" >}} |
| \(-20\,\text{dB}\) return-loss bandwidth | 13.3–14.8&nbsp;GHz | BW = 1.5&nbsp;GHz (≈10.7% FBW) |
| Peak realized gain @ 14&nbsp;GHz | 6.87&nbsp;dB | Broadside |
| 3&nbsp;dB beamwidth (E-plane) | 123.93° | Principal-plane cut |
| 3&nbsp;dB beamwidth (H-plane) | 61.70° | Principal-plane cut |

---

## HFSS baseline model {#hfss-baseline-model}
The starting point is a **WR-62 waveguide section** with an open aperture radiating into free space. The simulation uses a wave port excitation and a surrounding radiation region.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/hfss_model_port.png" "91572a2f889c5e05baa32a00be1482f10b56f7e851ba5e7840a28898d0a91f41" "lazy" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/hfss_model_symmetry.png" "9298179044e295af62c3eb5d59c626a6484fb08c1508e7af0f6db2595ead2c6f" "lazy" >}}
  </div>
</div>
<div class="caption">
  Baseline HFSS model: wave port excitation and symmetry boundaries used to reduce simulation cost.
</div>

### Unmatched reflection coefficient {#unmatched-reflection-coefficient}
At the design frequency (14&nbsp;GHz), HFSS reports the aperture reflection coefficient:

\[
\Gamma*L = 0.256\angle (-88.17^\circ)
\]
so the unmatched return loss is:
\[
\text{RL} = -20\log*{10}(|\Gamma_L|) \approx 11.8\,\text{dB}.
\]

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/s11_unmatched.png" "3a25a322717acbc1baec5fab491965bdea470284860ec3fc61c658f647400a16" "lazy" >}}
  </div>
</div>
<div class="caption">
  Unmatched return loss is roughly 11–13&nbsp;dB across 12–16&nbsp;GHz, indicating a substantial mismatch at the aperture.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/smith_unmatched.png" "f61f18f4fc89d183bbf602a6d9715ae41ca94a489816f99b7d90203b7183420b" "lazy" >}}
  </div>
</div>
<div class="caption">
  Unmatched input reflection shown on a Smith chart (marker at 14&nbsp;GHz).
</div>

---

## Matching-network synthesis {#matching-network-synthesis}
A **two-section transformer** is used:

1. A short line section of length \(d_1\) to rotate the normalized impedance to the real axis.
2. A quarter-wave transformer section of length \(d*2=\lambda_g/4\) with characteristic impedance \(Z*{02}\).

### Converting HFSS \(\Gamma_L\) to impedance {#converting-hfss-gamma_l-to-impedance}
Using normalized impedance \(z\) and the standard mapping:

\[
z_L = \frac{1+\Gamma_L}{1-\Gamma_L}
\]

With \(|\Gamma_L|=0.256\) and \(\angle\Gamma_L\approx -88.17^\circ\), the normalized load at the aperture is:

\[
z_L \approx 0.8907 - j0.4878
\]

(consistent with the Smith chart marker).

### Guided wavelength and section lengths {#guided-wavelength-and-section-lengths}
For WR-62, the broadwall dimension is \(a\approx 15.7988\,\text{mm}\), so the TE\(\_{10}\) cutoff is:

\[
f_c = \frac{c}{2a}.
\]

At \(f_0 = 14\,\text{GHz}\), the guided wavelength is:

\[
\lambda_g = \frac{\lambda_0}{\sqrt{1-(f_c/f_0)^2}}.
\]

Using the project’s final synthesis values:

| Parameter |     Electrical length | Physical length |
| --------- | --------------------: | --------------: |
| \(d_1\)   | \(0.1275\,\lambda_g\) |  3.7142&nbsp;mm |
| \(d_2\)   | \(0.2500\,\lambda_g\) |  7.2802&nbsp;mm |

The resulting transformer impedance (from the real impedance at \(d_1\)) is:

\[
Z\_{02} \approx 394.31\,\Omega.
\]

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/smith_matlab_design.png" "298ea3f603ee4c2713e4323112e8228d151ce44cf0a918a3eb0cf1c2c3b012cc" "lazy" >}}
  </div>
</div>

{{< caption >}}
MATLAB Smith-chart synthesis showing: (1) rotation from the aperture load to \(d_1\), (2) quarter-wave transformer section, and (3) rotation back toward the source match.
{{< /caption >}}


---

## HFSS verification of the matched design {#hfss-verification-of-the-matched-design}
The synthesized sections are implemented in HFSS and re-simulated to verify the improvement in return loss and to confirm radiation performance is preserved.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/hfss_model_qwt.png" "6c367cea25c37ed737e14f5870e55f68e7e044d66d3bddec2b1ad6f7ca4c75d7" "lazy" >}}
  </div>
</div>
<div class="caption">
  Final HFSS geometry with the two-section matching network.
</div>

### Matched return loss and bandwidth {#matched-return-loss-and-bandwidth}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/s11_matched.png" "cd532292df8ccfce082772b5cb8f4730d922881e0a9641a9169fef83d78fe9a9" "lazy" >}}
  </div>
</div>
<div class="caption">
  Matched return loss with a deep null at 14&nbsp;GHz (about −35&nbsp;dB). The −20&nbsp;dB bandwidth spans approximately 13.3–14.8&nbsp;GHz.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/smith_matched.png" "50637dd6d515ec7e00ce0189449ccfd261edc2951793fc8305c8653f9047d835" "lazy" >}}
  </div>
</div>
<div class="caption">
  Smith chart after matching: the 14&nbsp;GHz marker is near the chart center (close to a 1+j0 normalized impedance).
</div>

---

## Radiation performance at 14&nbsp;GHz {#radiation-performance-at-14ghz}
The matching network is designed to improve input match while preserving the radiation characteristics of the aperture.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/gain_3d_db.png" "23ca5b5e3347d06fa2776f8a04788a42ba7e686da73d718c1f2bec87373889c3" "lazy" >}}
  </div>
</div>
<div class="caption">
  3D realized gain pattern at 14&nbsp;GHz. Peak realized gain is about 6.87&nbsp;dB.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/gain_cuts_db.png" "7a91943d3d2eff84bd714f40c1e7279969bec89ed9fd87b7b7a48b5422683168" "lazy" >}}
  </div>
</div>

{{< caption >}}
Principal-plane cuts (two orthogonal \(\phi\) cuts) showing a broadside main lobe. The reported 3&nbsp;dB beamwidths are ~61.70° and ~123.93°.
{{< /caption >}}


<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee457/design-01/gain_vs_theta.png" "de3d06441861a19335b796785b25c0b788691b3a33efeab81a46ffe7bddecdc9" "lazy" >}}
  </div>
</div>

{{< caption >}}
Gain versus \(\theta\) for two principal cuts at 14&nbsp;GHz.
{{< /caption >}}


---

## Reproducibility notes {#reproducibility-notes}
If you are recreating the project locally:

- **HFSS**: start from the baseline open-ended WR-62 model, then add the two matching sections using \(d*1\), \(d_2\), and the geometry needed to realize \(Z*{02}\).
- **MATLAB**: compute \(z*L\) from \(\Gamma_L\), solve for \(d_1\) such that \(\Im\{z(d_1)\}=0\), then set \(d_2=\lambda_g/4\) and \(Z*{02}=Z_0\sqrt{\Re\{z(d_1)\}}\).

---
