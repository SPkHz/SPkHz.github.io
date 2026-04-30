{
  "title": "Multi-Section Quarter-Wave Impedance Transformer",
  "url": "/projects/ee414_design_04_quarter_wave_impedance_transformer/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Butterworth and Chebyshev matching networks compared with a microstrip verification of the Chebyshev design.",
  "date": "2026-04-30T12:00:00-04:00",
  "topics": [
    "rf",
    "impedance-matching"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Multi-Section Quarter-Wave Impedance Transformer",
  "preview": "assets/img/ee414/ee414_design_04_quarter_wave_impedance_transformer/figure-1.png"
}

## Overview {#overview}
**Course:** EE-414 — Microwave Engineering  
**Project:** Design Project 04  
**Author:** Steven Placzek  
**Date:** 2026-04-30  
**Tools:** MATLAB and ADS

This transformer matches a 50 Ω source to a 100 Ω load. The ideal transmission-line synthesis compares a maximally flat Butterworth response with an equal-ripple Chebyshev response. The Chebyshev design needs fewer sections and is the one carried into the microstrip simulation.

## Requirements {#requirements}

| Requirement | Value |
| --- | --- |
| Source impedance | 50 Ω |
| Load impedance | 100 Ω |
| Center frequency | 8 GHz |
| Minimum bandwidth | 6.4 GHz |
| Minimum return loss | 30 dB |
| Microstrip substrate | Duroid 6010LM |

## Bandwidth and retuning {#bandwidth-and-retuning}

The initial and step-discontinuity baseline microstrip variants fall short on bandwidth. Retuning the Chebyshev design brings both the plain and explicit-discontinuity models above the bandwidth target. The comparison uses the source and load impedances from the specification.

| Design | Bandwidth at the return-loss threshold |
| --- | ---: |
| Ideal Butterworth | 6.75 GHz |
| Ideal Chebyshev | 6.94 GHz |
| Retuned microstrip | 7.716 GHz |
| Retuned microstrip with explicit steps | 7.668 GHz |

{{< figure "assets/img/ee414/ee414_design_04_quarter_wave_impedance_transformer/figure-1.png" "5753ab2772a46edf2cda2acfa3c8093691403c8d978e5a66935e7585f4bf75fc" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee414/EE_414_Design_Project_04_Placzek_Presentation.pdf)
