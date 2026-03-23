# BioFET TCAD simulations (Sentaurus-style, ver3)

 *TCAD command decks, meshes, and reports for BioFET pH sensitivity — semiconductor device simulation (Synopsys Sentaurus workflow).*

## Overview

This repository holds **technology CAD (TCAD)** artifacts for **BioFET** (biosensor FET) studies: electrolyte parameters, meshing commands (`.cmd`), device simulation decks across **pH5–pH9**, saved states (`.sav`), plot files (`.plt`), and written reports.

It is **semiconductor process/device physics** work (electrostatics, drift-diffusion, Id–V curves vs pH), **not** quantum key distribution—see the separate `**dps-qkd-simulation*`* repository for QKD code.

## Key documents


| File                                         | Content                                          |
| -------------------------------------------- | ------------------------------------------------ |
| `BioFET_Simulation_Complete_Report.md`       | Full narrative report on the simulation campaign |
| `GEOMETRY_SCALING_SUMMARY.md`                | Geometry scaling notes                           |
| `README_pH_simulations.md`                   | pH sweep simulation readme                       |
| `electrolyte_params.par`                     | Electrolyte parameter file                       |
| `biofet_*.cmd`, `sdevice_*.cmd`, `sde_*.cmd` | Sentaurus tool command decks                     |
| `run_all_pH.sh`                              | Batch driver for pH sweeps (Unix shell)          |


## Toolchain

Assumes **Synopsys Sentaurus** (or compatible) TCAD environment with SDE / SDEVICE / INSPECT as used in the original project.

## License

Simulation decks and reports are research outputs.