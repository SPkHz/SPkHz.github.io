{
  "title": "8 GHz Coupled-Line Bandpass Filter on Duroid 6010",
  "url": "/projects/ee414_design_02_coupled_line_bandpass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A Chebyshev coupled-line filter compared from lumped synthesis through optimized microstrip simulation.",
  "date": "2026-03-18T12:00:00-04:00",
  "topics": [
    "rf",
    "filters"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "8 GHz Coupled-Line Bandpass Filter on Duroid 6010",
  "preview": "assets/img/ee414/ee414_design_02_coupled_line_bandpass_filter/figure-1.png"
}

## Overview {#overview}
**Course:** EE-414 — Microwave Engineering  
**Project:** Design Project 02  
**Author:** Steven Placzek  
**Date:** 2026-03-18  
**Tools:** ADS and LineCalc

The design starts with a seventh-order Chebyshev prototype and transforms the lumped elements into a bandpass network. The prototype values then determine the J-inverters and the even- and odd-mode impedances of the coupled lines. LineCalc converts those impedances to microstrip dimensions on Rogers Duroid 6010.

## Requirements {#requirements}

| Requirement | Target |
| --- | --- |
| Passband | 7.6 to 8.4 GHz |
| Reference impedance | 50 Ω |
| Maximum insertion loss | 0.5 dB |
| Minimum return loss | 22 dB |
| Lower stopband rejection | At least 40 dB at and below 7.25 GHz |
| Upper stopband rejection | At least 50 dB at and above 9.0 GHz |

## Simulation comparison {#simulation-comparison}

The presentation compares the lumped prototype, ideal coupled lines, the untuned MCFIL model, and the optimized microstrip model. Its center-frequency comparison separates the effect of optimization on return loss from the insertion loss that remains.

| Model | Insertion loss (dB) | Return loss (dB) |
| --- | ---: | ---: |
| Lumped | 0.028 | 22.00 |
| Ideal coupled lines | 0.279 | 12.06 |
| Untuned MCFIL | 2.16 | 13.27 |
| Optimized microstrip | 1.72 | 27.34 |

The optimization shortens sections to compensate for the difference in even- and odd-mode phase velocities. The optimized model recovers the return-loss target at the center frequency, while insertion loss remains above the target. The presentation identifies conductor and dielectric loss as limiting the physical realization.

{{< figure "assets/img/ee414/ee414_design_02_coupled_line_bandpass_filter/figure-1.png" "29ce984ec781bda1c65d26d52ca95804d83a738273e6ce90988694f8cf8a47b6" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee414/EE_414_Design_Project_02_Presentation_Placzek.pdf)
