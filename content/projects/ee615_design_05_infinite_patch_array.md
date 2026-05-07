{
  "title": "2D Infinite Array of Coax-Fed Patch Antennas",
  "url": "/projects/ee615_design_05_infinite_patch_array/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A periodic patch unit-cell model compared through frequency sweeps and E- and H-plane scans.",
  "date": "2026-05-07T12:00:00-04:00",
  "topics": [
    "rf",
    "antenna",
    "arrays"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "2D Infinite Array of Coax-Fed Patch Antennas",
  "preview": "assets/img/ee615/ee615_design_05_infinite_patch_array/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 05  
**Author:** Steven Placzek  
**Date:** 2026-05-07  
**Tools:** HFSS

A unit cell models an infinite array of coax-fed patches. The side boundaries are periodic and the top boundary radiates. The presentation uses Floquet ports to capture mutual coupling and reports frequency sweeps for successive models.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Operating frequency | 1.575 GHz |
| Unit-cell pitch in each axis | 145 mm |
| Substrate | Duroid 5880 |
| Input-reflection target | −27.5 dB at the operating frequency |
| Frequency sweep | 1.5 to 1.65 GHz in 0.5 MHz steps |

## Scanning the final model {#scanning-the-final-model}

The final model reports separate E-plane and H-plane frequency sweeps. The scan plots hold each plane's azimuth fixed and show how input reflection varies with scan angle.

| Plane | Azimuth | Scan angle range | Step |
| --- | ---: | ---: | ---: |
| E plane | 0° | 0° to 80° | 5° |
| H plane | 90° | 0° to 80° | 5° |

{{< figure "assets/img/ee615/ee615_design_05_infinite_patch_array/figure-1.png" "b20a5ddba7f66b743742595456b770d322e2db72f34d304cfda3823ef77cd670" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_05_Placzek_Presentation.pdf)
