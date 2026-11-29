{
  "title": "Maximum-Available-Gain (MAG) Amplifier Design and Nonlinear Simulation at 8 GHz",
  "url": "/projects/ee456_design_04/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Maximum-Available-Gain (MAG) amplifier design at 8 GHz using transmission-line + stub matching (ATF34143 pHEMT). Verified in MATLAB vs Keysight ADS; evaluated with 1 dB compression, harmonic balance, and two-tone IP3.",
  "topics": [
    "mag amplifier",
    "8ghz",
    "atf34143",
    "transmission-line matching",
    "harmonic balance",
    "p1db",
    "ip3",
    "keysight ads",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "195834824",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Maximum-Available-Gain (MAG) Amplifier Design and Nonlinear Simulation at 8 GHz",
  "date": "2025-05-02T09:08:12-05:00",
  "preview": "assets/img/ee456/design04/00_cover.png"
}

{{< figure "assets/img/ee456/design04/00_cover.png" "a1c4b87ba14b93b9e15ce9cf0b2d380d857ae4cd4c63a549336585f9c6f402ab" "eager" >}}

## Overview {#overview}
**Course:** EE-456 Microwave Active Circuits
**Project:** Design Project 04
**Author:** Steven Placzek
**Date:** 2025-05-02 09:08:12-0500

This project designs a **Maximum-Available-Gain (MAG)** amplifier at **\(f_0 = 8\ \text{GHz}\)** by choosing **\(\Gamma*S = \Gamma*{MS}\)** and **\(\Gamma*L = \Gamma*{ML}\)** (simultaneous conjugate match) for a pHEMT device, then implementing **transmission-line + shunt-stub matching networks** in **Keysight ADS** and validating the small-signal behavior with an independent **MATLAB** cascade model.

## Design setup {#design-setup}
- **Center frequency:** \(f_0 = 8.0\ \text{GHz}\) (swept **7.5–8.5 GHz**)
- **Bias (ADS operating point):** \(V_D = 3.0\ \text{V}\), \(I_D = 20\ \text{mA}\), \(V_G \approx -0.665\ \text{V}\)
- **Target:** maximize transducer gain via **MAG design** (simultaneous conjugate match)

## MAG solution (target reflection coefficients) {#mag-solution-target-reflection-coefficients}
| Quantity     |                          Value (polar) | Notes                      |
| ------------ | -------------------------------------: | -------------------------- |
| \(\Gamma_S\) |     \(0.8495\ \angle\ -88.9039^\circ\) | chosen as \(\Gamma\_{MS}\) |
| \(\Gamma_L\) |    \(0.4978\ \angle\ -179.4924^\circ\) | chosen as \(\Gamma\_{ML}\) |
| \(G_T\)      | \(8.3146\ \text{W/W}\) (**9.1984 dB**) | MAG operating point        |

{{< figure "assets/img/ee456/design04/01_mag_design_specs.png" "892ff3d74439df41f15a6e5e5d97b8cddae973bee89229e357ba85e67cb008fe" "lazy" >}}

## Matching networks (TL + stub topology) {#matching-networks-tl--stub-topology}
The input and output matches were realized with **50 Ω transmission-line sections** plus a **shunt stub** (short- or open-terminated, depending on side), with **DC block / feed elements** included where needed for biasing.

### Electrical lengths at \(f_0\) {#electrical-lengths-at-f_0}
| Network |           Electrical length (deg) | Element type | Stub termination |
| ------- | --------------------------------: | ------------ | ---------------- |
| IMN     |  \(\theta\_{I1} = 17.2506^\circ\) | TRL          | —                |
| IMN     | \(\theta\_{I2} = 118.5310^\circ\) | shunt stub   | short            |
| OMN     |  \(\theta\_{O1} = 48.9375^\circ\) | TRL          | —                |
| OMN     |  \(\theta\_{O2} = 29.8200^\circ\) | shunt stub   | open             |

{{< figure "assets/img/ee456/design04/14_transmission_lines.png" "d77d721da7d6725b2672a55e2ee685efad09d261a9d6e28b20d2881c16435a98" "lazy" >}}

### Smith-chart and ADS implementations {#smith-chart-and-ads-implementations}


  
{{< figure "assets/img/ee456/design04/08_imn_smith_1.png" "149b75a2a7eec6457ee73b7c3989d3f1c3d10ba369227f8ce268cba940deed27" "eager" >}}

  
{{< figure "assets/img/ee456/design04/09_imn_smith_2.png" "ae07e15a8a147363d7e28ae8562ce1380be25f7c0540e65247bd9703edfe63f7" "eager" >}}

  
{{< figure "assets/img/ee456/design04/10_imn_ads_schematic.png" "e1fda01170e717ee4caaf04645843c0837dae7981123d2d5f965c074a300f176" "eager" >}}

  
{{< figure "assets/img/ee456/design04/11_omn_smith_1.png" "8145dc90d83cafcf5ff91c5e6b3f66e900244e2d3de1fdaeed12e0001001027b" "eager" >}}

  
{{< figure "assets/img/ee456/design04/12_omn_smith_2.png" "8df5ebb6f8cfa6163dfda57a2efdec6f54e1dec05a2992930615f7f776e038c3" "eager" >}}

  
{{< figure "assets/img/ee456/design04/13_omn_ads_schematic.png" "bff082164f86b34e95ddd3f0bf85c6919cd0fa7a74cbec0404ec8aa33b57dd99" "eager" >}}




{{< figure "assets/img/ee456/design04/07_matching_network_layout.png" "7aa9535faa3fb45f2e7be31870a47d24c16fd53a4435c2562e71e82632427c38" "lazy" >}}

{{< figure "assets/img/ee456/design04/15_ads_device_schematic.png" "31ad27b9bd75a9b97f91935e9c2380442bbcff83217386ac0b23115f8bea41b2" "lazy" >}}

## Small-signal validation (MATLAB vs ADS) {#small-signal-validation-matlab-vs-ads}
The MATLAB cascade model (ABCD/T conversions + S-parameter interpolation) and ADS simulations agree essentially exactly at the design point.



  
{{< figure "assets/img/ee456/design04/16_compare_s21.png" "d35340a71674bc9acea2ba63aefff0423887b480e59907508e49cca7a47d56b6" "eager" >}}

  
{{< figure "assets/img/ee456/design04/17_compare_s11.png" "f6aef58574fbe176a77f7b9f7f7b15ce8ba8621aeae2c18e95dc4e48f00c1e87" "eager" >}}

  
{{< figure "assets/img/ee456/design04/18_compare_s22.png" "e15fcf388f200ab762aa9f3eb7e0d093d6d9ec5fec48cfaea36478e5021ab5b6" "eager" >}}

  
{{< figure "assets/img/ee456/design04/19_compare_sij.png" "1723b8ed320ea50e339516eff07168a1d1e3886fef78f54f41c00a3ba2ad543d" "eager" >}}




{{< figure "assets/img/ee456/design04/20_ads_small_signal_results.png" "a122265896b75953bc326a424e56d6453047df53fdfaa25ca76397bac1003fa0" "lazy" >}}

## Non-linear simulations (ADS) {#non-linear-simulations-ads}
### 1 dB compression {#1-db-compression}
| Metric                  |           Value |
| ----------------------- | --------------: |
| \(G_T\) (small-signal)  |   **9.1984 dB** |
| \(G_T\) at 1 dB comp    |   **8.1858 dB** |
| \(P\_{in,1\text{dB}}\)  |  **5.9500 dBm** |
| \(P\_{out,1\text{dB}}\) | **14.1358 dBm** |

{{< figure "assets/img/ee456/design04/03_1db_compression_table2.png" "4727628845268de0e16b9dad606a004184f22cf35d347334ca8b322b7625739c" "lazy" >}}

{{< figure "assets/img/ee456/design04/22_gt_1db_compression.png" "847a376bd6552f500cd0619a6f99e916a45a9bb762f66adad3a81f9634a4a334" "lazy" >}}

### Harmonic balance (single-tone) {#harmonic-balance-single-tone}
{{< figure "assets/img/ee456/design04/23_harmonic_balance_pin_1db.png" "4cab8658934dff585485036ab64142ac3470c7375ca5072ead0550f028bf9e2b" "lazy" >}}

### Two-tone intermodulation + IP3 {#two-tone-intermodulation--ip3}
| Metric                     |                                Value |
| -------------------------- | -----------------------------------: |
| \(P\_{out}(\mathrm{IP3})\) | 25.6176 dBm (LSB), 25.8347 dBm (USB) |
| \(P\_{in}(\mathrm{IP3})\)  | 16.5620 dBm (LSB), 16.8225 dBm (USB) |

{{< figure "assets/img/ee456/design04/06_ip3_table5.png" "77f7c2a27321846932e1c99bf9a8f0100051ab1d0518bb3122b73499bb2826fd" "lazy" >}}

{{< figure "assets/img/ee456/design04/24_two_tone_ip3_task11.png" "68df68b14722f091d9d0ba3fa337b46096c2151470f09c83f59baa63240f1517" "lazy" >}}

#### Single-tone power output (harmonics) {#single-tone-power-output-harmonics}
{{< figure "assets/img/ee456/design04/04_single_tone_table3.png" "1141fdef348883354522ba074d9c5898c3febaf2529f5230ddcfc2aadaa30f13" "lazy" >}}

#### Two-tone power output (low-level IMD) {#two-tone-power-output-low-level-imd}
{{< figure "assets/img/ee456/design04/05_two_tone_table4.png" "d975eaabed7ddc76d5746c1e5babab7996cf72ac8ff31c1906b31869dcc789b4" "lazy" >}}
