# Speech Enhancement using FIR and IIR bandpass filters
Speech enhancement system in MATLAB comparing FIR and IIR bandpass filters.




# Speech Enhancement Using Digital Signal Processing (MATLAB)

A MATLAB-based Digital Signal Processing (DSP) system that isolates and restores human speech from noisy audio recordings. It simulates high-frequency tonal interference and broadband noise, then implements and benchmarks **FIR** and **IIR** digital bandpass filters across time-domain, frequency-domain, and Z-plane stability metrics.

---

## Features & Processing Pipeline

1. **Signal Acquisition & Preprocessing** – Loads `clean_speech.wav`, converts stereo to mono, removes DC offset, normalizes peak amplitude to `0.9`, and demonstrates the Nyquist–Shannon sampling theorem and aliasing via 6× downsampling.
2. **Noise Injection & FFT Analysis** – Corrupts clean speech with sinusoidal whistle tones (`6,000 Hz` and `7,500 Hz`) and Gaussian white noise, then locates the interference spikes using Fast Fourier Transform (FFT).
3. **FIR Bandpass Filtering** – Designs a **150th-order Hamming-window FIR bandpass filter** (`250–3,200 Hz`) using `fir1()` and applies linear-phase convolution (`conv()`).
4. **IIR Butterworth Filtering** – Designs a **6th-order Butterworth IIR bandpass filter** (`250–3,200 Hz`, 12th-order bandpass) using `butter()` and `filter()`, with Z-plane pole-zero stability verification (`zplane()`).
5. **Performance Benchmarking** – Evaluates and compares noisy, FIR-filtered, and IIR-filtered outputs via Time-Domain SNR, high-frequency spectral attenuation (`> 4 kHz`), and an 8-panel comparison dashboard.

---

## Filter Specifications & Results

| Parameter / Metric | FIR Filter (Hamming) | IIR Filter (Butterworth) |
| :--- | :--- | :--- |
| **Passband** | 250 – 3,200 Hz | 250 – 3,200 Hz |
| **Filter Order** | 150 (151 coefficients) | 6 prototype / 12 bandpass (13 num + 13 den) |
| **Phase Response** | Strictly Linear | Non-Linear |
| **Stability** | Inherently Stable | Conditional (All poles verified inside unit circle) |
| **High-Freq Noise Removed (> 4 kHz)** | **98.96%** | **98.73%** |

---

## Prerequisites

* **MATLAB**
* **Signal Processing Toolbox** (`fir1`, `butter`, `freqz`, `zplane`)

---

## Usage

1. Clone or download the repository and open the folder in MATLAB.
2. Ensure `clean_speech.wav` is in the working directory.
3. Run the pipeline scripts in sequence:
   1. `Member1_Script.m` — Acquisition, normalization, and aliasing demo
   2. `Member2_Script.m` — Synthetic noise injection and FFT analysis
   3. `Member3_Script.m` — FIR bandpass filtering
   4. `Member4_Script.m` — IIR Butterworth filtering and pole-zero stability analysis
   5. `Member5_Script.m` — Final SNR/attenuation metrics and comparison plots

> **Note:** Avoid running `Voice_Recorder.m` unless you want to record a new sample, as it overwrites `clean_speech.wav`.

---

## Outputs

* **Audio Files:** `clean_speech.wav`, `downsampled_speech.wav`, `noisy_speech.wav`, `enhanced_FIR_speech.wav`, `enhanced_IIR_speech.wav`
* **Visualizations:** Time-domain waveforms, FFT spectra, FIR/IIR magnitude and phase responses, Z-plane pole-zero plots, and the final comparison dashboard.
