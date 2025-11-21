# 📖 Lab 3 - Documentation Index

Welcome to Lab 3: Digital Image Formation and Processing! This index will help you find the right documentation for your needs.

---

## 🚀 Getting Started (Start Here!)

### New to this lab?
1. **Read first**: [`QUICK_START.md`](QUICK_START.md) - 3-step guide to run everything
2. **Then run**: Open MATLAB and type `main`
3. **Finally read**: [`README.md`](README.md) - Complete usage guide

---

## 📚 Documentation Files Guide

### 1. **QUICK_START.md** - ⭐ START HERE
- **When to use**: You want to get the code running immediately
- **Contains**: 
  - 3-step quick start
  - File structure overview
  - Parameter tuning tips
  - Common problems and solutions
- **Reading time**: 5 minutes
- **Best for**: First-time users

### 2. **README.md** - Complete Usage Guide
- **When to use**: You want detailed instructions on how to use the code
- **Contains**:
  - All functions explained
  - How to run main() and individual functions
  - Parameter descriptions
  - Expected results
  - Troubleshooting section
  - Performance benchmarks
- **Reading time**: 15 minutes
- **Best for**: Understanding how to use the implementation

### 3. **LAB3_DOCUMENTATION.md** - Technical Documentation
- **When to use**: You want to understand the theory and algorithms
- **Contains**:
  - Theoretical background (Bayer pattern, noise models, VST, DCT)
  - Algorithm explanations
  - Implementation details
  - Analysis and results discussion
  - References
- **Reading time**: 30-45 minutes
- **Best for**: Understanding WHY things work the way they do

### 4. **TECHNICAL_REPORT_TEMPLATE.md** - Report Template
- **When to use**: You need to write your lab report
- **Contains**:
  - Complete report structure
  - Tables to fill with your results
  - Questions to answer
  - Sections for figures
  - Analysis prompts
  - Submission checklist
- **Reading time**: N/A (you fill it in)
- **Best for**: Writing your submission

### 5. **FORMULAS_REFERENCE.md** - Mathematical Reference
- **When to use**: You need to look up a formula or equation
- **Contains**:
  - All mathematical formulas used
  - Noise model equations
  - VST forward and inverse transforms
  - DCT formulas
  - Statistical measures
  - Color space conversions
- **Reading time**: Reference document (look up as needed)
- **Best for**: Quick formula lookup while coding or writing report

### 6. **PROJECT_SUMMARY.md** - Implementation Summary
- **When to use**: You want an overview of what's been implemented
- **Contains**:
  - Complete list of all files
  - Implementation status of all tasks
  - Key implementation details
  - Testing instructions
  - Submission guide
- **Reading time**: 10 minutes
- **Best for**: Verifying completeness and understanding project scope

---

## 🎯 Common Scenarios - Which Doc to Read?

### Scenario: "I just want to run the code NOW!"
→ Read [`QUICK_START.md`](QUICK_START.md) (5 min) → Run `main` → Done! ✅

### Scenario: "The code doesn't work / gives an error"
→ Check troubleshooting in [`README.md`](README.md) (Section: Troubleshooting)

### Scenario: "I need to understand what variance stabilization is"
→ Read [`LAB3_DOCUMENTATION.md`](LAB3_DOCUMENTATION.md) (Section 2.3: Variance Stabilizing Transformation)

### Scenario: "What does the parameter 'lambda' do?"
→ Check [`README.md`](README.md) (Section: Parameters You Can Tune)

### Scenario: "I need to write my report"
→ Open [`TECHNICAL_REPORT_TEMPLATE.md`](TECHNICAL_REPORT_TEMPLATE.md) and start filling it in

### Scenario: "What was that inverse transform formula again?"
→ Look up [`FORMULAS_REFERENCE.md`](FORMULAS_REFERENCE.md) (Section 2.2: Inverse Transform)

### Scenario: "Which functions do I need to submit?"
→ Check [`PROJECT_SUMMARY.md`](PROJECT_SUMMARY.md) (Section: How to Submit)

### Scenario: "I want to understand the DCT denoising algorithm"
→ Read [`LAB3_DOCUMENTATION.md`](LAB3_DOCUMENTATION.md) (Section 2.4: DCT-Based Denoising)

### Scenario: "How do I tune parameters for better results?"
→ Read [`README.md`](README.md) (Section: Tips for Best Results)

### Scenario: "What exactly does each task require?"
→ Check [`PROJECT_SUMMARY.md`](PROJECT_SUMMARY.md) (Section: Tasks Implementation Status)

---

## 📁 MATLAB Code Files

### Main Execution
- **`main.m`** - Run this to execute all tasks

### Core Processing Functions
1. **`separate_channels.m`** - Extract R, G1, G2, B from Bayer pattern
2. **`sliding_window_stats.m`** - Compute local mean and variance
3. **`fit_noise_model.m`** - Estimate noise parameters a, b
4. **`apply_forward_transform.m`** - Apply variance stabilization
5. **`apply_inverse_transform.m`** - Invert variance stabilization
6. **`dct_denoise.m`** - DCT-based denoising with thresholding
7. **`demosaic_simple.m`** - Bilinear interpolation demosaicing
8. **`white_balance.m`** - Normalize color channels
9. **`enhance_contrast.m`** - Improve contrast and saturation

### Visualization Functions
1. **`visualize_bayer.m`** - Show Bayer pattern structure
2. **`visualize_channels.m`** - Display RGGB channels separately
3. **`compare_mean_variance_plots.m`** - Verify variance stabilization

---

## 🎓 Reading Plan by Use Case

### "I'm starting the lab" (Day 1)
1. Read `QUICK_START.md` (5 min)
2. Run `main` to see what happens
3. Skim `README.md` to understand the functions (10 min)
4. Read `LAB3_DOCUMENTATION.md` Introduction and Theoretical Background (20 min)
5. Start implementing/testing individual functions

### "I'm analyzing results" (Day 2-3)
1. Review `LAB3_DOCUMENTATION.md` sections relevant to your current task
2. Use `FORMULAS_REFERENCE.md` for formula lookup as needed
3. Refer to `README.md` for parameter tuning tips
4. Check `PROJECT_SUMMARY.md` for expected results

### "I'm writing the report" (Day 4-5)
1. Open `TECHNICAL_REPORT_TEMPLATE.md`
2. Fill in results and observations as you go
3. Use `FORMULAS_REFERENCE.md` to copy formulas correctly
4. Refer to `LAB3_DOCUMENTATION.md` for theoretical explanations
5. Follow submission checklist in `PROJECT_SUMMARY.md`

### "I'm preparing for presentation/demo"
1. Read `PROJECT_SUMMARY.md` to get overview
2. Review key sections in `LAB3_DOCUMENTATION.md`
3. Prepare to show figures from running `main`
4. Be ready to explain parameters in `README.md`

---

## 🔍 Documentation Statistics

| File | Lines | Topics | Read Time |
|------|-------|--------|-----------|
| QUICK_START.md | ~150 | Getting started, troubleshooting | 5 min |
| README.md | ~200 | Usage, functions, parameters | 15 min |
| LAB3_DOCUMENTATION.md | ~400 | Theory, algorithms, analysis | 45 min |
| TECHNICAL_REPORT_TEMPLATE.md | ~350 | Report structure, questions | N/A (fill in) |
| FORMULAS_REFERENCE.md | ~300 | Math formulas and equations | Reference |
| PROJECT_SUMMARY.md | ~250 | Implementation status, submission | 10 min |
| **TOTAL** | **~1,650** | **Complete coverage** | **~75 min** |

---

## 📞 Getting Help

### In the Documentation
- Most questions answered in README.md or LAB3_DOCUMENTATION.md
- Troubleshooting section in README.md
- Formula lookup in FORMULAS_REFERENCE.md

### From Instructors
- andrea.corsini@tuni.fi
- lucio.azzari@tuni.fi
- alessandro.foi@tuni.fi

### In MATLAB
```matlab
doc function_name        % Open MATLAB documentation
help function_name       % Quick help in console
```

---

## ✅ Documentation Checklist

Before starting:
- [ ] Read QUICK_START.md
- [ ] Understand file structure from PROJECT_SUMMARY.md

While implementing:
- [ ] Refer to README.md for function usage
- [ ] Check LAB3_DOCUMENTATION.md for theory
- [ ] Use FORMULAS_REFERENCE.md for equations

While writing report:
- [ ] Use TECHNICAL_REPORT_TEMPLATE.md
- [ ] Include all required figures
- [ ] Answer all questions

Before submission:
- [ ] Follow checklist in PROJECT_SUMMARY.md
- [ ] Verify all code runs
- [ ] Check report completeness

---

## 🎯 Quick Reference Table

| I want to... | Read this... | Section... |
|--------------|--------------|------------|
| Run the code | QUICK_START.md | Method 1 |
| Understand noise model | LAB3_DOCUMENTATION.md | Section 2.2 |
| Tune lambda parameter | README.md | Parameters You Can Tune |
| Look up VST formula | FORMULAS_REFERENCE.md | Section 2 |
| Fix error | README.md | Troubleshooting |
| Write report | TECHNICAL_REPORT_TEMPLATE.md | All sections |
| Understand DCT | LAB3_DOCUMENTATION.md | Section 2.4 |
| Submit files | PROJECT_SUMMARY.md | How to Submit |
| See what's done | PROJECT_SUMMARY.md | Tasks Implementation Status |
| Learn about Bayer | LAB3_DOCUMENTATION.md | Section 2.1 |

---

## 🚀 Recommended Reading Order

### Absolute Minimum (if in hurry)
1. QUICK_START.md → Run main → Fill TECHNICAL_REPORT_TEMPLATE.md

### Recommended (for good understanding)
1. QUICK_START.md (5 min)
2. README.md (15 min)
3. Run `main` and observe results
4. LAB3_DOCUMENTATION.md - Sections 1-2 (30 min)
5. Fill TECHNICAL_REPORT_TEMPLATE.md
6. Use FORMULAS_REFERENCE.md as needed

### Complete (for full mastery)
1. QUICK_START.md (5 min)
2. README.md (15 min)
3. LAB3_DOCUMENTATION.md - Full (45 min)
4. Run `main` while reading
5. FORMULAS_REFERENCE.md - Skim all sections
6. PROJECT_SUMMARY.md - Review implementation
7. Fill TECHNICAL_REPORT_TEMPLATE.md thoroughly

---

## 📊 Files at a Glance

```
📁 LW3/
│
├── 🚀 START HERE
│   └── QUICK_START.md ⭐
│
├── 📘 Main Documentation
│   ├── README.md (usage guide)
│   ├── LAB3_DOCUMENTATION.md (theory & algorithms)
│   └── DOCUMENTATION_INDEX.md (this file)
│
├── 📝 Report & Reference
│   ├── TECHNICAL_REPORT_TEMPLATE.md (fill this for submission)
│   ├── FORMULAS_REFERENCE.md (math lookup)
│   └── PROJECT_SUMMARY.md (implementation status)
│
├── 💻 MATLAB Code
│   ├── main.m (run this!)
│   ├── 9 processing functions
│   └── 3 visualization functions
│
└── 📷 Input Data
    ├── natural.tiff
    └── outoffocus.tiff
```

---

## 🎓 Final Tips

1. **Don't read everything at once** - Use this index to find what you need when you need it
2. **Start with QUICK_START.md** - Get hands-on experience first
3. **Use FORMULAS_REFERENCE.md** - Don't memorize, just look up
4. **Keep TECHNICAL_REPORT_TEMPLATE.md open** - Fill it in as you go
5. **Refer back to this index** - Bookmark it for quick navigation

---

**Happy coding! 🎉**

*Last updated: November 21, 2025*
