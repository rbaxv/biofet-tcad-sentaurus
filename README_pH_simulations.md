# pH-Dependent BioFET Transfer Characteristics Simulations

## Overview
This directory contains simulations for multiple pH values (pH 5, 6, 7, 8, 9) to demonstrate threshold voltage shift with pH, matching the research paper's approach.

## pH Values and Surface Charge Mapping

| pH | Surface Charge (cm⁻²) | File Name |
|----|----------------------|-----------|
| pH 5 | -1×10¹⁰ | `sdevice_pH5.cmd` |
| pH 6 | -5×10¹⁰ | `sdevice_pH6.cmd` |
| pH 7 | -1×10¹¹ | `sdevice_pH7.cmd` |
| pH 8 | -5×10¹¹ | `sdevice_pH8.cmd` |
| pH 9 | -8×10¹¹ | `sdevice_pH9.cmd` |

## Running the Simulations

### Step 1: Generate Mesh (run once)
```bash
cd /home/23bec043/new/ver3
source /nfsTOOLS/synopsys_tools
sde -e -l sde_dvs.cmd
```

### Step 2: Run All pH Simulations
```bash
sdevice sdevice_pH5.cmd
sdevice sdevice_pH6.cmd
sdevice sdevice_pH7.cmd
sdevice sdevice_pH8.cmd
sdevice sdevice_pH9.cmd
```

## Output Files - What Each Plot Contains

### Transfer Characteristics (Id vs Vref at VDS=2V)

**MAIN PLOTS FOR pH ANALYSIS:**

1. **`IdVref_pH5_Vds2_biofet_pH5_des.plt`**
   - pH 5 transfer curve
   - X-axis: `reference.OuterVoltage`
   - Y-axis: `drain.TotalCurrent`
   - Surface charge: -1e10 cm⁻²

2. **`IdVref_pH6_Vds2_biofet_pH6_des.plt`**
   - pH 6 transfer curve
   - X-axis: `reference.OuterVoltage`
   - Y-axis: `drain.TotalCurrent`
   - Surface charge: -5e10 cm⁻²

3. **`IdVref_pH7_Vds2_biofet_pH7_des.plt`**
   - pH 7 transfer curve
   - X-axis: `reference.OuterVoltage`
   - Y-axis: `drain.TotalCurrent`
   - Surface charge: -1e11 cm⁻²

4. **`IdVref_pH8_Vds2_biofet_pH8_des.plt`**
   - pH 8 transfer curve
   - X-axis: `reference.OuterVoltage`
   - Y-axis: `drain.TotalCurrent`
   - Surface charge: -5e11 cm⁻²

5. **`IdVref_pH9_Vds2_biofet_pH9_des.plt`**
   - pH 9 transfer curve
   - X-axis: `reference.OuterVoltage`
   - Y-axis: `drain.TotalCurrent`
   - Surface charge: -8e11 cm⁻²

### Additional Plot Files (TDR format)

- `pH5_transfer_des.tdr`, `pH6_transfer_des.tdr`, etc. - TDR plot files for each pH
- `pH5_init_des.tdr`, `pH6_init_des.tdr`, etc. - Initial equilibrium solutions
- `pH5_vds2_des.tdr`, `pH6_vds2_des.tdr`, etc. - Solutions at VDS=2V

## Plotting in Inspect/SVisual

### To View All 5 Curves Together:

1. Open Inspect or SVisual
2. Load all 5 current files:
   - `IdVref_pH5_Vds2_biofet_pH5_des.plt`
   - `IdVref_pH6_Vds2_biofet_pH6_des.plt`
   - `IdVref_pH7_Vds2_biofet_pH7_des.plt`
   - `IdVref_pH8_Vds2_biofet_pH8_des.plt`
   - `IdVref_pH9_Vds2_biofet_pH9_des.plt`

3. For each curve, select:
   - **X-axis**: `reference.OuterVoltage`
   - **Y-axis**: `drain.TotalCurrent`

4. Plot in log scale (log Y-axis) to see:
   - Subthreshold exponential behavior
   - Threshold voltage shifts with pH
   - Sensitivity = dVth/dpH

## Expected Results

- **Threshold voltage shift**: ~40-59 mV/pH (Nernstian response)
- **Curve progression**: As pH increases, curves shift to the right (higher threshold)
- **Subthreshold slope**: Should be ~60-100 mV/decade in log scale
- **Current range**: Should span from pA (subthreshold) to mA (strong inversion)

## Notes

- All simulations use VDS=2V for transfer characteristics
- Surface charge at Oxide/OxideAsSemiconductor interface is the only parameter that changes between pH values
- The shift in threshold voltage demonstrates the pH sensitivity of the ISFET/BioFET device

