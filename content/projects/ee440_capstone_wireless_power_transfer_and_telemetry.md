{
  "title": "Wireless Power Transfer and Telemetry for Battery-less Medical Implantable Devices",
  "url": "/projects/ee440_capstone_wireless_power_transfer_and_telemetry/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A proof of concept that separates inductive power transfer from reflected Bluetooth Low Energy telemetry.",
  "date": "2026-04-22T12:00:00-04:00",
  "topics": [
    "rf",
    "telemetry",
    "capstone"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Wireless Power Transfer and Telemetry for Battery-less Medical Implantable Devices",
  "preview": "assets/img/ee440/ee440_capstone_wireless_power_transfer_and_telemetry/figure-1.png"
}

## Overview {#overview}
**Course:** EE-436 / EE-440 — Senior Design and Master’s Thesis Continuation  
**Project:** Senior Design Capstone  
**Author:** Steven Placzek  
**Date:** 2026-04-22  
**Tools:** HFSS, ADS, Momentum, and KiCad

**Faculty Advisor:** Dr. Burke  
**Co-advisor:** Dr. Magotra

The prototype separates the power and communication paths. An external coil supplies power at 13.56 MHz. The receive coil and rectifier convert that energy to direct current. An external reader supplies a 2.4 GHz carrier, and an RF switch changes the antenna load so the reader can detect the reflected data.

An assembled prototype was received after fabrication. Planned work includes testing and characterizing both the power-transfer and backscatter functions.

## Verification and open items {#verification-and-open-items}

The poster reports five passing verification gates and two still open. It presents the design as a simulation-led, block-level proof of concept. Tests at implant-relevant depth and a phone-visible demonstration remain open.

| Verification gate | Threshold | Reported result | Status |
| --- | --- | --- | --- |
| Control-rail droop | At most 100 mV | 40.4 mV | Pass |
| Reflection contrast | At least 0.2 | 0.3059 | Pass |
| RF return loss | At least 10 dB | 10.10 dB | Pass |
| Coil linked power | At least 40% | 23.9% in simulation | Open |
| External clock supply | At least 1.9 V at 26.4 mA | Rail drops under the clock load | Open |

{{< figure "assets/img/ee440/ee440_capstone_wireless_power_transfer_and_telemetry/figure-1.png" "f9c056439be73f083c9266ed7de5f872e8eb64157efe7d6eb22a5999000f6b85" >}}

## Download {#download}
[Download the poster](/assets/pdf/ee440/Burke_Placzek_EE_440_WPT_and_Data_Telemetry_for_IMDs__Poster.pdf)
