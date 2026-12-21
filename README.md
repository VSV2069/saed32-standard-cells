<div align="center">

<img src="assets/banner.svg" alt="Digital Standard Cells: Inverter and Buffer in SAED 32/28 nm" width="100%"/>

<br/>

![PDK](https://img.shields.io/badge/PDK-SAED%2032%2F28%20nm-4b2d7f)
![HSPICE](https://img.shields.io/badge/Synopsys-HSPICE-1e3a5f)
![StarRC](https://img.shields.io/badge/extraction-StarRC-3b6ea5)
![Corners](https://img.shields.io/badge/corners-TT%20%C2%B7%20FF%20%C2%B7%20SS-f2a03d)
![Cells](https://img.shields.io/badge/cells-Inverter%20%2B%20Buffer-6b7280)
![Status](https://img.shields.io/badge/post--layout-complete-3fa66b)

**Do two hand-designed standard cells still meet their specification after layout, at every process, voltage and temperature corner?**

[Overview](#-overview) · [Specification](#-specification-check) · [Flow](#-design-flow) · [Inverter](#-inverter) · [Buffer](#-buffer) · [Layout effects](#-what-layout-changed) · [Open issues](#-open-issues) · [Run it](#-run-it-yourself) · [Report](#-full-report)

</div>

---

## 📌 Overview

**Project S3** at the French University in Armenia (UFAR), Faculty of Computer Science and Applied Mathematics, carried out with the Microelectronic Circuits and Systems department of **Synopsys Armenia**.

Standard cells are the building blocks of every digital chip. This project takes two of them, an **Inverter** and a **Buffer**, through the full cell flow: schematic, sizing, layout, DRC/LVS, parasitic extraction and post-layout simulation.

<table>
<tr>
<td align="center"><h2>2</h2>cells<br/><sub>14 transistors in total</sub></td>
<td align="center"><h2>39.2 ps</h2>inverter delay<br/><sub>4 fF load, TT</sub></td>
<td align="center"><h2>106 ps</h2>buffer delay<br/><sub>20 fF load, TT</sub></td>
<td align="center"><h2>&gt; 3 GHz</h2>max frequency<br/><sub>both cells, slow corner</sub></td>
<td align="center"><h2>1.672 µm</h2>cell height<br/><sub>11 tracks, 1 metal layer</sub></td>
</tr>
</table>

<sub>All values are post-layout (extracted).</sub>

> [!IMPORTANT]
> **Headline result.** Both cells run about **6× faster than the 500 MHz target**, even at the slow corner. The **buffer meets every requirement**. The **inverter meets all but the two mismatch limits**: at the fast (FF) corner its rise/fall mismatch is **23 %** for delay and **19 %** for output transition, above the 15 % limit.

---

## 🎯 Specification check

Post-layout values at the worst corner for each requirement:

| Requirement | Target | Inverter | Buffer |
|---|:---:|:---:|:---:|
| Operating frequency | ≥ 500 MHz | ✅ 3075 MHz | ✅ 3280 MHz |
| Delay mismatch | ≤ 15 % | ❌ **23 %** (FF) | ✅ 10.5 % (FF) |
| Output transition mismatch | ≤ 15 % | ❌ **19 %** (FF) | ✅ 11.5 % (SS) |
| Duty cycle | ≈ 50 % | ✅ 50.3 % | ✅ 50.31 % |
| Switching point (VDD = 0.945 V) | ≈ VDD/2 | ✅ 0.432 V | ✅ 0.422 V |
| Cell height | 1.672 µm | ✅ 1.672 µm | ✅ 1.672 µm |
| Metal layers | 1 | ✅ 1 | ✅ 1 |

### Simulation corners

<img src="assets/pvt_corners.png" align="right" width="48%" alt="The three corners plotted by supply voltage and temperature"/>

| Corner | Supply | Temp. |
|---|:---:|:---:|
| **TT** typical | 1.05 V | +25 °C |
| **FF** fast | 1.155 V | −40 °C |
| **SS** slow | 0.945 V | +125 °C |

Input: 500 MHz pulse with 100 ps edges.

The testbenches also contain an **FF +125 °C** corner for worst-case leakage. Its results are not in the tables yet.

<br clear="right"/>

---

## 🧭 Design flow

```mermaid
flowchart TD
    A["📋 Specification<br/>corners · 500 MHz · 11 tracks"] --> B["✏️ Schematic<br/>SPICE netlist"]
    B --> C["📈 HSPICE simulation<br/>TT · FF · SS"]
    C --> D{"Meets the spec?"}
    D -->|no| B
    D -->|yes| E["📐 Layout<br/>1.672 µm height · 1 metal"]
    E --> F{"DRC and LVS clean?"}
    F -->|no| E
    F -->|yes| G["🧲 StarRC extraction<br/>parasitic R and C"]
    G --> H["✅ Post-layout simulation<br/>same measurements"]
    H --> I["📊 Schematic vs extracted"]

    style D fill:#fff4dd,stroke:#f2a03d,color:#222
    style F fill:#fff4dd,stroke:#f2a03d,color:#222
    style H fill:#dff3e6,stroke:#3fa66b,color:#222
```

The testbench stays the same before and after layout. Only the included netlist changes, so the two sets of results can be compared directly.

---

## 🔻 Inverter

One PMOS (0.35 µm) and one NMOS (0.20 µm), a width ratio of **1.75**. Standard load: 4 fF.

<table>
<tr>
<td width="46%"><img src="assets/inverter_schematic.png" alt="Inverter schematic with PMOS M0 and NMOS M1"/><br/><sub><b>Schematic.</b> PMOS pulls the output up, NMOS pulls it down.</sub></td>
<td width="54%"><img src="assets/inverter_layout.png" alt="Inverter layout diagram"/><br/><sub><b>Layout organisation.</b> Illustrative diagram drawn to the netlist widths, not a layout-tool screenshot.</sub></td>
</tr>
</table>

| Metric | Corner | Schematic | Extracted |
|---|:---:|:---:|:---:|
| Average delay | TT | 43.4 ps | **39.2 ps** |
| Average output transition | TT | 82.8 ps | **77.7 ps** |
| Maximum frequency | SS | 3019 MHz | **3075 MHz** |
| Maximum load | SS | 37 fF | **41 fF** |
| Average dynamic current | FF | 5.04 µA | **4.26 µA** |
| Leakage current | FF | 2.21 µA | **2.16 µA** |

<details>
<summary><b>📈 Waveforms at TT, FF and SS</b></summary>
<br/>
<p align="center"><img src="assets/inverter_waveforms.png" width="95%" alt="Inverter input and output waveforms at three corners"/></p>
</details>

---

## 🔺 Buffer

Six inverters in a chain, each wider than the one before. Stages 2–6 are folded into 2–3 fingers to fit the cell height. Standard load: 20 fF. Area: **5.08 µm²**.

<p align="center"><img src="assets/buffer_schematic.png" width="90%" alt="Six-stage buffer schematic"/></p>

<p align="center"><img src="assets/buffer_layout.png" width="90%" alt="Six-stage buffer layout diagram"/><br/><sub><b>Layout organisation.</b> Illustrative diagram drawn to the netlist widths and finger counts, not a layout-tool screenshot.</sub></p>

| Metric | Corner | Schematic | Extracted |
|---|:---:|:---:|:---:|
| Average delay | TT | 72.35 ps | **106 ps** |
| Average output transition | TT | 74.94 ps | **85.54 ps** |
| Maximum frequency | SS | 3990 MHz | **3280 MHz** |
| Maximum load | SS | 166 fF | **147 fF** |
| Average dynamic current | FF | 16.7 µA | **35.4 µA** |
| Leakage current | FF | 24.8 µA | **16.8 µA** |

### Were six stages the right choice?

<table>
<tr>
<td width="50%"><img src="assets/stage_count.png" alt="Theoretical buffer delay against number of stages"/><br/><sub><b>Theory.</b> Four stages are optimal; six cost about 13 % more delay.</sub></td>
<td width="50%"><img src="assets/buffer_stage_width.png" alt="Total transistor width of each buffer stage"/><br/><sub><b>This design.</b> Stages 4–6 are almost the same size, so they add delay but little drive.</sub></td>
</tr>
</table>

Six stages keep the first stage as small as a single inverter and still drive up to 147 fF. A four-stage version is the next design to compare.

<details>
<summary><b>📈 Waveforms before and after layout</b></summary>
<br/>
<p align="center"><b>Schematic</b><br/><img src="assets/buffer_waveforms_schematic.png" width="95%" alt="Buffer waveforms from the schematic netlist"/></p>
<p align="center"><b>Extracted</b><br/><img src="assets/buffer_waveforms_extracted.png" width="95%" alt="Buffer waveforms from the extracted netlist"/></p>
</details>

---

## 🔬 What layout changed

<p align="center"><img src="assets/layout_impact.png" width="85%" alt="Percentage change of key metrics from schematic to extracted netlist"/></p>

- **Inverter:** small changes, and several metrics improve. Delay falls by 10 %.
- **Buffer:** delay rises by **47 %** and dynamic current by **112 %**. The wires between its six stages add capacitance that is charged in every cycle.

### Rise/fall mismatch at every corner

<p align="center"><img src="assets/mismatch_by_corner.png" width="85%" alt="Rise and fall mismatch by corner against the 15 percent limit"/></p>

---

## 🚧 Open issues

| Issue | What is known | Next step |
|---|---|---|
| Inverter mismatch at FF | 23 % delay, 19 % transition | Run [`sweep_pmos_width.sp`](scripts/sweep_pmos_width.sp) and choose a width that passes at all corners |
| Extracted input capacitance | 47.5 aF against 214 aF in the schematic, which is not plausible | Re-measure with [`input_capacitance.sp`](scripts/input_capacitance.sp) |
| Buffer peak current | 330.3 (schematic) against 13.7 (extracted), unit uncertain | Re-measure from 1 ns to 10 ns |
| Hot leakage | Current values are at −40 °C | Run the FF +125 °C corner |

> [!NOTE]
> The testbenches in `sim/` were **reconstructed from the project presentation**. The original lab decks remain the reference.

<details>
<summary><b>🔭 Roadmap</b></summary>
<br/>
<p align="center"><img src="assets/roadmap.png" width="90%" alt="Four-phase roadmap"/></p>
</details>

---

## 🚀 Run it yourself

**You need** Synopsys HSPICE and the SAED 32/28 nm PDK (`saed32nm.lib`).

```bash
git clone https://github.com/VSV2069/saed32-standard-cells.git
cd saed32-standard-cells
# put the PDK library at pdk/saed32nm.lib, or edit the .lib lines in sim/ and scripts/
sh scripts/run_all.sh
```

| Output file in `results/` | Corner |
|---|---|
| `.mt0` | TT |
| `.mt1` | FF, −40 °C |
| `.mt2` | SS |
| `.mt3` | FF, +125 °C (not in the PMOS sweep) |

**Post-layout run:** in the testbench, replace the schematic `.include` with the StarRC output, `.include '../extracted/starrc_results.spf'`. The extracted netlist is not in this repository.

<details>
<summary><b>📏 How each quantity is measured</b></summary>

| Quantity | Definition |
|---|---|
| Delay | 50 % input to 50 % output, average of tpLH and tpHL |
| Transition | 10 %–90 % of VDD |
| Mismatch | \|a − b\| / min(a, b) × 100 % |
| Duty cycle | output high time / output period |
| Dynamic / peak current | average / maximum of I(vvdd) from 1 ns to 10 ns |
| Input capacitance | ∫ I(vin) dt / VDD over one transition |

</details>

<details>
<summary><b>📁 Repository structure</b></summary>

```text
saed32-standard-cells/
├── netlists/      ← schematic netlists: inverter.sp, buffer.sp
├── sim/           ← HSPICE testbenches with measurements and corners
├── scripts/       ← PMOS width sweep, input-capacitance check, run_all.sh
├── results/       ← measured values, schematic vs extracted, as CSV
├── docs/          ← full project report
└── assets/        ← figures used in this README
```

</details>

---

## 📚 Full report

📄 **[Standard Cells: Inverter and Buffer Report](docs/Standard%20Cells%20Inverter%20Buffer%20Report.docx)** (Word)

📊 **Data:** [Inverter](results/inverter_measurements.csv) · [Buffer](results/buffer_measurements.csv) · [Rise/fall mismatch](results/rise_fall_mismatch.csv)

| Role | Name |
|---|---|
| Author | Vagharshak Saghatelyan (202405054) |
| Academic supervisor | Kristina Sargsyan, PhD |
| Technical supervisor | Sevak Ghukasyan, Synopsys Armenia |

---

<div align="center">

<sub>PDK files are not included: they are distributed under the Synopsys University Program licence.</sub>

Made by [**VSV2069**](https://github.com/VSV2069) · Project S3, UFAR · with Synopsys Armenia

</div>
