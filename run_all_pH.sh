#!/bin/bash
# Script to run all pH-dependent BioFET simulations

echo "=========================================="
echo "Running BioFET pH Simulations (pH 5-9)"
echo "=========================================="

# Check if mesh exists
if [ ! -f "biofet_msh.tdr" ]; then
    echo "Error: Mesh file biofet_msh.tdr not found!"
    echo "Please run: sde -e -l sde_dvs.cmd first"
    exit 1
fi

echo ""
echo "Running pH 5 simulation..."
sdevice sdevice_pH5.cmd

echo ""
echo "Running pH 6 simulation..."
sdevice sdevice_pH6.cmd

echo ""
echo "Running pH 7 simulation..."
sdevice sdevice_pH7.cmd

echo ""
echo "Running pH 8 simulation..."
sdevice sdevice_pH8.cmd

echo ""
echo "Running pH 9 simulation..."
sdevice sdevice_pH9.cmd

echo ""
echo "=========================================="
echo "All simulations completed!"
echo "=========================================="
echo ""
echo "Transfer characteristic plots:"
echo "  - IdVref_pH5_Vds2_biofet_pH5_des.plt"
echo "  - IdVref_pH6_Vds2_biofet_pH6_des.plt"
echo "  - IdVref_pH7_Vds2_biofet_pH7_des.plt"
echo "  - IdVref_pH8_Vds2_biofet_pH8_des.plt"
echo "  - IdVref_pH9_Vds2_biofet_pH9_des.plt"
echo ""
echo "See README_pH_simulations.md for plotting instructions"

