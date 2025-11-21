# Lab 3 - Quick Start Guide

## 🚀 Getting Started in 3 Steps

### Step 1: Open MATLAB
Navigate to the lab directory:
```matlab
cd 'c:\Users\fcb363\Downloads\LW3'
```

### Step 2: Run the Main Function
Execute all tasks automatically:
```matlab
main
```

### Step 3: Review Results
Multiple figure windows will open showing:
- Bayer pattern visualization
- Channel separations
- Mean-variance analysis
- Variance stabilization verification
- Denoising results
- Final enhanced images

---

## 📁 Project Structure

```
LW3/
├── main.m                              # Main execution script
├── Input Images
│   ├── natural.tiff                    # Natural scene (to be enhanced)
│   └── outoffocus.tiff                 # Out-of-focus (for noise estimation)
├── Core Functions
│   ├── separate_channels.m             # Extract RGGB from Bayer pattern
│   ├── sliding_window_stats.m          # Compute local statistics
│   ├── fit_noise_model.m               # Estimate noise parameters
│   ├── apply_forward_transform.m       # Variance stabilization (forward)
│   ├── apply_inverse_transform.m       # Variance stabilization (inverse)
│   ├── dct_denoise.m                   # DCT-based denoising
│   ├── demosaic_simple.m               # Bilinear demosaicing
│   ├── white_balance.m                 # Color correction
│   └── enhance_contrast.m              # Contrast & saturation boost
├── Visualization Functions
│   ├── visualize_bayer.m               # Show Bayer pattern
│   ├── visualize_channels.m            # Display RGGB channels
│   └── compare_mean_variance_plots.m   # Verify variance stabilization
└── Documentation
    ├── README.md                        # Complete usage guide
    ├── LAB3_DOCUMENTATION.md            # Full technical documentation
    ├── TECHNICAL_REPORT_TEMPLATE.md     # Report template to fill
    └── QUICK_START.md                   # This file
```

---

## ⚙️ Key Parameters to Adjust

### In `main.m`:

**Line 27: Window Size for Noise Analysis**
```matlab
window_size = 15;  % Increase for smoother statistics, decrease for speed
```

**Line 47: DCT Denoising Threshold**
```matlab
lambda = 3.0;  % Increase for more denoising, decrease to preserve details
```

### In `enhance_contrast.m`:

**Line 24: Saturation Boost**
```matlab
S_boosted = min(1, S * 1.2);  % Change 1.2 to adjust saturation (1.0 = no change)
```

---

## 📊 Expected Output

### Console Output:
```
=== Lab 3: Digital Image Formation and Processing ===

Task 1: Loading images...
  Images loaded successfully.

Task 2: Visualizing Bayer mosaic arrays...
  Bayer patterns displayed.

Task 3: Separating channels (RGGB pattern)...
  Channels separated and visualized.

Task 4: Computing sliding window statistics...
  Statistics computed for out-of-focus image.

Task 5: Fitting noise model (variance = a*mean + b)...
  Noise parameters estimated:
    R:  a = [value], b = [value]
    G1: a = [value], b = [value]
    G2: a = [value], b = [value]
    B:  a = [value], b = [value]

... (continues for all 13 tasks)

=== All tasks completed successfully! ===
Check the generated figures for results.
```

### Figure Windows:
1. **Task 2**: Bayer Pattern Visualization
2. **Task 3**: Channel Separation (Natural & Out-of-Focus)
3. **Task 5**: Mean-Variance Scatter Plots with Fitted Lines
4. **Task 7**: Variance Stabilization Verification
5. **Task 10**: Filtered vs Original Comparison
6. **Task 11**: Demosaiced Image
7. **Task 12**: White Balanced Image
8. **Task 13**: Final Enhanced Image
9. **Final Comparison**: Original → White Balanced → Enhanced

---

## 🔧 Troubleshooting

### Problem: "Cannot find files"
**Solution:** Make sure you're in the correct directory
```matlab
pwd  % Check current directory
cd 'c:\Users\fcb363\Downloads\LW3'  % Navigate to lab folder
```

### Problem: "Out of memory"
**Solution:** Reduce window_size or process at lower resolution
```matlab
% In main.m, change line 27:
window_size = 9;  % Smaller window, less memory
```

### Problem: "Image too noisy after processing"
**Solution:** Decrease lambda for less aggressive denoising
```matlab
% In main.m, change line 47:
lambda = 2.0;  % Lower threshold preserves more details
```

### Problem: "Image too blurry after processing"
**Solution:** Increase lambda for more aggressive denoising
```matlab
% In main.m, change line 47:
lambda = 4.0;  % Higher threshold removes more noise
```

---

## 📝 Completing Your Report

1. **Run the code**: Execute `main` and save all figure outputs
2. **Record parameters**: Note the noise parameters (a, b) from console output
3. **Fill template**: Open `TECHNICAL_REPORT_TEMPLATE.md` and complete all sections
4. **Insert figures**: Add screenshots of the generated figures
5. **Answer questions**: Complete all analysis questions in the template
6. **Generate PDF**: Convert your completed report to PDF

---

## 🎯 What Each Task Does

| Task | Function | Purpose |
|------|----------|---------|
| 1 | Load images | Read and convert raw TIFF files to double precision |
| 2 | Visualize Bayer | Understand RGGB mosaic structure |
| 3 | Separate channels | Extract individual color subchannels |
| 4 | Sliding window | Compute local mean and variance statistics |
| 5 | Fit noise model | Estimate signal-dependent noise parameters |
| 6 | Forward transform | Stabilize variance for optimal denoising |
| 7 | Verify stabilization | Confirm variance is now constant |
| 8 | DCT denoise | Remove noise in frequency domain |
| 9 | Inverse transform | Convert back to original intensity scale |
| 10 | Compare results | Evaluate denoising effectiveness |
| 11 | Demosaic | Reconstruct full RGB image |
| 12 | White balance | Correct color cast |
| 13 | Enhance | Improve contrast and saturation |

---

## 💡 Pro Tips

1. **Save your figures**: Use `saveas(gcf, 'filename.png')` after each figure
2. **Experiment with parameters**: Try different lambda values to see the effect
3. **Time your code**: Use `tic` and `toc` to measure execution time
4. **Compare results**: Process natural image with and without denoising
5. **Read the docs**: Check `LAB3_DOCUMENTATION.md` for theory details

---

## 📚 Additional Resources

- **Full Documentation**: `LAB3_DOCUMENTATION.md` - Theory, algorithms, references
- **Usage Guide**: `README.md` - Detailed function descriptions and tips
- **Report Template**: `TECHNICAL_REPORT_TEMPLATE.md` - Complete with questions
- **MATLAB Help**: Type `doc function_name` in MATLAB console

---

## ✅ Submission Checklist

Before submitting to Moodle:

- [ ] All MATLAB .m files (11 function files + main.m)
- [ ] PDF of technical report with:
  - [ ] All figures included
  - [ ] Noise parameters table filled
  - [ ] All questions answered
  - [ ] Discussion section completed
- [ ] Code runs without errors on clean MATLAB session
- [ ] Report explains implementation and analysis
- [ ] All group member names included

---

## 🎓 Learning Objectives Covered

After completing this lab, you should understand:

✓ How digital cameras capture color with Bayer filter arrays  
✓ Why camera noise is signal-dependent and how to model it  
✓ Variance stabilization transforms and their purpose  
✓ DCT-based denoising in the frequency domain  
✓ Demosaicing algorithms for color reconstruction  
✓ White balancing and color correction techniques  
✓ Complete image processing pipeline from raw to final image  

---

**Good luck with your lab! 🚀**

For questions, contact course instructors:
- andrea.corsini@tuni.fi
- lucio.azzari@tuni.fi
- alessandro.foi@tuni.fi
