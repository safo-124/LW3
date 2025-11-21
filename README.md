# Lab 3 - Digital Image Formation and Processing

## Overview
This repository contains the complete implementation for Lab 3 of the COMP.SGN.360 Imaging Systems Laboratory course, focusing on digital image formation and processing using MATLAB.

## Files Included

### Main Execution
- **`main.m`** - Main function that executes all 13 tasks sequentially without requiring input parameters

### Core Processing Functions
- **`separate_channels.m`** - Extracts RGGB subchannels from Bayer pattern images
- **`sliding_window_stats.m`** - Computes local means and variances using sliding window
- **`fit_noise_model.m`** - Fits linear noise model (variance = a*mean + b) to estimate noise parameters
- **`apply_forward_transform.m`** - Applies Anscombe-like variance stabilization transform
- **`apply_inverse_transform.m`** - Applies inverse variance stabilization transform
- **`dct_denoise.m`** - Implements sliding window DCT denoising with hard thresholding
- **`demosaic_simple.m`** - Performs bilinear interpolation demosaicing for RGGB pattern
- **`white_balance.m`** - Applies white balancing by normalizing channel maxima
- **`enhance_contrast.m`** - Enhances contrast and saturation using HSV color space

### Visualization Functions
- **`visualize_bayer.m`** - Displays images and illustrates Bayer mosaic structure
- **`visualize_channels.m`** - Displays the four RGGB subchannels
- **`compare_mean_variance_plots.m`** - Compares mean-variance plots before/after variance stabilization

### Documentation
- **`LAB3_DOCUMENTATION.md`** - Comprehensive technical documentation explaining theory, implementation, and analysis

### Input Data
- **`natural.tiff`** - Natural scene raw image to be processed and enhanced
- **`outoffocus.tiff`** - Out-of-focus raw image used for noise estimation

## How to Run

### Method 1: Run All Tasks Automatically
Simply execute the main function in MATLAB:
```matlab
main
```

This will:
1. Load both raw images
2. Visualize Bayer patterns
3. Separate into RGGB channels
4. Analyze noise characteristics
5. Fit noise model
6. Apply variance stabilization
7. Verify transformation
8. Apply DCT denoising
9. Apply inverse transformation
10. Compare results
11. Perform demosaicing
12. Apply white balancing
13. Enhance contrast and saturation

All results will be displayed in separate figures with appropriate titles.

### Method 2: Run Individual Tasks
You can also call individual functions for specific tasks:

```matlab
% Load images
img_natural = im2double(imread('natural.tiff'));
img_outoffocus = im2double(imread('outoffocus.tiff'));

% Visualize Bayer pattern
visualize_bayer(img_natural, img_outoffocus);

% Separate channels
[R, G1, G2, B] = separate_channels(img_natural);

% And so on...
```

## Expected Results

### Task 4-5: Noise Analysis
- Mean-variance scatter plots showing linear relationship
- Fitted lines for each RGGB channel
- Estimated noise parameters (a_c, b_c) for each channel

### Task 7: Variance Stabilization Verification
- Comparison plots showing signal-dependent variance before transformation
- Flat variance (≈1) after transformation

### Task 8-10: Denoising
- Comparison of natural image before and after DCT filtering
- Noise reduction while preserving details

### Task 11: Demosaicing
- Full-color RGB image reconstructed from Bayer pattern

### Task 12: White Balance
- Color-corrected image with proper white point

### Task 13: Final Enhancement
- Enhanced image with improved contrast and saturation

## Key Algorithms Implemented

1. **Signal-Dependent Noise Modeling**: Affine variance-mean relationship
2. **Anscombe-like Transform**: Variance stabilization for optimal denoising
3. **DCT Hard Thresholding**: Block-based frequency domain denoising
4. **Bilinear Demosaicing**: Color interpolation with Bayer pattern awareness
5. **White Balancing**: Maximum-based channel normalization
6. **HSV Enhancement**: Histogram equalization and saturation boosting

## Parameters You Can Tune

### In `main.m`:
- **`window_size`** (line 27): Size of sliding window for noise analysis (default: 15)
- **`lambda`** (line 47): DCT threshold parameter (default: 3.0)
  - Higher values = more aggressive denoising, may lose details
  - Lower values = less denoising, preserves more details

### In `enhance_contrast.m`:
- **Saturation boost** (line 24): Multiplier for saturation (default: 1.2)

## Tips for Best Results

1. **Noise Estimation**: The out-of-focus image should be used for noise parameter estimation because it has uniform low-contrast regions ideal for statistical analysis.

2. **DCT Threshold Selection**: Start with lambda=3.0 and adjust based on visual quality:
   - If image looks over-smoothed: decrease lambda
   - If noise is still visible: increase lambda

3. **White Balance**: The current method assumes the brightest pixel should be white. For different illumination conditions, you may need to modify the approach.

4. **Performance**: Processing may take 1-2 minutes depending on your system. The sliding window operations are the most time-consuming.

## Requirements

- MATLAB (tested on R2020a or later)
- Image Processing Toolbox
- Input images: `natural.tiff` and `outoffocus.tiff` in the working directory

## Troubleshooting

**Q: Images not loading?**
- Ensure `natural.tiff` and `outoffocus.tiff` are in the current MATLAB working directory
- Check the file names match exactly (case-sensitive)

**Q: Out of memory error?**
- Reduce `window_size` in noise analysis
- Process images at lower resolution

**Q: DCT denoising too slow?**
- Reduce image size
- Increase block stride (modify `dct_denoise.m` to skip pixels)

**Q: Poor color in final image?**
- Adjust saturation boost in `enhance_contrast.m`
- Try different white balance methods
- Check if gamma correction would help

## References

1. Ramanath, R., et al. "Color image processing pipeline." IEEE Signal Processing Magazine, 2005.
2. Anscombe, F. J. "The statistical analysis of insect counts based on the negative binomial distribution." Biometrics, 1949.
3. Yu, G. and Sapiro, G. "DCT Image Denoising: a Simple and Effective Image Denoising Algorithm." Image Processing On Line, 2011.

## Author
Lab Group - COMP.SGN.360 Imaging Systems Laboratory
Date: November 21, 2025

For detailed theoretical background and analysis, please refer to `LAB3_DOCUMENTATION.md`.
