# Theoretical Background

## 1. Signal Generation

A cosine signal can be represented as:

\[
x(t)=\cos(2\pi ft)
\]

where `f` is the signal frequency in hertz.

For this experiment:

\[
x(t)=\cos(2\pi 100t), \quad y(t)=\cos(2\pi 50t)
\]

## 2. Product of Two Cosine Signals

The generated product is:

\[
z(t)=x(t)y(t)
\]

Using the product-to-sum identity:

\[
\cos A\cos B=\frac{1}{2}[\cos(A-B)+\cos(A+B)]
\]

Thus:

\[
z(t)=\frac{1}{2}[\cos(2\pi 50t)+\cos(2\pi 150t)]
\]

The product contains components at 50 Hz and 150 Hz.

## 3. Continuous-Looking and Discrete-Time Plots

The first script samples the signals at 1000 samples per second over 2 seconds and uses `plot()` to connect sample points. The result looks continuous, but it is still sampled data.

The second script uses sample indices `n = 0:30`, giving 31 samples, and `stem()` to show each sample separately.

## 4. Interpretation

- `plot()` is commonly used to visualize sampled signals with connected lines.
- `stem()` emphasizes individual discrete-time samples.
- `x .* y` performs element-by-element multiplication.
- `soundsc(z,fs)` plays the product signal with automatic amplitude scaling.
