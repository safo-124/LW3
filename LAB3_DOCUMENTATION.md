# Lab 3 - Digital Image Formation and Processing
## COMP.SGN.360 Imaging Systems Laboratory

**Author:** Lab Group  
**Date:** November 21, 2025  
**Course:** Digital Image Formation and Processing

---

## Table of Contents
1. [Overview](#overview)
2. [Theoretical Background](#theoretical-background)
3. [Implementation Details](#implementation-details)
4. [Results and Analysis](#results-and-analysis)
5. [Conclusions](#conclusions)
6. [References](#references)

---

## Overview

This laboratory exercise focuses on analyzing and processing raw images from digital cameras using MATLAB. The exercise covers the complete image processing pipeline from raw sensor data to final processed color images, including:

- **Digital image acquisition** fundamentals
- **Bayer pattern** demosaicing
- **Noise characterization** and modeling
- **Variance stabilization** techniques
- **Image denoising** using DCT filtering
- **Color processing** (white balancing, contrast enhancement)

### Input Data
- `outoffocus.tiff`: Blurry out-of-focus raw image with low contrast (used for noise estimation)
- `natural.tiff`: Natural scene raw image to be enhanced

---

## Theoretical Background

### 1. Bayer Pattern and Color Filter Array (CFA)

Digital camera sensors typically use a **Color Filter Array (CFA)** where each pixel captures only one color component. The most common pattern is the **Bayer filter** with the RGGB arrangement:

```
R  G1  R  G1  R  G1
G2 B   G2 B   G2 B
R  G1  R  G1  R  G1
G2 B   G2 B   G2 B
```

**Key characteristics:**
- 50% Green pixels (G1, G2) - matches human visual sensitivity
- 25% Red pixels (R)
- 25% Blue pixels (B)
- Requires demosaicing to reconstruct full-color images

### 2. Signal-Dependent Noise Model

Digital camera sensors exhibit **signal-dependent noise** where variance increases with signal intensity. This is modeled as:

$$\text{variance} = a_c \cdot \text{signal} + b_c$$

Where:
- $a_c$ = slope (signal-dependent component, related to photon shot noise)
- $b_c$ = intercept (signal-independent component, read noise)
- $c$ = color channel index (R, G1, G2, B)

**Why signal-dependent?**
- **Photon shot noise**: Follows Poisson statistics, variance equals mean
- **Read noise**: Electronic noise from sensor readout circuits
- **Fixed pattern noise**: Spatial variations in pixel sensitivity

### 3. Variance Stabilizing Transformation (VST)

The **Anscombe-like transformation** converts signal-dependent noise to approximately constant variance:

$$T(I_c) = 2\sqrt{\frac{I_c}{a_c} + \frac{3}{8} + \frac{b_c}{a_c^2}}$$

**Properties:**
- After transformation: variance ≈ 1 (constant, signal-independent)
- Enables use of denoising algorithms designed for Gaussian white noise
- Generalizes the classic Anscombe transform for Poisson noise

**Inverse transformation:**

$$T^{-1}(D) = a_c\left(\frac{1}{4}D^2 + \frac{1}{4}\sqrt{\frac{3}{2}}D^{-1} - \frac{11}{8}D^{-2} + \frac{5}{8}\sqrt{\frac{3}{2}}D^{-3} - \frac{1}{8} - \frac{b_c}{a_c^2}\right)$$

Where $D$ is the filtered transformed image.

**Why not exact inverse?**
- The forward transform is nonlinear and non-bijective
- Approximate inverse minimizes mean squared error
- Sufficient for practical image processing applications

### 4. DCT-Based Denoising

The **Discrete Cosine Transform (DCT)** is used for image denoising:

**Algorithm (Sliding Window DCT):**
1. Divide image into overlapping blocks (e.g., 8×8)
2. Apply 2D DCT to each block
3. Hard threshold DCT coefficients: keep only coefficients > λ
4. Apply inverse DCT
5. Average overlapping blocks

**Why DCT?**
- Natural images have energy concentrated in low-frequency DCT coefficients
- Noise spreads uniformly across all frequencies
- Thresholding removes noise while preserving signal
- Computationally efficient

### 5. Demosaicing

**Simple bilinear interpolation** approach:
1. Each color channel has data at specific pixel positions
2. Interpolate missing values using neighboring pixels
3. Account for half-pixel shifts between color channels

**Bayer pattern shifts:**
- Green channels (G1, G2) are shifted by 0.5 pixels relative to each other
- Red and Blue are at different spatial positions
- Proper interpolation must account for these offsets

### 6. White Balancing

Corrects color cast caused by different illumination conditions.

**Simple gray-world assumption:**
1. Convert image to a color space (e.g., HSV, YCbCr)
2. Find the pixel with maximum luminance/intensity
3. Normalize each RGB channel by its maximum value
4. Result: maximum intensity pixel becomes pure white (1, 1, 1)

**Effect:** Removes color casts, improves color accuracy

### 7. Contrast and Saturation Enhancement

**Methods:**
- **Histogram equalization**: Spreads intensity values across full dynamic range
- **Gamma correction**: $I_{out} = I_{in}^\gamma$ (γ < 1 brightens, γ > 1 darkens)
- **HSV/YCbCr adjustment**: Modify saturation and value/luminance channels independently

---

## Implementation Details

### Task 1: Load Images
```matlab
% Load raw images and convert to double precision [0, 1]
img_natural = im2double(imread('natural.tiff'));
img_outoffocus = im2double(imread('outoffocus.tiff'));
```

### Task 2: Visualize Bayer Pattern
```matlab
% Extract and display a small patch showing Bayer mosaic structure
% Illustrate RGGB pattern arrangement
```

### Task 3: Channel Separation
```matlab
% Extract RGGB subchannels based on Bayer pattern
% R:  pixels at (odd rows, odd cols)
% G1: pixels at (odd rows, even cols)
% G2: pixels at (even rows, odd cols)
% B:  pixels at (even rows, even cols)
```

### Task 4: Noise Analysis
```matlab
% Sliding window statistics (e.g., 15×15 window)
% For each window position:
%   - Compute local mean
%   - Compute local variance
% Create mean-variance scatter plots
```

### Task 5: Fit Noise Model
```matlab
% Linear regression: variance = a_c * mean + b_c
% Use polyfit or least squares fitting
% Estimate parameters for each channel
```

### Task 6: Apply Forward Transform
```matlab
% Apply VST to natural and outoffocus images
% Use estimated noise parameters (a_c, b_c)
```

### Task 7: Verify Stabilization
```matlab
% Recompute mean-variance plots
% Check that variance ≈ 1 (flat line)
```

### Task 8: DCT Denoising
```matlab
% Implement sliding DCT filter
% - Block size: 8×8
% - Overlap: 7 pixels (stride = 1)
% - Threshold: λ (tune for best visual quality)
% Apply to each transformed channel separately
```

### Task 9: Inverse Transform
```matlab
% Apply inverse VST to denoised transformed images
% Recover original intensity scale
```

### Task 10: Demosaicing
```matlab
% Interpolate channels using interp2 with 'linear' method
% Use meshgrid to account for Bayer pattern shifts
% Handle edge cases properly
```

### Task 11: White Balance
```matlab
% Find maximum intensity pixel
% Normalize R, G, B channels by their respective maxima
% Clip values to [0, 1] range
```

### Task 12: Enhancement
```matlab
% Convert to HSV or YCbCr
% Apply histogram equalization to V or Y channel
% Optionally boost saturation
% Convert back to RGB
```

---

## Results and Analysis

### Noise Characterization

**Expected observations:**
- Out-of-focus image shows clear linear mean-variance relationship
- Different channels have different noise parameters
- Green channels (G1, G2) typically have lower noise than Red and Blue
- Variance increases with signal level (signal-dependent noise confirmed)

### Variance Stabilization

**Expected results:**
- After transformation: flat mean-variance plots (variance ≈ 1)
- Validates effectiveness of Anscombe-like transform
- Enables optimal performance of denoising algorithms

### Denoising Performance

**Quality metrics to observe:**
- Visual noise reduction
- Preservation of edges and details
- Minimal artifacts or over-smoothing
- Threshold λ controls trade-off between noise reduction and detail preservation

### Demosaicing Quality

**Potential issues:**
- Color artifacts near edges (zipper effect)
- False colors in high-frequency regions
- Simple bilinear interpolation has limitations
- Advanced methods (edge-directed, frequency-domain) perform better

### Color Processing

**White balance impact:**
- Removes color cast from illumination
- Improves perceptual color accuracy
- May affect color constancy

**Contrast enhancement:**
- Histogram equalization improves dynamic range utilization
- May amplify noise in low-contrast regions
- Gamma correction provides more natural appearance

---

## Conclusions

This laboratory exercise successfully demonstrates the complete image processing pipeline for digital camera systems:

1. **Noise Modeling**: Signal-dependent noise is prevalent in digital sensors and can be accurately modeled with an affine relationship between variance and signal intensity.

2. **Variance Stabilization**: The Anscombe-like transformation effectively converts signal-dependent noise to approximately constant variance, enabling better denoising performance.

3. **DCT Denoising**: Sliding window DCT filtering provides effective noise reduction while preserving image details through appropriate threshold selection.

4. **Demosaicing**: Reconstruction of full-color images from Bayer pattern data requires careful interpolation accounting for spatial shifts between color channels.

5. **Color Processing**: White balancing and contrast enhancement are essential for producing visually pleasing final images.

### Key Takeaways

- Raw image processing involves multiple interdependent stages
- Understanding noise characteristics is crucial for effective processing
- Variance stabilization is a powerful preprocessing step
- Trade-offs exist between noise reduction and detail preservation
- Simple algorithms can produce reasonable results with proper parameter tuning

### Future Improvements

- Implement advanced demosaicing algorithms (e.g., edge-directed, frequency-domain methods)
- Explore alternative denoising methods (BM3D, non-local means, deep learning)
- Implement automatic parameter estimation (threshold selection, white balance)
- Add chromatic aberration correction
- Implement lens distortion correction

---

## References

1. Ramanath, R., Snyder, W.E., Yoo, Y. and Drew, M.S. "Color image processing pipeline." IEEE Signal processing magazine 22.1 (2005): 34-43. https://doi.org/10.1109/MSP.2005.1407713

2. Anscombe, F. J. "The statistical analysis of insect counts based on the negative binomial distribution." Biometrics 5.2 (1949): 165-173.

3. Yu, G. and Sapiro, G. "DCT Image Denoising: a Simple and Effective Image Denoising Algorithm." Image Processing On Line 1 (2011): 292-296. https://doi.org/10.5201/ipol.2011.ys-dct

4. Bayer, B. E. "Color imaging array." U.S. Patent No. 3,971,065. 1976.

5. Getreuer, P. "Malvar-He-Cutler linear image demosaicking." Image Processing On Line 1 (2011): 83-89.

6. Ramanath, R., et al. "Demosaicking methods for Bayer color arrays." Journal of Electronic Imaging 11.3 (2002): 306-315.

---

## Appendix: MATLAB Functions Overview

### Main Function
- `main()`: Executes all tasks sequentially without input parameters

### Image Loading and Preprocessing
- `load_images()`: Load and convert images to double precision
- `visualize_bayer()`: Display Bayer pattern structure

### Channel Operations
- `separate_channels()`: Extract RGGB subchannels from raw image
- `combine_channels()`: Merge channels back into full image

### Noise Analysis
- `sliding_window_stats()`: Compute local means and variances
- `plot_mean_variance()`: Create mean-variance scatter plots
- `fit_noise_model()`: Estimate noise parameters a_c and b_c

### Variance Stabilization
- `apply_forward_transform()`: Apply Anscombe-like VST
- `apply_inverse_transform()`: Recover original scale after denoising

### Denoising
- `dct_denoise()`: Sliding window DCT filtering with thresholding

### Demosaicing
- `demosaic_simple()`: Bilinear interpolation with Bayer pattern shifts

### Color Processing
- `white_balance()`: Normalize channels for color correction
- `enhance_contrast()`: Apply histogram equalization or gamma correction

---

**End of Documentation**
