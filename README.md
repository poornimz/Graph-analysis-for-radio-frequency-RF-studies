# RF Inter-Satellite Link (60 GHz) & EDFA Gain Simulation

MATLAB simulation suite analyzing 60 GHz ($\lambda = 0.005\text{ m}$) RF inter-satellite link (ISL) trade-offs—based on *The Study on RF Inter-Satellite Links*—alongside a simplified 1550 nm Erbium-Doped Fiber Amplifier (EDFA) single-pass gain model for optical comparison.

---

## Table of Contents
- [Overview](#overview)
- [Theoretical Background & Equations](#theoretical-background--equations)
- [Simulation Parameters](#simulation-parameters)
- [Script Breakdown](#script-breakdown)
- [Prerequisites & Usage](#prerequisites--usage)
- [Known Issues & Suggested Fixes](#known-issues--suggested-fixes)
- [References](#references)

---

## Overview

The repository contains two complementary sets of MATLAB scripts:

1. **60 GHz RF Inter-Satellite Link Budget (`g1.m`, `g2.m`, `g3.m`)**
   Evaluates how transmit power ($P_t$), symmetric aperture antenna radius ($R$), communication distance ($r$), and achievable data rate ($R_b$) trade off under a fixed link margin and required $E_b/N_0$.
2. **Optical EDFA Single-Pass Gain (`g5.m`)**
   Models single-pass gain of a 500 ppm Erbium-Doped Fiber Amplifier pumped at `976 nm` across varying pump powers, fiber lengths, and signal wavelengths (`1440–1620 nm`).

---

## Theoretical Background & Equations

### 1. RF Link Budget (`g1.m`–`g3.m`)
The RF scripts solve the logarithmic link budget equation (assuming symmetric transmit/receive circular aperture antennas of radius $R$):

$$R_b\text{ (dB-bps)} = P_t\text{ (dBW)} + 40\log_{10}(R) - 20\log_{10}(r) - 20\log_{10}(\lambda) + 194.5 - \left(\frac{E_b}{N_0}\right)_{\text{dB}} - M_{\text{dB}}$$

Rearranged to solve for maximum communication distance $r$ (in meters) at a target data rate (`g1.m`):

$$r = 10^{\frac{P_t\text{ (dBW)} + 40\log_{10}(R) - 20\log_{10}(\lambda) + 194.5 - (E_b/N_0)_{\text{dB}} - 10\log_{10}(R_b) - M_{\text{dB}}}{20}}$$

> **Modulation Note:** The required $E_b/N_0 = 4.4\text{ dB}$ is characteristic of **FEC-coded BPSK** (or **coded QPSK**, as both share the same theoretical $E_b/N_0$ vs. BER curve) rather than uncoded BPSK (which requires $\sim 9.6\text{ dB}$ at $\text{BER} = 10^{-5}$).

### 2. Analytical EDFA Gain (`g5.m`)
`EDFASinglePassGain_Analytical` computes gain in dB using the simplified analytical relation:

$$G_{\text{dB}}(P_p, \lambda) = \frac{\eta \, P_p \, \ln(\lambda / 980)}{L + \text{loss}}$$

where $\eta = 0.8$ is the efficiency coefficient, $P_p$ is pump power (mW), $\lambda$ is signal wavelength (nm), and $L$ is fiber length (m).

---

## Simulation Parameters

| Parameter | Symbol | Value(s) | Used In |
| :--- | :---: | :--- | :--- |
| Carrier wavelength (60 GHz) | $\lambda$ | `0.005 m` | `g1.m`, `g2.m`, `g3.m` |
| Required $E_b/N_0$ | $E_b/N_0$ | `4.4 dB` | `g1.m`, `g2.m`, `g3.m` |
| Link margin | $M$ | `12 dB` | `g1.m`, `g2.m`, `g3.m` |
| Constant offset | — | `194.5` | `g1.m`, `g2.m`, `g3.m` |
| Target data rate | $R_b$ | `10 Mbps` (`10e6 bps`) | `g1.m` |
| Transmit power | $P_t$ | `0.1–100 W` (`g1`), `20 W / 13 dBW` (`g2`), `0–40 dBW` (`g3`) | `g1.m`, `g2.m`, `g3.m` |
| Antenna radius | $R$ | `0.01–5.01 m` (`g1`), `0.3–0.6 m` (`g2`), `0.4 m` (`g3`) | `g1.m`, `g2.m`, `g3.m` |
| EDFA pump wavelength | — | `976 nm` | `g5.m` |
| EDFA pump power | $P_p$ | `0–200 mW` | `g5.m` |
| Fiber lengths | $L$ | `0.5, 1.0, 2.0, 5.0 m` | `g5.m` |
| Optical wavelength sweep | $\lambda$ | `1440–1620 nm` (step `5 nm`) | `g5.m` |

---

## Script Breakdown

| Script | X-Axis | Y-Axis | Swept Curve Series |
| :--- | :--- | :--- | :--- |
| **`g1.m`** | Antenna Radius (`0.01` to `~5 m`, log-spaced) | Communication Distance | $P_t \in \{0.1, 5, 10, 20, 100\}\text{ W}$ |
| **`g2.m`** | Communication Distance (`1,000` to `10,000 m`) | Data Rate (`dB-bps`) | $R \in \{0.3, 0.4, 0.5, 0.6\}\text{ m}$ |
| **`g3.m`** | Transmit Power (`0` to `40 dBW`) | Data Rate (`dB-bps`) | $r \in \{5000, 6000, 7000, 8000\}\text{ km}$ |
| **`g5.m`** *(top)* | Pump Power (`0` to `200 mW` at `976 nm`) | Single-Pass Gain (`dB` at `1550 nm`) | $L \in \{0.5, 1.0, 2.0, 5.0\}\text{ m}$ |
| **`g5.m`** *(bottom)* | Wavelength (`1440` to `1620 nm`) | Gain (`dB` for $L = 2.0\text{ m}$) | $P_p \in \{50, 100, 150, 200\}\text{ mW}$ |

---

## Prerequisites & Usage

* **Software:** MATLAB (R2016b or later required for local functions inside `.m` scripts).

### Running the RF Link Scripts
```matlab
g1   % Distance vs. Antenna Radius
g2   % Data Rate vs. Distance
g3   % Data Rate vs. Transmit Power
