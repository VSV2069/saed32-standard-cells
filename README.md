# Digital Standard Library Cells: Inverter and Buffer (SAED 32/28 nm)

Project S3, French University in Armenia (UFAR), Faculty of Computer Science and Applied Mathematics,
carried out with the Microelectronic Circuits and Systems department of Synopsys Armenia.

Author: Vagharshak Saghatelyan (202405054)
Academic supervisor: Kristina Sargsyan, PhD · Technical supervisor: Sevak Ghukasyan (Synopsys Armenia)

## Overview

Two standard cells designed from schematic to post-layout verification in the SAED 32/28 nm educational PDK:

| Cell | Structure | Standard load | Post-layout delay (TT) | Max frequency (SS) |
|---|---|---|---|---|
| Inverter | 1 PMOS (0.35 µm) + 1 NMOS (0.20 µm) | 4 fF | 39.2 ps | 3075 MHz |
| Buffer | 6 tapered inverter stages, 2–3 fingers in stages 2–6 | 20 fF | 106 ps | 3280 MHz |

Specification: VDD = 1.05 V ± 10 %, −40 / 25 / 125 °C, 500 MHz, 100 ps input transition,
rise/fall mismatch ≤ 15 %, cell height 11 tracks × 0.152 µm = 1.672 µm, one metal layer.

## Repository layout

```
netlists/   schematic netlists of the two cells (.subckt INV, .subckt BUF)
sim/        HSPICE testbenches with all .meas statements and TT / FF / SS / FF-hot corners
scripts/    PMOS width sweep, input-capacitance check, run_all.sh
results/    measured values (schematic vs extracted) as CSV
docs/       final report
```

## How to run

Requirements: Synopsys HSPICE and the SAED 32/28 nm PDK (`saed32nm.lib`).

1. Point the `.lib` lines in `sim/*.sp` and `scripts/*.sp` to your PDK installation
   (default path: `../pdk/saed32nm.lib`).
2. From the repository root run `sh scripts/run_all.sh`.
3. Read the results in `results/`: `.mt0` = TT, `.mt1` = FF (−40 °C), `.mt2` = SS, `.mt3` = FF (+125 °C).

Post-layout simulation: in a testbench, replace the schematic `.include` with the StarRC output
(`.include '../extracted/starrc_results.spf'`). All measurements stay identical, so pre- and post-layout
results are directly comparable.

## Measurement definitions

| Quantity | Definition |
|---|---|
| Delay | 50 % input to 50 % output, average of tpLH and tpHL |
| Transition | 10 %–90 % of VDD |
| Mismatch | \|a − b\| / min(a, b) × 100 % |
| Duty cycle | output high time / output period |
| Dynamic / peak current | average / maximum of I(vvdd) from 1 ns to 10 ns |
| Input capacitance | ∫ I(vin) dt / VDD over one transition (`scripts/input_capacitance.sp`) |

## Status and open items

- Both cells: schematic, layout, DRC/LVS, StarRC extraction and post-layout simulation complete.
- Inverter rise/fall mismatch exceeds 15 % at FF (23 % delay, 19 % transition after extraction);
  `scripts/sweep_pmos_width.sp` finds the PMOS width that brings all corners within limits.
- Extracted input capacitance and buffer peak current are being re-measured with the definitions above.
- FF +125 °C corner added to the testbenches for worst-case leakage.

## Notes

The testbenches were reconstructed from the project presentation; the original lab decks are the reference.
PDK files are not included because they are distributed under the Synopsys University Program licence.
