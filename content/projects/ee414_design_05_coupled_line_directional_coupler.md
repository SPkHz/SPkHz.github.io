{
  "title": "Coupled-Line Directional Coupler",
  "url": "/projects/ee414_design_05_coupled_line_directional_coupler/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A directional coupler synthesized from its even- and odd-mode impedances and compared in stripline and microstrip.",
  "date": "2026-04-29T12:00:00-04:00",
  "topics": [
    "rf",
    "couplers"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Coupled-Line Directional Coupler",
  "preview": "assets/img/ee414/ee414_design_05_coupled_line_directional_coupler/figure-1.png"
}

## Overview {#overview}
**Course:** EE-414 — Microwave Engineering  
**Project:** Design Project 05  
**Author:** Steven Placzek  
**Date:** 2026-04-29  
**Tools:** MATLAB, ADS, and LineCalc

The design uses a symmetric pair of coupled transmission lines. Closed-form synthesis sets the even- and odd-mode impedances, and the presentation compares the ideal model with separate stripline and microstrip realizations.

## Requirements {#requirements}

| Requirement | Value |
| --- | --- |
| Center frequency | 5 GHz |
| Coupling magnitude | 10 dB |
| Sweep | 3 to 7 GHz |
| Reference impedance | 50 Ω |
| Port-line electrical length | 75° at the center frequency |

## Coupling and directivity {#coupling-and-directivity}

Both physical models approach the specified coupling at the center frequency. The stripline model's symmetry gives substantially higher isolation and directivity. The uncompensated microstrip model maintains similar coupling with weaker isolation.

| Model | Coupling magnitude (dB) | Directivity (dB) |
| --- | ---: | ---: |
| Ideal | 10.0000 | Infinite analytically |
| Stripline | 10.0952 | 46.9488 |
| Microstrip | 10.1803 | 9.2952 |

{{< figure "assets/img/ee414/ee414_design_05_coupled_line_directional_coupler/figure-1.png" "88b102c5d4b5d000084fb7d458aad561b74e848e50916df5a0ff65aec9bd57be" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee414/EE_414_Design_Project_05_Placzek__PrintedSubmittedVersion.pdf)
