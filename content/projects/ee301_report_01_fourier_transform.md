{
  "title": "Fourier Transform Applications for Signal Analysis in Electrical Engineering",
  "url": "/projects/ee301_report_01_fourier_transform/",
  "layout": "fullpage",
  "collection": "projects",
  "description": "Fourier Transform applications across audio, ECG, imaging, SDR spectrum analysis, and vibration diagnostics (MATLAB-based examples).",
  "topics": [
    "fourier transform",
    "spectrum analysis",
    "ecg signal",
    "imaging",
    "sdr",
    "vibration diagnostics",
    "matlab"
  ],
  "groups": [
    "coursework"
  ],
  "toc": false,
  "importance": "646198750871173",
  "inline": false,
  "featured": false,
  "old_heading": "",
  "nav_title": "Fourier Transform Applications for Signal Analysis in Electrical Engineering",
  "preview": "assets/img/ee301/ee301-ft-banner.jpg"
}

## Overview {#overview}
**Course:** EE-301 Signals and Systems
**Project:** Project 01 - Fourier Transform Applications for Signal Analysis in Electrical Engineering
**Author:** Steven Placzek
**Date:** 2024-11-27 10:11 AM

This project explores the Fourier Transform as a practical engineering tool: converting time-domain complexity into frequency-domain structure so signals can be analyzed, filtered, and interpreted. The report walks through four application areas, with MATLAB-style examples and supporting figures:

- **Signal analysis** (audio spectra, ECG frequency content + filtering)
- **Image processing** (frequency-domain representations, DCT vs FT context, MRI reconstruction)
- **Software-defined radio** (spectrum/waterfall views, LTE-style spectral content)
- **Mechanical diagnostics** (FFT-based vibration analysis)

---

## 1. Signal Analysis (Audio + ECG) {#1-signal-analysis-audio--ecg}
<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/audio_spectrum.png" "36870754e6657fda1525e646496b697fa05de16419f051a4489ceca959316f4d" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/ecg_time.png" "76842ce4d476a376f9237e9ddeaa4bef6d514d65b0361e41359ce4352c5a3f44" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/ecg_spectrum_filtered.png" "7c96fcdac19e9d6462ae4f1acc7a2cfa6a2ff2ddb7212565a0b9e20f72546082" "eager" >}}
  </div>
</div>

<div class="caption">
  Fourier analysis reveals dominant tones in audio and separates ECG fundamentals from interference/noise, enabling frequency-domain filtering and time-domain reconstruction.
</div>

---

## 2. Image Processing (Compression + MRI Reconstruction) {#2-image-processing-compression--mri-reconstruction}
<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/image_processing_dct.png" "424be89891377829ff1fcd167296d224cd625b4b549dfebff78dfe512619cce6" "eager" >}}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/mri_reconstruction.png" "bdb1d915f639ed67e9515d21c9cb43baaae1d3eab766a3e56a3c05a6185a7e4e" "eager" >}}
  </div>
</div>

<div class="caption">
  Compression leverages frequency-domain energy compaction (DCT as a close relative), while MRI reconstruction relies on Fourier structure to recover spatial-domain anatomy from frequency-domain measurements.
</div>

---

## 3. Software-Defined Radio (Spectrum + Waterfall) {#3-software-defined-radio-spectrum--waterfall}
Fourier tools are the backbone of SDR spectrum visibility: FFT-based displays make RF occupancy measurable (and actionable) in real time.

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/wifi_spectrum_waterfall.png" "841692eb6030a4acf2bb6f924f0563e4e9bd6e9313c087db7005d04cfe14b5d6" "eager" >}}
  </div>
</div>

<div class="caption">
  Waterfall + spectrum views show signal activity over time and frequency, where peaks correspond to transmitters sharing the band.
</div>

<div class="row">
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/lte_downlink_waterfall.png" "d9dc5dfdfddb9033001e6d163629808fb63089c38d60630646d4faf37b1c100f" "eager" >}}
  </div>
  <div class="col-sm mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/lte_spectrum.png" "fdee02595cfd7c4d3abe556d63f6b5947784a40560d14708a1a61eec75a84960" "eager" >}}
  </div>
</div>

<div class="caption">
  LTE-style spectral structure can be modeled and visualized using FFT-based analysis, mirroring what real RF receivers compute internally.
</div>

---

## 4. Mechanical Diagnostics (Vibration FFT) {#4-mechanical-diagnostics-vibration-fft}
<div class="row justify-content-sm-center">
  <div class="col-sm-8 mt-3 mt-md-0">
    {{< figure "assets/img/ee301/fourier_transform_project_01/bridge_fft_code.png" "b57714192174b580440bf00c0ffb9c9f69ff26d9fa7c98500c1d60f60a1f7a75" "eager" >}}
  </div>
</div>

<div class="caption">
  Vibration signals can be decomposed into resonant components; peaks in the spectrum map to forcing terms (wind/traffic) and potential fatigue-related content.
</div>

---

## Files {#files}
- Full report PDF (source document): `assets/pdf/ee301/fourier_transform_project_01/EE_301_FT-Project_01_Placzek.pdf`
