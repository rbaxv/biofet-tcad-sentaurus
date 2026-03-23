File {
  Grid      = "biofet_msh.tdr"
  Plot      = "biofet_pH8"
  Current   = "biofet_pH8"
  Output    = "biofet_pH8.log"
  Parameter = "electrolyte_params.par"
}

Electrode {
  { Name="source"     Voltage=0.0 }
  { Name="drain"      Voltage=0.0 }
  { Name="substrate"  Voltage=0.0 }
  { Name="reference"  Voltage=0.0 WorkFunction=4.6 }
}

Physics {
  Temperature = 300
  Fermi
  Mobility( DopingDep HighFieldsat Enormal )
  Recombination( SRH(DopingDep) Auger )
  EffectiveIntrinsicDensity( BandGapNarrowing(OldSlotboom) )
}

Physics(Material="OxideAsSemiconductor") {
  Fermi
  Mobility( ConstantMobility )
  Recombination( SRH )
}

Physics(MaterialInterface="Silicon/Oxide") {
  Charge(Uniform Conc=-1e10)
  Recombination(SurfaceSRH)
}

Physics(MaterialInterface="Oxide/OxideAsSemiconductor") {
* pH 8: Surface charge = -5e11 cm^-2
  Charge(Uniform Conc=-5e11)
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
  -CheckUndefinedModels
}

Solve {
  Coupled(Iterations=100 LineSearchDamping=1e-4) { Poisson }
  Coupled(Iterations=100) { Poisson Electron Hole }
  Plot(FilePrefix="pH8_init" NoOverwrite)
  
  Quasistationary(
    InitialStep=0.01 MaxStep=0.02 MinStep=0.001
    Goal { Name="drain" Voltage=0.1 }
  ) {
    Coupled { Poisson Electron Hole }
  }
  Plot(FilePrefix="pH8_vds01" NoOverwrite)
  
  NewCurrentFile="IdVref_pH8_Vds01_"
  Quasistationary(
    InitialStep=0.05 MaxStep=0.1 MinStep=0.001
    Goal { Name="reference" Voltage=3.0 }
  ) {
    Coupled { Poisson Electron Hole }
    CurrentPlot(Time=(Range=(0 1) Intervals=100))
  }
  Plot(FilePrefix="pH8_transfer" NoOverwrite)
}

