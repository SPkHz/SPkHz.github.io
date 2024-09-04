{
  "title": "High-Pass Filter Measurement Techniques",
  "url": "/projects/ee319_lab_01_high_pass_filter/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "First-order RC high-pass filter characterization (theory vs. LTspice vs. WaveForms measurements) with MATLAB Bode magnitude/phase plots.",
  "topics": [
    "rc high-pass",
    "first-order filter",
    "bode magnitude",
    "phase response",
    "ltspice",
    "waveforms",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "19683917889536129",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "High-Pass Filter Measurement Techniques",
  "date": "2024-09-04T00:00:00-04:00",
  "preview": "assets/img/ee319/lab-01/hpf/thumbnail.jpg"
}

## Overview {#overview}
**Course:** EE-319 — EE Lab I (WNEU ECE)  
**Lab:** #01 — HPF Measurements  
**Tools:** Digilent WaveForms (Bode + Scope), LTspice, MATLAB

This lab builds and measures a **first-order high-pass filter** and compares:

- **Calculated** transfer-function expectations
- **LTspice** AC simulation
- **Measured** frequency response (10 Hz → 100 kHz) and time-domain spot checks

(Full lab report: [`EE_319_Lab01_HPF_Report.pdf`](/assets/img/ee319/lab-01/hpf/EE_319_Lab01_HPF_Report.pdf))

---

## Circuit {#circuit}
Component values (per lab spec):

- $$R_1 = 10~\text{k}\Omega$$
- $$R_2 = 10~\text{k}\Omega$$
- $$C_2 = 56~\text{nF}$$

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/hpf_schematic.png" "d01b26793128ca590162156144dbeccca2cc57b7cdcd75a768428ce09885b2bf" "eager" >}}
  </div>
</div>

### Transfer function (compact form) {#transfer-function-compact-form}
With output taken across $$R_2$$, the filter reduces to a standard 1st-order HPF:

$$
H(s)=\frac{V_o}{V_i}=\frac{s C_2 R_2}{1+sC_2(R_1+R_2)}
$$

Key metrics:

- High-frequency gain:
  $$
  A_{v(\text{HF})}=\lim_{\omega\to\infty}|H(j\omega)|=\frac{R_2}{R_1+R_2}=0.5 \Rightarrow -6.02~\text{dB}
  $$
- Corner (3 dB) frequency:
  $$
  f_L=\frac{1}{2\pi C_2 (R_1+R_2)}\approx 142.1~\text{Hz}
  $$

---

## Measurement workflow {#measurement-workflow}
1. Build the circuit on the bench.
2. Run WaveForms Bode Analyzer sweep: **10 Hz → 100 kHz** and export CSV.
3. Plot in MATLAB:
   - Magnitude $$20\log_{10}(|A_v(f)|)$$ (target display: **-30 to -5 dB**)
   - Phase $$\theta(f)$$ (target display: **0° to +90°**)
4. Extract:
   - $$A_{v(\text{HF})}$$ (linear and dB)
   - $$f_L$$ (measured -3 dB point relative to HF gain)
5. Capture time-domain scope traces at:
   - $$f=f_L$$
   - $$f=100~\text{kHz}$$
   - $$f=10~\text{Hz}$$

---

## Results {#results}
### Measured Bode sweep (WaveForms) {#measured-bode-sweep-waveforms}
<div class="row justify-content-sm-center">
  <div class="col-sm-12 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/bode_measured_waveforms.png" "047bc787ebf24a4f00ebb78556a17f509279c480216e1ffdd4b2c5578deb571a" "eager" >}}
  </div>
</div>

### Magnitude: LTspice vs measured (MATLAB) {#magnitude-ltspice-vs-measured-matlab}
<div class="row justify-content-sm-center">
  <div class="col-sm-12 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/bode_magnitude_sim_vs_meas.jpg" "33eb6219e0f2c46082e1dbbf8be94b34ee40c9a3b991f30279d73b10c5293cdc" "eager" >}}
  </div>
</div>

### Phase: measured (MATLAB) {#phase-measured-matlab}
<div class="row justify-content-sm-center">
  <div class="col-sm-12 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/bode_phase_measured.jpg" "eb0237ac0014064a2fa460ceda698a60645ca13dbb63bac91d6e11f3807bb021" "eager" >}}
  </div>
</div>

---

## Key parameters {#key-parameters}
| Parameter                   | Calculated | Simulated | Measured |
| --------------------------- | ---------: | --------: | -------: |
| $$A_{v(\text{HF})}$$ (mV/V) |   500.0000 |  499.9995 | 496.4600 |
| $$A_{v(\text{HF})}$$ (dB)   |    -6.0206 |   -6.0206 |  -6.0823 |
| $$f_L$$ (Hz)                |   142.1026 |  142.1023 | 136.8137 |

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/table_hpf_1.png" "2945378a99ae195503a2b8aa97665f876f414acc6218c3bce3bef4c2db18a1c8" "eager" >}}
  </div>
</div>

### Comparison tables (bench-check) {#comparison-tables-bench-check}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/table_calc_vs_sim.jpg" "30ae1ef9cc673fddbd5699bcc80eb810492d975f4160bfbeee002cca4367cd45" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee319/lab-01/hpf/table_calc_vs_meas.jpg" "f849f23771252d46ad61f0ade2050098e2f516df8c8e01c109e1737a42756582" "eager" >}}
  </div>
</div>

---

## Time-domain spot checks {#time-domain-spot-checks}
### At $$f=f_L \approx 136.8~\text{Hz}$$ {#at-ff_l-approx-1368texthz}
Near the corner frequency, the output magnitude is ~3 dB below the HF gain point and the phase is near 45°.

{{< figure "assets/img/ee319/lab-01/hpf/scope_fl_136hz.png" "6416dfa1e67ca6b778c9d6ad2586643fb961185d3a755fc48be0bb72349943d7" "eager" >}}

### At $$f=100~\text{kHz}$$ {#at-f100textkhz}
Well above $$f_L$$, the capacitor is effectively a short: $$V_o \approx 0.5V_i$$ and phase is near 0°.

{{< figure "assets/img/ee319/lab-01/hpf/scope_100khz.png" "70abf20ea47a45cd6b9a2f3a57b1275a1a2b2c3fe1d1b893c52e63aa8b3a82be" "eager" >}}

### At $$f=10~\text{Hz}$$ {#at-f10texthz}
Well below $$f_L$$, the capacitor blocks the signal: strong attenuation and phase lead.

{{< figure "assets/img/ee319/lab-01/hpf/scope_10hz.png" "0ccc1a8dc3c6d2fd5984ffc6fa6f07bf5b4e0f09990c8aff552b50d4316b1e0c" "eager" >}}

---

## Downloads / reproducibility {#downloads--reproducibility}
- **Report PDF:** [`EE_319_Lab01_HPF_Report.pdf`](/assets/img/ee319/lab-01/hpf/EE_319_Lab01_HPF_Report.pdf)
- **Source bundle (MATLAB + LTspice + measured data):** [`EE_319_Lab01_HPF_Source.zip`](/assets/img/ee319/lab-01/hpf/EE_319_Lab01_HPF_Source.zip)

Contents of the source bundle include:

- MATLAB script (`EE_319_Lab_01_HPF_Placzek.m`)
- LTspice schematics (`*.asc`)
- WaveForms projects (`*.dwf3work`)
- Measurement exports (`*.csv`)
