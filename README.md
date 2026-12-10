# 🧮 ALU-Design-65nm-CMOS

**Design of a 4-bit Arithmetic and Logic Unit (ALU) with 16 operations: from HDL and testbench to transistor-level implementation in 65 nm CMOS.**

> Course project: *ECE 316, Digital Circuit Design*, Faculty of Engineering, Ain Shams University (iCHEP COMM Program), Spring 2025

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Specifications](#-specifications)
- [Architecture](#-architecture)
- [Operations](#-operations)
- [HDL Design & Testbench](#-hdl-design--testbench)
- [Transistor-Level Design](#-transistor-level-design)
- [Simulation Results](#-simulation-results)
- [Extra Work](#-extra-work)
- [Repository Structure](#-repository-structure)
- [Getting Started](#-getting-started)
- [Team](#-team)

---

## 🔍 Overview

This project implements an ALU that executes arithmetic and logic operations on two 4-bit signed inputs. The design is described in HDL (Verilog or VHDL), verified with a testbench covering all operations, and then implemented at transistor level in a 65 nm CMOS technology using Cadence. The circuit-level simulations report worst-case delay and power consumption at the maximum operating frequency.

---

## 📐 Specifications

| Item | Value |
|------|-------|
| Inputs | `a[3:0]`, `b[3:0]` (signed) |
| Select | `sel[3:0]` |
| Output | `y[7:0]` (signed) |
| Technology | 65 nm CMOS |
| Supply voltage | 1.2 V |
| Output load | 5 pF |
| Implementation style | Free choice (complementary CMOS, ratioed, DCVSL, pass-transistor, dynamic, or a mix) |

---

## 🏗 Architecture

The MSB of `sel` chooses between the arithmetic and logic outputs. The lower 3 bits choose the operation inside the selected unit.

```
        a[3:0] ──┬──────────────▶ ┌────────────┐ ──4──┐
        b[3:0] ──┤                │ Logic Unit │      │      ┌─────┐
                 │                └────────────┘      ├────▶ │ MUX │ ──▶ y[7:0]
                 │                ┌─────────────────┐ │      └─────┘
                 └──────────────▶ │ Arithmetic Unit │─┘8       ▲
                                  └─────────────────┘         │
        sel[3:0] ───────────────────────────────────────── sel[3]
```

*Replace this sketch with your block diagram, for example `docs/images/alu_block_diagram.png`.*

---

## 🔢 Operations

### Arithmetic Unit (`sel[3] = 0`)

| `sel` | Operation |
|-------|-----------|
| `0000` | Increment a |
| `0001` | Increment b |
| `0010` | Transfer a |
| `0011` | Transfer b |
| `0100` | Decrement a |
| `0101` | Multiply a and b |
| `0110` | Add a and b |
| `0111` | Subtract a and b (a is assumed to be larger) |

### Logic Unit (`sel[3] = 1`)

| `sel` | Operation |
|-------|-----------|
| `1000` | Complement a |
| `1001` | Complement b |
| `1010` | AND |
| `1011` | OR |
| `1100` | XOR |
| `1101` | XNOR |
| `1110` | NAND |
| `1111` | NOR |

---

## 💻 HDL Design & Testbench

- ALU coded in Verilog / VHDL with signed inputs and outputs
- Testbench exercises all 16 operations (add the corner cases you chose, such as min/max values, zero, and overflow-prone inputs)
- Waveforms and the pass/fail summary are in the report

*Add the module name and file names you used.*

---

## 🔬 Transistor-Level Design

- Schematics built in Cadence Virtuoso (block diagram and transistor level)
- Logic style(s) used: *fill in (for example complementary CMOS for the logic unit and a mixed style for the multiplier)*
- Reusable cells (inverter, NAND, XOR, full adder, etc.) created as symbols and instantiated across the design

*Add schematic screenshots, for example `docs/images/schematics/`.*

---

## 📊 Simulation Results

Circuit-level simulation at the stated conditions (65 nm, 1.2 V, 5 pF load):

| Metric | Condition | Result |
|--------|-----------|--------|
| Worst-case propagation delay | Worst-case operation and input transition | *fill in* |
| Maximum operating frequency | From the worst-case delay | *fill in* |
| Power consumption | At maximum frequency | *fill in* |

*Add the waveforms (HDL simulation and circuit-level simulation) and the corner or operation that gave the worst-case delay.*

---

## ⭐ Extra Work

Optional extras mentioned in the project brief. Remove any you did not do.

- [ ] Fastest and most efficient architecture
- [ ] Layout of the custom-digital implementation
- [ ] FPGA implementation of the semi-custom implementation

---

## 📂 Repository Structure

*Adjust to match your upload.*

```
.
├── README.md
├── docs/
│   ├── ALU_Report.pdf          # Code, testbench, waveforms and all circuits
│   └── images/                 # Block diagram, schematics, waveforms
├── hdl/
│   ├── alu.v                   # ALU design
│   └── alu_tb.v                # Testbench
├── cadence/                    # Schematics and simulation setups
│   └── ...
└── fpga/                       # Optional: FPGA implementation files
```

---

## 🚀 Getting Started

### HDL simulation

```bash
# Icarus Verilog example, adjust to your simulator and file names
iverilog -o alu_sim hdl/alu.v hdl/alu_tb.v
vvp alu_sim
gtkwave dump.vcd
```

For ModelSim/QuestaSim:

```bash
vlib work
vlog hdl/alu.v hdl/alu_tb.v
vsim -c work.alu_tb -do "run -all; quit"
```

### Circuit-level simulation

Open the Cadence library in `cadence/`, load the schematic and run the saved simulation setup (65 nm PDK, 1.2 V supply, 5 pF load on each output).

---

## 👥 Team

| Name | Email |
|------|-------|
| *Member 1* | *email* |
| *Member 2* | *email* |
| *Member 3* | *email* |

**Course:** ECE 316, Digital Circuit Design (Spring 2025) · **Instructor:** Prof. Sameh A. Ibrahim

---

## 📜 License

Developed for educational purposes. Add a license before making the repository public.
