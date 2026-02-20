# Project 2: Flux Tower Carbon–Water Coupling Analysis

## 🎯 Objective
Investigate how Carbon (GPP) and Water (ET) coupling shifts during drought events using FLUXNET tower data.

## 📖 The "Research Identity" Story
This project addresses a fundamental challenge in ecohydrology: *Does the surface greenness we see from space match the actual carbon flux at the ground level during moisture stress?*

Using an Australian FLUXNET site, I analyzed the coupling between Gross Primary Productivity (GPP) and Evapotranspiration (ET). By comparing "Drought Years" (high VPD, low rainfall) against "Normal Years," I observed that carbon uptake can become systemically destabilized—a process known as carbon–water decoupling. This provides deep insights into ecosystem vulnerability that satellite data alone cannot reveal.

## 🧠 Methodology
1. **Study Area:** Australian FLUXNET site (e.g., AU-Tum, AU-How).
2. **Dataset:** FLUXNET2015 Tier-1 Daily variables.
3. **Key Variables:** GPP_NT_VUT_REF, LE_F_MDS (as ET proxy), VPD_F, P_F.
4. **Analysis:**
   - **Water Use Efficiency (WUE):** Calculate WUE = GPP / ET.
   - **Coupling Strength:** Run rolling correlation between daily GPP and ET.
   - **Decoupling Indicator:** Analyze WUE anomalies during high VPD events.

## 📊 Scientific Contribution
This work proves proficiency in handling ground-based eddy-covariance data, a core skill required by the UNSW supervisors. It demonstrates an understanding of mechanistic ecosystem responses beyond simple observations.

## 🎓 Interview Talking Point
> "I investigated carbon–water coupling under drought stress and observed shifts in water-use efficiency and partial decoupling patterns."

---

## 📁 Repository Structure
```
Flux-Tower-Carbon-Water-Coupling/
│
├── data/           # Fluxnet CSV files
├── scripts/        # R analysis scripts
├── figures/        # Regression and boxplots
├── flux_analysis_script.R # R analysis script
└── README.md
```
