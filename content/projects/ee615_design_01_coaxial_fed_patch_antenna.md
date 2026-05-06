{
  "title": "1.575 GHz Coaxial-Fed Microstrip Patch Antenna",
  "url": "/projects/ee615_design_01_coaxial_fed_patch_antenna/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A probe-fed patch designed with a cavity model and tuned for resonance and impedance match.",
  "date": "2026-05-06T12:00:00-04:00",
  "topics": [
    "rf",
    "antenna"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "1.575 GHz Coaxial-Fed Microstrip Patch Antenna",
  "preview": "assets/img/ee615/ee615_design_01_coaxial_fed_patch_antenna/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 01  
**Author:** Steven Placzek  
**Date:** 2026-05-06  
**Tools:** MATLAB and HFSS

The cavity model supplies the initial patch dimensions and feed location. A full-wave simulation sweeps the feed position to improve matching. A length correction centers the resonance, and the final feed sweep uses the corrected geometry.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Center frequency | 1.575 GHz |
| Substrate | Duroid 5880 |
| Substrate thickness | 1.5748 mm |
| Input reflection at the center frequency | At or below −27.5 dB |
| Frequency sweep | 1.5 to 1.65 GHz in 0.5 MHz steps |

## Final simulation {#final-simulation}

The final model uses a feed offset of 19.2000 mm and meets the reflection target. The simulated bandwidth is close to the calculated 18.3044 MHz.

| Quantity | Simulated value |
| --- | ---: |
| Input reflection at the center frequency | −33.1442 dB |
| Gain | 5.6127 dB |
| E-plane beamwidth | 88.3631° |
| H-plane beamwidth | 69.8684° |
| Bandwidth at the reflection threshold | 18.0000 MHz |

{{< figure "assets/img/ee615/ee615_design_01_coaxial_fed_patch_antenna/figure-1.png" "5ce455011c1647af51b6d28c1e4c7f87c23c9ec703dcf6002443085e3d390ff2" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_01_Placzek_Presentation.pdf)
