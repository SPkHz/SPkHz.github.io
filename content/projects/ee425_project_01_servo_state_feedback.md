{
  "title": "State-Feedback Pole-Placement Control of a DC Servo Motor",
  "url": "/projects/ee425_project_01_servo_state_feedback/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A pole-placement design for a position servo, checked against the original proportional controller and its motor command.",
  "date": "2026-04-27T12:00:00-04:00",
  "topics": [
    "control systems",
    "state-space"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "1",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "State-Feedback Pole-Placement Control of a DC Servo Motor",
  "preview": "assets/img/ee425/ee425_project_01_servo_state_feedback/figure-1.png"
}

## Overview {#overview}
**Course:** EE-425 — Linear Systems Theory  
**Project:** Project 01  
**Author:** Steven Placzek  
**Date:** 2026-04-27  
**Tools:** MATLAB and Simulink

The report models the motor with position and angular velocity as states. It uses position and tachometer voltages to relate the mathematical state-feedback gains to the physical measured signals. The desired poles come from an overshoot target and a peak-time target chosen with the simulated motor command in view.

## Design requirements {#design-requirements}

| Requirement | Design basis |
| --- | --- |
| Pre-amplifier setting | 1 |
| Model | Position and angular velocity |
| Controller | Full-state feedback, compared with original proportional feedback |
| Verification | Simulated response and motor input voltage |

## Pole placement and response {#pole-placement-and-response}

With plant matrices and the selected state-feedback gain, the model uses the closed-loop state matrix

$$A_c = A - BK.$$

The original and final responses are normalized to their final value. The settling time measured in the simulation is distinct from the analytical second-order estimate of 0.055485 s.

| Controller | Overshoot (%) | Simulated settling time (s) |
| --- | ---: | ---: |
| Original proportional feedback | 3.843120 | 0.177531 |
| Final full-state feedback | 1.000000 | 0.045553 |

{{< figure "assets/img/ee425/ee425_project_01_servo_state_feedback/figure-1.png" "253540ffd6af56f8625fc60d47ed2e6d80a1ecb68c0bd6a3029db6f9db424674" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee425/EE425_Project_01_Placzek.pdf)
