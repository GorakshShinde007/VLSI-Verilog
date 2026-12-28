<div align="center">

# VLSI-Verilog

### Digital Design | RTL Modeling | FPGA Implementation

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge)
![Vivado](https://img.shields.io/badge/Tool-AMD%20Vivado-red?style=for-the-badge)
![FPGA](https://img.shields.io/badge/FPGA-Artix%207-orange?style=for-the-badge)
![Board](https://img.shields.io/badge/Board-Basys%203-green?style=for-the-badge)

</div>

## Overview

A structured collection of digital circuits implemented using Verilog HDL, covering fundamental logic gates, combinational circuits, sequential circuits and advanced digital systems.

The designs target the Digilent Basys 3 FPGA development board using AMD Vivado.

## Development Environment

| Parameter | Specification |
|-----------|---------------|
| Hardware Description Language | Verilog HDL |
| Design Tool | AMD Vivado |
| FPGA Board | Digilent Basys 3 |
| FPGA Family | Artix-7 |
| FPGA Part | XC7A35T-1CPG236C |
| Simulation Tool | Vivado Simulator |
| Constraint Format | XDC |

## Repository Structure

```text
VLSI-Verilog/
├── A_Basic_Gates/
├── B_Combinational_Circuits/
├── C_Flip_Flops/
├── D_Registers/
├── E_Counters/
├── F_Design_Problems/
├── .gitignore
└── README.md
```

## Design Roadmap

| Section | Category | Designs |
|---------|----------|---------|
| A | Basic Gates | 8 |
| B | Combinational Circuits | 21 |
| C | Flip-Flops | 7 |
| D | Registers | 5 |
| E | Counters | 9 |
| F | Important Design Problems | 10 |
| | **Total** | **60** |

## A. Basic Gates

| No. | Design | Status |
|-----|--------|--------|
| 01 | [AND Gate](A_Basic_Gates/01_AND_Gate) | ✅ Simulated |
| 02 | OR Gate | Pending |
| 03 | NOT Gate | Pending |
| 04 | NAND Gate | Pending |
| 05 | NOR Gate | Pending |
| 06 | XOR Gate | Pending |
| 07 | XNOR Gate | Pending |
| 08 | Tri-State Buffer | Pending |

## Design Deliverables

Each circuit will include:

- Synthesizable Verilog RTL code
- Verilog testbench
- FPGA pin constraints
- Functional simulation results
- RTL schematic
- Truth table or state table

## FPGA Implementation Workflow

```text
RTL Design
    ↓
Testbench Development
    ↓
Behavioral Simulation
    ↓
Synthesis
    ↓
Implementation
    ↓
Bitstream Generation
    ↓
FPGA Programming
    ↓
Hardware Verification
```

## Learning Objectives

- Digital logic design
- Dataflow modeling
- Behavioral modeling
- Structural modeling
- Finite state machine design
- RTL synthesis and verification
- FPGA implementation

## Author

**Goraksh Shinde**

[GitHub Profile](https://github.com/GorakshShinde007)