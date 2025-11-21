# Mathematical Formulas Reference - Lab 3

This document provides a quick reference for all mathematical formulas used in Lab 3.

---

## 1. Signal-Dependent Noise Model

**Linear Affine Model:**

$$\text{Var}(I_c) = a_c \cdot E[I_c] + b_c$$

Where:
- $I_c$ = intensity in color channel $c$ (R, G1, G2, or B)
- $\text{Var}(I_c)$ = variance of the noise
- $E[I_c]$ = expected value (mean) of the signal
- $a_c$ = slope (signal-dependent component)
- $b_c$ = intercept (signal-independent component, read noise)

**Interpretation:**
- $a_c > 0$: noise increases with signal (photon shot noise)
- $b_c > 0$: constant noise floor (readout electronics)

---

## 2. Variance Stabilizing Transformation (VST)

### 2.1 Forward Transform (Anscombe-like)

**Formula:**

$$T(I_c) = 2\sqrt{\frac{I_c}{a_c} + \frac{3}{8} + \frac{b_c}{a_c^2}}$$

**Purpose:** Transform signal-dependent variance to approximately constant variance ≈ 1

**Properties:**
- Input: $I_c \in [0, \infty)$
- Output: $T(I_c) \in [0, \infty)$
- After transformation: $\text{Var}(T(I_c)) \approx 1$ (constant)

**Special case:** When $a_c = 1$ and $b_c = 0$, reduces to classic Anscombe transform:
$$T(I) = 2\sqrt{I + \frac{3}{8}}$$

### 2.2 Inverse Transform

**Formula:**

$$T^{-1}(D) = a_c\left(\frac{1}{4}D^2 + \frac{1}{4}\sqrt{\frac{3}{2}}D^{-1} - \frac{11}{8}D^{-2} + \frac{5}{8}\sqrt{\frac{3}{2}}D^{-3} - \frac{1}{8} - \frac{b_c}{a_c^2}\right)$$

Where:
- $D$ = transformed (and possibly filtered) image
- $\sqrt{\frac{3}{2}} \approx 1.2247$

**Notes:**
- This is an approximate inverse, not exact
- Minimizes mean squared error
- Sufficient for practical image processing

---

## 3. Linear Regression for Noise Parameter Estimation

**Model to fit:**

$$y = a \cdot x + b$$

Where:
- $x$ = local mean values (from sliding window)
- $y$ = local variance values (from sliding window)
- $a, b$ = parameters to estimate (using least squares)

**MATLAB Implementation:**
```matlab
p = polyfit(x, y, 1);  % Returns [a, b]
a = p(1);
b = p(2);
```

---

## 4. Discrete Cosine Transform (DCT)

### 2D DCT (Forward)

For an $N \times N$ block $f(i,j)$:

$$F(u,v) = \alpha(u)\alpha(v) \sum_{i=0}^{N-1}\sum_{j=0}^{N-1} f(i,j) \cos\left[\frac{\pi u}{2N}(2i+1)\right] \cos\left[\frac{\pi v}{2N}(2j+1)\right]$$

Where:
$$\alpha(u) = \begin{cases}
\sqrt{\frac{1}{N}} & \text{if } u = 0 \\
\sqrt{\frac{2}{N}} & \text{if } u > 0
\end{cases}$$

### 2D Inverse DCT

$$f(i,j) = \sum_{u=0}^{N-1}\sum_{v=0}^{N-1} \alpha(u)\alpha(v) F(u,v) \cos\left[\frac{\pi u}{2N}(2i+1)\right] \cos\left[\frac{\pi v}{2N}(2j+1)\right]$$

**MATLAB Implementation:**
```matlab
F = dct2(block);      % Forward DCT
block = idct2(F);     % Inverse DCT
```

### Hard Thresholding

$$F_{\text{thresh}}(u,v) = \begin{cases}
F(u,v) & \text{if } |F(u,v)| \geq \lambda \\
0 & \text{if } |F(u,v)| < \lambda
\end{cases}$$

Where $\lambda$ is the threshold parameter.

---

## 5. Statistical Measures

### Local Mean (Sliding Window)

For window $W$ centered at pixel $(i,j)$:

$$\mu_{i,j} = \frac{1}{|W|} \sum_{(m,n) \in W} I(m,n)$$

### Local Variance (Sliding Window)

$$\sigma^2_{i,j} = \frac{1}{|W|} \sum_{(m,n) \in W} [I(m,n) - \mu_{i,j}]^2$$

Or equivalently:

$$\sigma^2_{i,j} = \frac{1}{|W|} \sum_{(m,n) \in W} I(m,n)^2 - \mu_{i,j}^2$$

---

## 6. Bilinear Interpolation

For interpolating a value at position $(x, y)$ from a grid:

$$f(x,y) = \frac{1}{(x_2-x_1)(y_2-y_1)} \times$$

$$\begin{bmatrix}
x_2 - x & x - x_1
\end{bmatrix}
\begin{bmatrix}
f(x_1, y_1) & f(x_1, y_2) \\
f(x_2, y_1) & f(x_2, y_2)
\end{bmatrix}
\begin{bmatrix}
y_2 - y \\
y - y_1
\end{bmatrix}$$

Where $(x_1, y_1), (x_2, y_1), (x_1, y_2), (x_2, y_2)$ are the four nearest grid points.

**MATLAB Implementation:**
```matlab
V_interp = interp2(X, Y, V, X_query, Y_query, 'linear');
```

---

## 7. Color Space Conversions

### RGB to HSV

**Hue (H):**

$$H = \begin{cases}
\text{undefined} & \text{if } C = 0 \\
60° \times \left(\frac{G-B}{C} \bmod 6\right) & \text{if } V = R \\
60° \times \left(\frac{B-R}{C} + 2\right) & \text{if } V = G \\
60° \times \left(\frac{R-G}{C} + 4\right) & \text{if } V = B
\end{cases}$$

**Saturation (S):**

$$S = \begin{cases}
0 & \text{if } V = 0 \\
\frac{C}{V} & \text{otherwise}
\end{cases}$$

**Value (V):**

$$V = \max(R, G, B)$$

Where:
- $C = V - \min(R, G, B)$ (chroma)
- $R, G, B \in [0, 1]$
- $H \in [0°, 360°)$, $S, V \in [0, 1]$

**MATLAB Implementation:**
```matlab
img_hsv = rgb2hsv(img_rgb);
img_rgb = hsv2rgb(img_hsv);
```

---

## 8. Histogram Equalization

**Cumulative Distribution Function (CDF):**

$$\text{CDF}(i) = \sum_{j=0}^{i} h(j)$$

Where $h(j)$ is the histogram (count of pixels with intensity $j$).

**Equalization Transform:**

$$g(i) = \text{round}\left(\frac{\text{CDF}(i) - \text{CDF}_{\min}}{N - \text{CDF}_{\min}} \times (L-1)\right)$$

Where:
- $N$ = total number of pixels
- $L$ = number of intensity levels (typically 256)
- $\text{CDF}_{\min}$ = minimum non-zero value of CDF

**Effect:** Spreads intensity values to use full dynamic range.

**MATLAB Implementation:**
```matlab
I_eq = histeq(I);
```

---

## 9. Bayer Pattern Indexing

For an image $I$ of size $H \times W$ with RGGB Bayer pattern:

**Red Channel:**
$$R(i, j) = I(2i-1, 2j-1), \quad i = 1, \ldots, \frac{H}{2}, \quad j = 1, \ldots, \frac{W}{2}$$

**Green1 Channel (odd rows, even cols):**
$$G_1(i, j) = I(2i-1, 2j), \quad i = 1, \ldots, \frac{H}{2}, \quad j = 1, \ldots, \frac{W}{2}$$

**Green2 Channel (even rows, odd cols):**
$$G_2(i, j) = I(2i, 2j-1), \quad i = 1, \ldots, \frac{H}{2}, \quad j = 1, \ldots, \frac{W}{2}$$

**Blue Channel:**
$$B(i, j) = I(2i, 2j), \quad i = 1, \ldots, \frac{H}{2}, \quad j = 1, \ldots, \frac{W}{2}$$

---

## 10. White Balance (Gray World)

**Normalization by Maximum:**

$$R_{\text{wb}} = \frac{R}{\max(R)}, \quad G_{\text{wb}} = \frac{G}{\max(G)}, \quad B_{\text{wb}} = \frac{B}{\max(B)}$$

**Alternative (Gray World Assumption):**

$$R_{\text{wb}} = R \times \frac{\mu_{\text{gray}}}{\mu_R}, \quad G_{\text{wb}} = G \times \frac{\mu_{\text{gray}}}{\mu_G}, \quad B_{\text{wb}} = B \times \frac{\mu_{\text{gray}}}{\mu_B}$$

Where:
$$\mu_{\text{gray}} = \frac{\mu_R + \mu_G + \mu_B}{3}$$

---

## 11. Useful Identities

**For Poisson Distribution:**
$$\text{Var}(X) = E[X]$$

**For Linear Transform:** If $Y = aX + b$,
$$\text{Var}(Y) = a^2 \text{Var}(X)$$

**Variance Formula:**
$$\text{Var}(X) = E[X^2] - E[X]^2$$

---

## References

1. Anscombe, F. J. (1948). "The transformation of Poisson, binomial and negative-binomial data." Biometrika, 35(3-4), 246-254.

2. Foi, A., Trimeche, M., Katkovnik, V., & Egiazarian, K. (2008). "Practical Poissonian-Gaussian noise modeling and fitting for single-image raw-data." IEEE Transactions on Image Processing, 17(10), 1737-1754.

3. Yu, G., & Sapiro, G. (2011). "DCT image denoising: a simple and effective image denoising algorithm." Image Processing On Line, 1, 292-296.

4. Ramanath, R., Snyder, W. E., Yoo, Y., & Drew, M. S. (2005). "Color image processing pipeline." IEEE Signal Processing Magazine, 22(1), 34-43.

---

**Note:** All formulas are implemented in the corresponding MATLAB functions in this lab.
