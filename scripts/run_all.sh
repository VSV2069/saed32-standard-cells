#!/bin/sh
# Runs every testbench and collects the measurement files.
# Usage: sh scripts/run_all.sh   (from the repository root)
set -e
cd sim
hspice inverter_tb.sp -o ../results/inverter
hspice buffer_tb.sp   -o ../results/buffer
cd ../scripts
hspice sweep_pmos_width.sp -o ../results/sweep_pmos
echo "Done. Measurement files (.mt0 = TT, .mt1 = FF, .mt2 = SS, .mt3 = FF hot) are in results/"
