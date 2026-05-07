{
  "title": "1.575 GHz Coax-Fed RHCP Microstrip Patch",
  "url": "/projects/ee615_design_04_coaxial_fed_rhcp_patch/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A two-feed patch designed for quadrature excitation, with a documented polarization discrepancy in the final exports.",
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
  "nav_title": "1.575 GHz Coax-Fed RHCP Microstrip Patch",
  "preview": "assets/img/ee615/ee615_design_04_coaxial_fed_rhcp_patch/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 04  
**Author:** Steven Placzek  
**Date:** 2026-05-07  
**Tools:** MATLAB and HFSS

The design excites two orthogonal coaxial feeds in quadrature. A quarter-wave transformer is part of the feed design. The final simulation meets the input-reflection target, and the total-gain export provides the gain and beamwidth values.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Operating frequency | 1.575 GHz |
| Substrate | Duroid 5880 |
| Feed phase difference | 90° |
| Input reflection at the operating frequency | At or below −27.5 dB |
| Frequency sweep | 1.5 to 1.65 GHz in 0.5 MHz steps |

## Match and polarization {#match-and-polarization}

The stronger circular-polarization channel in the final export is labeled left-hand, at 5.8097 dB. The channel labeled right-hand is −6.5932 dB. The presentation records this discrepancy between the intended excitation and the reported channels separately from total gain.

| Quantity | Simulated value |
| --- | ---: |
| Input reflection at the operating frequency | −38.3197 dB |
| Total gain | 5.8100 dB |
| Beamwidth in the zero-degree plane | 85.5437° |
| Beamwidth in the orthogonal plane | 85.2738° |
| Bandwidth at the reflection threshold | 18.9177 MHz |

{{< figure "assets/img/ee615/ee615_design_04_coaxial_fed_rhcp_patch/figure-1.png" "77f7124556c7c3d13d45e4312de5028425b05c437f09482a987eb63168a4ac54" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_04_Placzek_Presentation.pdf)
