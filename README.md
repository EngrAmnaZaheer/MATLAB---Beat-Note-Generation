# MATLAB: Continuous-Time & Discrete-Time Signals – Beat Note Generation

A Digital Signal Processing (DSP) project demonstrating the generation of two cosine signals at different frequencies, their multiplication, and comparison of continuous-looking and discrete-time representations in MATLAB.

## Project Overview

This project generates:
- A 100 Hz cosine signal.
- A 50 Hz cosine signal.
- Their pointwise product, often described in this exercise as a beat-note signal.

The project visualizes the signals using MATLAB's `plot()` and `stem()` functions and optionally plays the product signal using `soundsc()`.

## Parameters

| Parameter | Value |
|---|---:|
| Sampling frequency (`fs`) | 1000 Hz |
| Sampling interval (`Ts`) | 0.001 s |
| Signal 1 frequency (`f1`) | 100 Hz |
| Signal 2 frequency (`f2`) | 50 Hz |
| Continuous-looking time range | 0 to 2 s |
| Discrete sample indices | 0 to 30 (31 samples) |

## Mathematical Background

The two input signals are:

\[
x(t)=\cos(2\pi 100t)
\]

\[
y(t)=\cos(2\pi 50t)
\]

The product is:

\[
z(t)=x(t)y(t)
\]

Using the product-to-sum identity:

\[
\cos A\cos B=\frac{1}{2}[\cos(A-B)+\cos(A+B)]
\]

Therefore:

\[
z(t)=\frac{1}{2}[\cos(2\pi 50t)+\cos(2\pi 150t)]
\]

The product contains frequency components at 50 Hz and 150 Hz.

## Repository Structure

```text
MATLAB-Beat-Note-Generation/
├── README.md
├── continuous_beat_note.m
├── discrete_beat_note.m
├── combined_beat_note.m
├── images/
│   ├── continuous_signals.png
│   ├── discrete_signals.png
│   └── beat_note_product.png
└── docs/
    └── theoretical_background.md
```

## Result Images

### Continuous-Looking Representation

![Continuous-time signal plots](images/continuous_signals.png)

### Discrete-Time Representation

![Discrete-time signal plots](images/discrete_signals.png)

### Beat-Note Product Signal

![Beat-note product](images/beat_note_product.png)

## How to Run

1. Download or clone this repository.
2. Open the folder in MATLAB.
3. Run `combined_beat_note.m` to generate both figures and play the product signal.
4. Alternatively, run `continuous_beat_note.m` or `discrete_beat_note.m` individually.

## Important DSP Note

The first section uses sampled data with `plot()`, so it appears continuous but is not mathematically continuous-time. The second section uses 31 samples and `stem()` to emphasize the discrete-time sequence.

The product is a two-tone signal containing 50 Hz and 150 Hz components. It is useful for demonstrating signal multiplication and the product-to-sum trigonometric identity.

## Tools & Concepts

- MATLAB
- Digital Signal Processing (DSP)
- Cosine signal generation
- Sampling and discrete-time sequences
- Signal multiplication
- Product-to-sum identity
- Time-domain visualization


### MATLAB Low-Sampled Output

The following image is the actual MATLAB figure screenshot supplied for this project. It shows the three continuous-looking plots produced by the low sampled code over the full 0–2 second interval.

![MATLAB low-sampled output](images/matlab_low_sampled_output.png)

**Visualization note:** The original continuous-looking plots use `fs = 1000 Hz` over 2 seconds (2001 plotted samples). For a less crowded view of individual discrete-time samples, the discrete-time example uses `n = 0:30` (31 samples) and `stem()`. This shorter discrete sequence is intended to make individual sample values easier to inspect; it does not change the parameters of the original continuous-looking example.

### Author 
Engr.Amna Zaheer
