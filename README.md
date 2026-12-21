# VLSI Design Internship — Task 02: Specify Logic (`digital_controller`)

## Overview
This project implements and verifies a synthesizable combinational logic module (`digital_controller`) in Verilog. The output `out` is asserted (`1`) only when `enable` is high (`1`), both `input_a` and `input_b` are high (`1`), and the active-high `reset` signal is de-asserted (`0`).

## Tools Used
* **Editor:** Visual Studio Code
* **Compiler & Simulator:** Icarus Verilog (`iverilog` / `vvp`)
* **Waveform Viewer:** GTKWave

## Files Included
* `digital_controller.v` — Synthesizable RTL Verilog design source.
* `tb_digital_controller.v` — Self-contained Verilog testbench generating VCD waveforms.
* `validation-template (1).csv` — Validation table containing three test cases (`T01`–`T03`) with expected vs. observed results.
* `waveform.png` — GTKWave simulation timing diagram confirming signal behavior.
* `dump.vcd` — Value Change Dump simulation output file.

## Steps to Reproduce
1. Open a terminal in the project root directory (`VLSI_Task02_Specify_Logic`).
2. Compile the RTL design and testbench:
   ```bash
   iverilog -o sim.out digital_controller.v tb_digital_controller.v
   ```
3. Run the simulation to generate `dump.vcd`:
   ```bash
   vvp sim.out
   ```
4. View the waveform in GTKWave:
   ```bash
   gtkwave dump.vcd
   ```

## Assumptions & Limitations
* **Assumptions:** All inputs (`reset`, `enable`, `input_a`, `input_b`) are single-bit synchronous/level-driven digital signals. `reset` is active-high and overrides `enable`.
* **Limitations:** The module is purely combinational (`assign` statement) with zero gate delay modeled in RTL; timing delays (`#10`) are applied only within the testbench for simulation clarity. All test vectors are synthetic.
*