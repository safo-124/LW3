# Lab 3 Technical Report
## Digital Image Formation and Processing

**Course:** COMP.SGN.360 Imaging Systems Laboratory  
**Students:** [Your Names Here]  
**Date:** November 21, 2025

---

## 1. Introduction

This report presents the implementation and analysis of Lab 3, focusing on the complete digital image processing pipeline from raw sensor data to final enhanced color images. The exercise covers noise characterization, variance stabilization, denoising, demosaicing, and color processing.

**Objectives:**
- Understand the Bayer color filter array and raw image structure
- Characterize signal-dependent noise in digital camera sensors
- Apply variance stabilization techniques for optimal denoising
- Implement DCT-based image denoising
- Perform demosaicing and color processing

---

## 2. Implementation

### 2.1 Image Loading and Bayer Pattern (Tasks 1-2)

**Implementation:**
```matlab
img_natural = im2double(imread('natural.tiff'));
img_outoffocus = im2double(imread('outoffocus.tiff'));
```

**Observations:**
- The Bayer pattern arranges pixels in an RGGB configuration
- 50% of pixels capture green light (matching human visual sensitivity)
- [Add your observations about the images]

**Figures:**
- Include Figure from Task 2 showing Bayer pattern visualization

---

### 2.2 Channel Separation (Task 3)

**Implementation:**
- Red channel: pixels at (odd rows, odd columns)
- Green1 channel: pixels at (odd rows, even columns)
- Green2 channel: pixels at (even rows, odd columns)
- Blue channel: pixels at (even rows, even columns)

**Observations:**
- [Describe visual differences between channels]
- [Comment on noise levels in different channels]
- [Note spatial resolution of each subchannel]

**Figures:**
- Include channel separation figures for both images

---

### 2.3 Noise Analysis (Tasks 4-5)

**Methodology:**
- Sliding window size: 15×15 pixels
- Computed local mean and variance for each window position
- Created mean-variance scatter plots for each channel

**Results:**

| Channel | a (slope) | b (intercept) | R² |
|---------|-----------|---------------|-----|
| R       | [value]   | [value]       | [value] |
| G1      | [value]   | [value]       | [value] |
| G2      | [value]   | [value]       | [value] |
| B       | [value]   | [value]       | [value] |

**Analysis:**
- The linear relationship confirms signal-dependent noise model
- [Discuss which channel has highest/lowest noise]
- [Explain why G1 and G2 might differ]
- [Relate findings to photon shot noise and read noise]

**Figures:**
- Include mean-variance scatter plots with fitted lines

---

### 2.4 Variance Stabilization (Tasks 6-7)

**Forward Transform Applied:**
$$T(I_c) = 2\sqrt{\frac{I_c}{a_c} + \frac{3}{8} + \frac{b_c}{a_c^2}}$$

**Verification Results:**
- [Report approximate variance values after transformation]
- [Confirm that variance ≈ 1 across all signal levels]
- [Discuss effectiveness of stabilization]

**Analysis:**
The variance stabilization transform successfully converts signal-dependent noise to approximately constant variance, as evidenced by:
- [List observations from plots]
- [Explain why this is beneficial for denoising]

**Figures:**
- Include comparison plots (original vs. transformed mean-variance)

---

### 2.5 DCT Denoising (Task 8)

**Parameters:**
- Block size: 8×8 pixels
- Threshold λ: [value used]
- Overlap: Full overlap (stride = 1)

**Algorithm:**
1. Divide image into overlapping 8×8 blocks
2. Apply 2D DCT to each block
3. Hard threshold: set coefficients < λ to zero
4. Apply inverse DCT
5. Average overlapping blocks

**Observations:**
- [Describe visual quality of denoised image]
- [Discuss trade-off between noise reduction and detail preservation]
- [Comment on artifacts, if any]

---

### 2.6 Inverse Transformation (Tasks 9-10)

**Formula Applied:**
$$T^{-1}(D) = a_c\left(\frac{1}{4}D^2 + \frac{1}{4}\sqrt{\frac{3}{2}}D^{-1} - \frac{11}{8}D^{-2} + \frac{5}{8}\sqrt{\frac{3}{2}}D^{-3} - \frac{1}{8} - \frac{b_c}{a_c^2}\right)$$

**Q: Why is the inverse transformation not exactly the mathematical inverse of the forward transform?**

**Answer:**
[Provide your explanation here. Consider:
- Nonlinearity and non-bijectivity of the forward transform
- The approximate nature of the inverse
- Why this approximation is sufficient for practical purposes]

**Q: Speculate on why it is done so.**

**Answer:**
[Provide your reasoning here. Consider:
- Computational efficiency
- Mean squared error minimization
- Practical considerations in image processing
- The forward transform's primary goal vs. perfect invertibility]

---

### 2.7 Demosaicing (Task 11)

**Method:** Bilinear interpolation with Bayer pattern awareness

**Implementation Details:**
- Separate interpolation for each color channel
- Account for spatial shifts between channels
- Combine G1 and G2 by averaging

**Observations:**
- [Describe color quality of demosaiced image]
- [Note any color artifacts or false colors]
- [Comment on edges and high-frequency regions]

**Limitations:**
- Simple bilinear interpolation may produce zipper effects
- [List other observed limitations]

**Figures:**
- Include demosaiced image before white balance

---

### 2.8 White Balancing (Task 12)

**Method Implemented:**
Normalization by maximum pixel intensity in each channel:
1. Find maximum value in R, G, B channels
2. Divide each channel by its maximum
3. Result: brightest pixel becomes (1, 1, 1) - pure white

**Comparison with Original:**
- [Describe color cast in original image]
- [Explain how white balance corrected the cast]
- [Discuss naturalness of colors]

**Alternative Methods:**
- Gray-world assumption
- Finding luminance maximum in HSV/YCbCr space
- Using color chart reference

**Figures:**
- Include side-by-side comparison before/after white balance

---

### 2.9 Contrast and Saturation Enhancement (Task 13)

**Method:** HSV-based enhancement

**Steps:**
1. Convert RGB to HSV color space
2. Apply histogram equalization to V (value) channel
3. Boost saturation by 20%
4. Convert back to RGB

**Results:**
- [Describe improvement in visual quality]
- [Comment on dynamic range utilization]
- [Discuss color saturation enhancement]

**Trade-offs:**
- [Note any over-saturation or artifacts]
- [Discuss noise amplification, if any]

**Figures:**
- Include final enhanced image
- Include comparison: original → white balanced → enhanced

---

## 3. Results Summary

### 3.1 Noise Characterization

**Key Findings:**
- Signal-dependent noise confirmed in all channels
- [Channel] showed highest noise sensitivity (largest a value)
- [Channel] showed lowest read noise (smallest b value)

### 3.2 Processing Pipeline Effectiveness

**Noise Reduction:**
- [Qualitative assessment of denoising quality]
- [Comment on detail preservation]

**Color Quality:**
- [Assessment of demosaicing quality]
- [Evaluation of color accuracy after white balance]

**Visual Enhancement:**
- [Overall improvement in image quality]
- [Comparison with original raw image]

---

## 4. Discussion

### 4.1 Signal-Dependent Noise

**Question: Why does digital camera noise increase with signal level?**

**Answer:**
[Discuss:
- Photon shot noise (Poisson statistics)
- Relationship between photon count and variance
- Read noise contribution
- Why this matters for image processing]

### 4.2 Variance Stabilization Transform

**Question: What are the benefits of variance stabilization before denoising?**

**Answer:**
[Explain:
- Why constant variance is desirable
- How it improves denoising algorithm performance
- Connection to Gaussian white noise assumption
- Practical advantages]

### 4.3 DCT Threshold Selection

**Question: How does the threshold λ affect the trade-off between noise reduction and detail preservation?**

**Answer:**
[Analyze:
- Effect of increasing λ
- Effect of decreasing λ
- How to choose optimal value
- Whether optimal λ depends on image content]

### 4.4 Demosaicing Limitations

**Question: What artifacts can occur with simple bilinear demosaicing?**

**Answer:**
[Describe:
- Zipper effect on edges
- False colors
- Resolution loss
- When these artifacts are most visible
- How advanced algorithms address these issues]

### 4.5 White Balance Methods

**Question: What are the advantages and limitations of the maximum-based white balance method?**

**Answer:**
[Discuss:
- When this method works well
- When it might fail
- Alternative methods (gray-world, color chart)
- Relationship to illumination color temperature]

---

## 5. Conclusions

**Summary of Achievements:**
- Successfully implemented complete image processing pipeline
- Characterized and modeled noise in digital camera sensors
- Applied variance stabilization for optimal denoising
- Produced visually enhanced final images from raw sensor data

**Key Learnings:**
1. [List main takeaway #1]
2. [List main takeaway #2]
3. [List main takeaway #3]

**Potential Improvements:**
- Advanced demosaicing algorithms (edge-directed, frequency domain)
- Adaptive threshold selection for DCT denoising
- More sophisticated white balance methods
- Additional color corrections (chromatic aberration, lens distortion)

---

## 6. Answers to Specific Questions

### Q1: (From Task 10) Why is the inverse transformation not precisely the inverse function of the forward root transform?

**Answer:**
[Your detailed answer here]

### Q2: Speculate on why it is done so.

**Answer:**
[Your detailed answer here]

### Q3: What color scheme is assumed for the Bayer pattern in this exercise?

**Answer:**
RGGB (Red-Green-Green-Blue), as referenced in the Wikipedia page. The pattern alternates:
- Row 1: R, G1, R, G1, ...
- Row 2: G2, B, G2, B, ...

---

## 7. Appendices

### Appendix A: Code Structure

All MATLAB functions are documented with clear comments explaining:
- Input parameters
- Output values
- Algorithm steps
- Usage examples

Main function: `main.m` executes all tasks sequentially.

### Appendix B: Parameter Settings

| Parameter | Value | Description |
|-----------|-------|-------------|
| Window size | 15 | Sliding window for noise analysis |
| DCT block size | 8 | Block size for DCT denoising |
| Threshold λ | [your value] | DCT coefficient threshold |
| Saturation boost | 1.2 | Multiplier for saturation enhancement |

### Appendix C: Computational Performance

- Total execution time: [measured time]
- Slowest operation: [identify bottleneck]
- Memory usage: [if measured]

---

## 8. References

1. Ramanath, R., Snyder, W.E., Yoo, Y. and Drew, M.S. "Color image processing pipeline." IEEE Signal processing magazine 22.1 (2005): 34-43.

2. Anscombe, F. J. "The statistical analysis of insect counts based on the negative binomial distribution." Biometrics 5.2 (1949): 165-173.

3. Yu, G. and Sapiro, G. "DCT Image Denoising: a Simple and Effective Image Denoising Algorithm." Image Processing On Line 1 (2011): 292-296.

4. Bayer filter pattern - Wikipedia: https://en.wikipedia.org/wiki/Bayer_filter

5. [Add any other references you consulted]

---

**End of Report**

---

## Checklist Before Submission

- [ ] All MATLAB functions implemented and tested
- [ ] Main function runs without errors
- [ ] All figures included in report
- [ ] Noise parameters table filled in
- [ ] All questions answered
- [ ] Code comments are clear
- [ ] Report is well-formatted
- [ ] PDF generated from report
- [ ] All files ready for Moodle submission
