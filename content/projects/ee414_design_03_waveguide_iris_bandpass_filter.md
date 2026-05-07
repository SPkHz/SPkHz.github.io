{
  "title": "WR42 Waveguide Inductive-Iris Bandpass Filter",
  "url": "/projects/ee414_design_03_waveguide_iris_bandpass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A waveguide filter synthesized from a Chebyshev prototype and checked with lossless and copper full-wave models.",
  "date": "2026-05-07T12:00:00-04:00",
  "topics": [
    "rf",
    "filters",
    "waveguide"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "WR42 Waveguide Inductive-Iris Bandpass Filter",
  "preview": "assets/img/ee414/ee414_design_03_waveguide_iris_bandpass_filter/figure-1.png"
}

## Overview {#overview}
**Course:** EE-414 — Microwave Engineering  
**Project:** Design Project 03  
**Author:** Steven Placzek  
**Date:** 2026-05-07  
**Tools:** MATLAB and HFSS

The fifth-order Chebyshev prototype supplies the inverter targets for a WR42 waveguide filter. A single-iris sweep maps the targets to physical iris gaps. The associated phase interpolation supplies the resonator spacings for the full two-port geometry.

## Requirements {#requirements}

| Requirement | Value |
| --- | --- |
| Geometric center frequency | 22.0000 GHz |
| Bandwidth input | 1.0000 GHz |
| Passband return loss | At least 26.0 dB |
| Low-side rejection | At least 20.0 dB at and below 21.0000 GHz |
| High-side rejection | At least 35.0 dB at and above 23.4000 GHz |
| Metal iris thickness | 1.0000 mm |

## Prototype and full-wave results {#prototype-and-full-wave-results}

The prototype passes the mask. Both full-wave exports show strong matching at the center frequency, while their minimum in-band return loss and high-stop rejection miss the specified targets. The copper model adds 0.1289 dB of center-frequency insertion loss relative to the perfect-conductor model.

| Case | Minimum return loss (dB) | Low-stop attenuation (dB) | High-stop attenuation (dB) |
| --- | ---: | ---: | ---: |
| Prototype | 26.00 | 26.37 | 39.94 |
| Perfect conductor | 24.11 | 28.42 | 33.64 |
| Copper | 23.60 | 28.36 | 33.70 |

{{< figure "assets/img/ee414/ee414_design_03_waveguide_iris_bandpass_filter/figure-1.png" "79042b8b4645639ca724c47ab51606c8ddebbd6103dbd2746513d3b53668d534" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee414/EE414_Design_Project_03_Placzek_Presentation.pdf)
