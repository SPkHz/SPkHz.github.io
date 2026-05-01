{
  "title": "Full-State Observer Design for a DC Servo Motor",
  "url": "/projects/ee425_project_02_servo_state_observer/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "A full-order servo observer verified with signed inputs and a noisy measured output.",
  "date": "2026-05-01T12:00:00-04:00",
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
  "nav_title": "Full-State Observer Design for a DC Servo Motor",
  "preview": "assets/img/ee425/ee425_project_02_servo_state_observer/figure-1.png"
}

## Overview {#overview}
**Course:** EE-425 — Linear Systems Theory  
**Project:** Project 02  
**Author:** Steven Placzek  
**Date:** 2026-05-01  
**Tools:** MATLAB and Simulink

The observer estimates the motor's position and velocity from the measured output and known input. The feedback law uses the estimated state in place of the true state. The observer poles are selected to make the estimate converge faster than the controller transient while limiting sensitivity to measured-output noise.

## Verification requirements {#verification-requirements}

| Requirement | Reported check |
| --- | --- |
| Estimate the full state | Justify response criteria and verify the observer poles |
| Implement the existing feedback law | Use estimated states in the simulation |
| Test the observer | Apply positive and negative inputs |
| Assess measurement noise | Add noise to the observed output and compare estimation errors |

## Error dynamics and test results {#error-dynamics-and-test-results}

In the noise-free derivation, the estimation error obeys

$$\dot e = (A-LC)e.$$

The noise-free cases converge to negligible final estimation errors. The noisy case retains more error because the correction term receives the noisy measurement.

| Test case | Maximum velocity estimation error (rad/s) | Maximum motor command (V) |
| --- | ---: | ---: |
| Positive pulse | 7.049 | 6.829 |
| Negative pulse | 7.049 | 6.870 |
| Noisy positive pulse | 17.122 | 6.935 |

{{< figure "assets/img/ee425/ee425_project_02_servo_state_observer/figure-1.png" "b6b7a85d72e38658bfb94e40334eb874e976a0b93ee8d4cb84c70e41f64dfe9b" >}}

## Download {#download}
[Download the project document](/assets/pdf/ee425/EE425_Project_02_Observer_Report.pdf)
