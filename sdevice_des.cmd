File {
  Grid      = "biofet_msh.tdr"
  Plot      = "biofet_des"
  Current   = "biofet_des"
  Output    = "biofet_des.log"
  Parameter = "electrolyte_params.par"
}

Electrode {
  { Name="source"     Voltage=0.0 }
  { Name="drain"      Voltage=0.0 }
  { Name="substrate"  Voltage=0.0 }
  { Name="reference"  Voltage=0.0 WorkFunction=4.6 }
}

Physics {
* Standard semiconductor physics for Si regions
  Temperature = 300
  Fermi
  Mobility( DopingDep HighFieldsat Enormal )
  Recombination( SRH(DopingDep) Auger )
  EffectiveIntrinsicDensity( BandGapNarrowing(OldSlotboom) )
}

Physics(Material="OxideAsSemiconductor") {
* Electrolyte region physics - uses OxideAsSemiconductor material
* Parameters defined in parameter file with Material-specific syntax
  Fermi
  Mobility( ConstantMobility )
  Recombination( SRH )
}

Physics(MaterialInterface="Silicon/Oxide") {
* Interface charge at Si/SiO2 boundary
  Charge(Uniform Conc=-1e10)
  Recombination(SurfaceSRH)
}

Physics(MaterialInterface="Oxide/OxideAsSemiconductor") {
* Surface charge at oxide/electrolyte interface
* Adjusted to -1e11 cm^-2 for proper threshold positioning
* Ensures sweep 0→3V covers subthreshold + strong inversion
* Strong enough to shift Vth but not overwhelming gate modulation
  Charge(Uniform Conc=-1e11)
}

Plot {
  eDensity hDensity
  eCurrent hCurrent
  TotalCurrent/Vector
  Potential ElectricField/Vector
  eQuasiFermiPotential hQuasiFermiPotential
  ConductionBandEnergy ValenceBandEnergy
  BandGap
  eMobility hMobility
  DopingConcentration SpaceCharge
  eGradQuasiFermi/Vector hGradQuasiFermi/Vector
}

Math {
  Extrapolate
  Derivatives
  RelErrControl
  Digits=5
  ErRef(electron)=1e6
  ErRef(hole)=1e6
  Notdamped=50
  Iterations=30
  Method=Blocked
  SubMethod=ParDiSo
  Number_of_threads=4
  CDensityMin=1e0
* Skip undefined model warnings for OxideAsSemiconductor
  -CheckUndefinedModels
}

Solve {
* Initial equilibrium solution
  Coupled(Iterations=100 LineSearchDamping=1e-4) { Poisson }
  Coupled(Iterations=100) { Poisson Electron Hole }
  Plot(FilePrefix="n1_init" NoOverwrite)
  
* Step 1: Apply moderate drain bias (VDS=2V for saturation regime)
* Higher VDS pushes device into saturation → introduces nonlinearity in Id-Vref
* This ensures transfer curve shows proper MOSFET behavior, not just ohmic
  Quasistationary(
    InitialStep=0.05 MaxStep=0.1 MinStep=0.001
    Goal { Name="drain" Voltage=2.0 }
  ) {
    Coupled { Poisson Electron Hole }
  }
  Plot(FilePrefix="n2_vds2" NoOverwrite)
  
* Step 2: Transfer characteristics (ID vs VREF) at VDS=2V - THE KEY PLOT
* Sweep from 0→3V to capture full range: subthreshold → threshold → strong inversion
* At VDS=2V, device enters saturation, making Id-Vref curve non-linear
  NewCurrentFile="IdVref_Vds2_"
  Quasistationary(
    InitialStep=0.05 MaxStep=0.1 MinStep=0.001
    Goal { Name="reference" Voltage=3.0 }
  ) {
    Coupled { Poisson Electron Hole }
    CurrentPlot(Time=(Range=(0 1) Intervals=100))
  }
  Plot(FilePrefix="n3_transfer" NoOverwrite)
  
* Step 3: Fine sweep around threshold for detailed subthreshold analysis
* Narrower sweep focused on threshold region for better subthreshold resolution
  NewCurrentFile="IdVref_fine_"
  Quasistationary(
    InitialStep=0.02 MaxStep=0.05 MinStep=0.001
    Goal { Name="reference" Voltage=2.0 }
  ) {
    Coupled { Poisson Electron Hole }
    CurrentPlot(Time=(Range=(0 1) Intervals=75))
  }
  Plot(FilePrefix="n3_transfer_fine" NoOverwrite)
  
* Step 4: Output characteristics (ID vs VDS at fixed VREF=3V)
* Full output curve sweep for complete device characterization
  NewCurrentFile="IdVds_Vref3_"
  Quasistationary(
    InitialStep=0.1 MaxStep=0.5 MinStep=0.01
    Goal { Name="drain" Voltage=10.0 }
  ) {
    Coupled { Poisson Electron Hole }
    CurrentPlot(Time=(Range=(0 1) Intervals=50))
  }
  Plot(FilePrefix="n4_output" NoOverwrite)
}
