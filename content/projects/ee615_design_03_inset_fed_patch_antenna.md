{
  "title": "1.575 GHz Inset-Fed Microstrip Patch Antenna",
  "url": "/projects/ee615_design_03_inset_fed_patch_antenna/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "An inset-fed patch whose dimensions and feed position are refined through full-wave simulation.",
  "date": "2026-05-08T12:00:00-04:00",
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
  "nav_title": "1.575 GHz Inset-Fed Microstrip Patch Antenna",
  "preview": "assets/img/ee615/ee615_design_03_inset_fed_patch_antenna/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 03  
**Author:** Steven Placzek  
**Date:** 2026-05-08  
**Tools:** MATLAB and HFSS

The analytical patch dimensions and estimated feed position provide a starting point for the inset feed. The presentation shows the initial match, a feed-depth sweep and a narrower follow-up sweep. The final geometry changes the patch length, width and inset depth.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Operating frequency | 1.575 GHz |
| Substrate | Duroid 5880 |
| Substrate thickness | 1.5748 mm |
| Input reflection at the operating frequency | At or below −27.5 dB |
| Frequency sweep | 1.5 to 1.65 GHz in 0.5 MHz steps |

## Final simulation {#final-simulation}

The final simulation meets the reflection target. The simulated interval in the frequency sweep runs from 1.5660 GHz to 1.5835 GHz at the −10 dB threshold.

| Quantity | Simulated value |
| --- | ---: |
| Input reflection at the operating frequency | −37.8720 dB |
| Gain | 8.0682 dB |
| E-plane beamwidth | 82.5330° |
| H-plane beamwidth | 64.4581° |
| Bandwidth at the reflection threshold | 17.5000 MHz |

{{< figure "assets/img/ee615/ee615_design_03_inset_fed_patch_antenna/figure-1.png" "68f18494405ac6541f1bf45dac733e002dcfb00ebbc71a730ece9f4992b702e9" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_03_Placzek_Presentation.pdf)
