{
  "title": "1.575 GHz Edge-Fed Microstrip Patch Antenna",
  "url": "/projects/ee615_design_02_edge_fed_patch_antenna/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "An edge-fed patch with a quarter-wave transformer between the feed and the patch edge.",
  "date": "2026-05-07T12:00:00-04:00",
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
  "nav_title": "1.575 GHz Edge-Fed Microstrip Patch Antenna",
  "preview": "assets/img/ee615/ee615_design_02_edge_fed_patch_antenna/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 02  
**Author:** Steven Placzek  
**Date:** 2026-05-07  
**Tools:** MATLAB and HFSS

This patch brings the feed to the radiating element along the substrate. A quarter-wave transformer matches the feed line to the patch-edge impedance. The coaxial launch transitions to a grounded coplanar waveguide before the microstrip feed.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Operating frequency | 1.575 GHz |
| Substrate | Duroid 5880 |
| Substrate thickness | 1.5748 mm |
| Input reflection at the operating frequency | At or below −27.5 dB |
| Frequency sweep | 1.5 to 1.65 GHz in 0.5 MHz steps |

## Calculated dimensions and simulation {#calculated-dimensions-and-simulation}

The calculation sets the patch length and width and estimates the patch-edge impedance for the matching section. The final full-wave exports show the reflection notch near the operating frequency, and the accompanying radiation-pattern plot shows the radiated response.

| Calculated quantity | Value |
| --- | ---: |
| Physical patch length | 62.4985 mm |
| Patch width | 96.2468 mm |
| Patch-edge resistance | 162.4616 Ω |

{{< figure "assets/img/ee615/ee615_design_02_edge_fed_patch_antenna/figure-1.png" "9e61e7fe9517cc21eff47fd620dce038479cf2a1a41582a5239ae60a5c7c14b3" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_02_Placzek_Presentation.pdf)
