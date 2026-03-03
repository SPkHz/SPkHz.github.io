{
  "title": "Seventh-Order Stepped-Impedance Chebyshev Lowpass Filter",
  "url": "/projects/ee414_design_01_stepped_impedance_lowpass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A Chebyshev lowpass design compared as a lumped ladder, stepped transmission lines, and microstrip circuit and layout models.",
  "date": "2026-03-03T12:00:00-05:00",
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
  "nav_title": "Seventh-Order Stepped-Impedance Chebyshev Lowpass Filter",
  "preview": "assets/img/ee414/ee414_design_01_stepped_impedance_lowpass_filter/figure-1.png"
}

## Overview {#overview}
**Course:** EE-414 — Microwave Engineering  
**Project:** Design Project 01  
**Author:** Steven Placzek  
**Date:** 2026-03-03  
**Tools:** ADS and Momentum

The design translates a shunt-first Chebyshev ladder into alternating low- and high-impedance lines. The presentation follows the same filter through an ideal transmission-line model, a microstrip circuit, and a layout-level electromagnetic simulation.

## Requirements {#requirements}

| Requirement | Target |
| --- | --- |
| Response and order | Chebyshev I lowpass, order 7 |
| Passband edge | 8 GHz |
| Stopband edge | 12 GHz |
| Reference impedance | 50 Ω |
| Passband insertion loss | At most 0.2 dB |
| Passband return loss | At least 22 dB |
| Stopband attenuation | At least 25 dB |

## From ladder to microstrip {#from-ladder-to-microstrip}

The low-impedance line sections represent the shunt capacitors; the high-impedance sections represent the series inductors. After tuning the line angles, the design uses the guided wavelength of each synthesized section to convert its electrical length to a physical length:

$$L = \frac{\theta}{360^{\circ}}\lambda_g$$

The circuit model then adds the microstrip step discontinuities. The Momentum layout model includes conductor and dielectric losses.

## Simulated performance {#simulated-performance}

| Model | Passband insertion loss (dB) | Passband return loss (dB) | Stopband attenuation (dB) |
| --- | ---: | ---: | ---: |
| Lumped ladder | 0.020 | 23.37 | 29.15 |
| Tuned microstrip circuit | 0.338 | 22.22 | 21.12 |
| Momentum layout model | 1.520 | 9.03 | 30.36 |

The lumped simulation meets all three loss targets. The tuned circuit model meets the return-loss target, while the layout simulation meets the stopband target. The presentation attributes the increase in loss in part to the narrow high-impedance lines.

{{< figure "assets/img/ee414/ee414_design_01_stepped_impedance_lowpass_filter/figure-1.png" "bac573041b4607bad96b8a88190c0a1dbb0257e883824011d4dff24519918290" >}}

{{< figure "assets/img/ee414/ee414_design_01_stepped_impedance_lowpass_filter/figure-2.png" "0ab03bdf80e27e8088d80fa29a1eba31e42dd71cc822493aabd0ad2ff656d395" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee414/EE_414_Design_Project_01_Presentation_Placzek.pdf)
