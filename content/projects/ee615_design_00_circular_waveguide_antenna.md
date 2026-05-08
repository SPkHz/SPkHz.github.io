{
  "title": "Open-Ended Circular Waveguide Antenna",
  "url": "/projects/ee615_design_00_circular_waveguide_antenna/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "An open-ended circular waveguide with a probe feed, checked for impedance match, gain and beamwidth.",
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
  "nav_title": "Open-Ended Circular Waveguide Antenna",
  "preview": "assets/img/ee615/ee615_design_00_circular_waveguide_antenna/figure-1.png"
}

## Overview {#overview}
**Course:** EE-615 — Antenna Theory and Design  
**Project:** Design Project 00  
**Author:** Steven Placzek  
**Date:** 2026-05-08  
**Tools:** MATLAB and HFSS

The antenna uses an open circular aperture and a Type-N probe feed. The operating frequency lies between the calculated cutoffs of the first two circular-waveguide modes. The calculated guided wavelength sets the probe's spacing from the back short.

## Design targets {#design-targets}

| Requirement | Value |
| --- | --- |
| Inner radius of the guide | 42.5000 mm |
| Guide length | 104.0000 mm |
| Operating frequency | 2.6600 GHz |
| Mode window | Above the dominant-mode cutoff and below the next-mode cutoff |
| Input reflection at the operating frequency | At or below −25 dB |
| Frequency sweep | 0.5 GHz on either side of the operating frequency |

## Full-wave results {#full-wave-results}

The simulated input reflection meets the target at the operating frequency. The H-plane beam is broader than the E-plane beam. The presentation relates that difference to the asymmetry introduced by the feed.

| Quantity | Simulated value |
| --- | ---: |
| Input reflection at the operating frequency | −32.3458 dB |
| Bandwidth at the −10 dB crossing | 320.0000 MHz |
| Forward gain | 8.8790 dB |
| E-plane beamwidth | 25.3327° |
| H-plane beamwidth | 72.1503° |

{{< figure "assets/img/ee615/ee615_design_00_circular_waveguide_antenna/figure-1.png" "0680e92972910c8523a0ca213986ac9006bc644244309ac99d930eafecbc1311" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee615/EE_615_Design_Project_00_Placzek_Presentation.pdf)
