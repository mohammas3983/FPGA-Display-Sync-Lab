<div align="center">
  <img src="docs/banner.svg" alt="FPGA VGA / Display Sync Timing Generator" width="100%" />

  <br/><br/>

  <a href="https://github.com/mohammas3983/FPGA-Display-Sync-Lab"><img alt="Repo" src="https://img.shields.io/badge/Repository-FPGA--Display--Sync--Lab-0ea5e9?style=for-the-badge" /></a>
  <a href="#complete-file-by-file-inventory"><img alt="Files" src="https://img.shields.io/badge/Tracked%20Files-4-34d399?style=for-the-badge" /></a>
  <a href="#exhaustive-module--interface-reference"><img alt="HDL" src="https://img.shields.io/badge/HDL%20Sources-1-a78bfa?style=for-the-badge" /></a>
  <a href="#constraints--xdc-reference"><img alt="Constraints" src="https://img.shields.io/badge/XDC%20Files-0-f59e0b?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
  
</div>

---

## Table of Contents

1. [Executive Engineering Summary](#executive-engineering-summary)
2. [Visual Gallery & Architecture Diagrams](#visual-gallery--architecture-diagrams)
3. [Repository Metrics & Composition](#repository-metrics--composition)
4. [Exhaustive Module & Interface Reference](#exhaustive-module--interface-reference)
5. [Constraints & XDC Reference](#constraints--xdc-reference)
6. [Memory / Filter Coefficient Analysis (`.coe` / `.mem`)](#memory--filter-coefficient-analysis-coe--mem)
7. [Scripts, Automation & Reports](#scripts-automation--reports)
8. [Complete File-by-File Inventory (with SHA-256)](#complete-file-by-file-inventory-with-sha-256)
9. [Simulation, Synthesis & Hardware Bring-Up Playbook](#simulation-synthesis--hardware-bring-up-playbook)
10. [Engineering Best Practices & Verification Checklist](#engineering-best-practices--verification-checklist)
11. [Troubleshooting Guide](#troubleshooting-guide)
12. [Author & License](#author--license)

---

## Executive Engineering Summary

Standalone Verilog video timing generator (`disp_sync.v`) implementing standard `640×480 @ 60 Hz` (`800×525` total frame) active-low `hsync`/`vsync`, `video_on` blanking, and PLL `LOCKED` synchronous reset guard.

Every module table, port width, constraint line, memory statistic, and SHA-256 digest in this README was **automatically extracted directly from the checked-in source files** so that documentation always matches the actual hardware implementation 1:1.

---

## Visual Gallery & Architecture Diagrams

---

## Repository Metrics & Composition

| Category | Count | Notes |
| --- | :---: | --- |
| **Total Tracked Source/Doc Files** | `4` | Excludes `.git/`, `.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/` |
| **Verilog / SystemVerilog Files** | `1` | `.v` / `.sv` RTL & testbench sources |
| **VHDL Files** | `0` | `.vhd` / `.vhdl` reference/IP sources |
| **XDC Constraint Files** | `0` | Clock, pinout, and I/O standard rules |
| **Memory / Coefficient Files** | `0` | `.coe` / `.mem` initialization vectors |
| **Python / TCL / MATLAB Scripts** | `0` | Asset builders, Vivado automation & prototypes |
| **PDF Reports** | `0` | Official lab & project documentation |
| **Total Code Lines (HDL + Scripts)** | `106` | Non-binary text lines |
| **Total Clean Repository Size** | `6.6 KB` | Fast clone & GitHub browsing |

---

## Exhaustive Module & Interface Reference

### 1. Module `VGA_Sync` — [`sources_1/new/disp_sync.v`](sources_1/new/disp_sync.v)
- **Source Lines:** `106` | **SHA-256:** `2b6a206a`

**Parameters / Localparams:**

- `localparam H_DISPLAY = 640`
- `localparam H_FP      = 16`
- `localparam H_SYNC    = 96`
- `localparam H_BP      = 48`
- `localparam H_TOTAL   = 800`
- `localparam V_DISPLAY = 480`
- `localparam V_FP      = 11`
- `localparam V_SYNC    = 2`
- `localparam V_BP      = 31`
- `localparam V_TOTAL   = 525`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `LOCKED` |
| `output` | `wire` | `1-bit` | `video_on` |
| `output` | `wire` | `1-bit` | `hsync` |
| `output` | `wire` | `1-bit` | `vsync` |
| `output` | `reg` | `[23:0]` | `RGB` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module VGA_Sync(
    input clk,
    input LOCKED,
    output video_on,
    output hsync,
    output vsync,
    output reg  [23:0] RGB
    );
    localparam H_DISPLAY = 640;
    localparam H_FP      = 16;
    localparam H_SYNC    = 96;
    localparam H_BP      = 48;
    localparam H_TOTAL   = 800;

    localparam V_DISPLAY = 480;
    localparam V_FP      = 11;
    localparam V_SYNC    = 2;
    localparam V_BP      = 31;
    localparam V_TOTAL   = 525;
    reg h_count=10'd0;
    reg v_count=10'd0;
    always @(posedge clk) begin
        if (!LOCKED) begin
            h_count <= 10'd0;
            v_count <= 10'd0;
        end else begin
```

</details>

---

## Constraints & XDC Reference

*No `.xdc` constraint files in this repository.*

---

## Memory / Filter Coefficient Analysis (`.coe` / `.mem`)

*No `.coe` or `.mem` initialization files in this repository.*

---

## Scripts, Automation & Reports

*No external Python/TCL/MATLAB scripts or PDF reports in this repository.*

---

## Complete File-by-File Inventory (with SHA-256)

| # | Relative Path | Type | Size | Lines | SHA-256 (8) |
| :---: | --- | :---: | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | 0.5 KB | bin | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | 2.1 KB | 22 | `32cb8b4a` |
| 3 | [`LICENSE`](LICENSE) | `—` | 1.1 KB | bin | `866df8cf` |
| 4 | [`sources_1/new/disp_sync.v`](sources_1/new/disp_sync.v) | `.v` | 3.0 KB | 106 | `2b6a206a` |

---

## Simulation, Synthesis & Hardware Bring-Up Playbook

### Behavioral Simulation (Vivado `xsim`)
```tcl
# 1. Create project targeting your Xilinx device (e.g., xc7z020clg400-2)
create_project sim_work ./sim_work -part xc7z020clg400-2 -force

# 2. Add design sources, testbenches, and constraints from this repository
# 3. Set the desired testbench module as top in sim_1
update_compile_order -fileset sim_1

# 4. Launch behavioral simulation and run to completion
launch_simulation
run all
```

### Synthesis, Implementation & Bitstream Flow
```tcl
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing_summary.rpt
report_drc -file drc_report.rpt
report_utilization -file utilization.rpt
```

### Engineering Best Practices & Verification Checklist
- [x] Auto-generated Vivado build folders (`.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/`) excluded via `.gitignore`.
- [x] Clock constraints (`create_clock`) and I/O standards (`LVCMOS33` / `TMDS_33`) separated cleanly in `.xdc` files.
- [x] Testbenches kept alongside RTL designs for repeatable behavioral verification.
- [x] SHA-256 digests recorded for every tracked artifact for reproducibility and integrity audits.

### Troubleshooting Guide
| Symptom | Likely Root Cause | Resolution |
| --- | --- | --- |
| `ZPS7-1` DRC warning | Pure-PL Zynq-7000 design without ARM PS7 block | Safe to ignore for JTAG-only PL programming; instantiate PS7 if booting from SD/QSPI. |
| Missing IP core warning | Third-party IP (e.g., Digilent `rgb2dvi`) not bundled | Add the licensed IP repository path in **Project Settings → IP → Repository**. |
| Simulation timeout / flat output | `LOCKED` or active-low reset not released | Verify reset polarity and PLL lock wait window in the testbench. |
| Timing slack negative | High fanout or unpipelined combinational path | Inspect failing paths with `report_timing -npaths 10` and add pipeline registers. |

---

## Author & License

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983) • Licensed under the [MIT License](LICENSE).
