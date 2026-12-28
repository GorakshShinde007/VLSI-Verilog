\# AND Gate



!\[Verilog](https://img.shields.io/badge/Verilog-HDL-blue)

!\[Simulation](https://img.shields.io/badge/Simulation-Passed-brightgreen)

!\[RTL](https://img.shields.io/badge/RTL-Elaborated-success)



\## 1. Description



The AND gate is a fundamental digital logic gate that

produces a HIGH output only when both inputs are HIGH.



\## 2. Boolean Expression



$$Y = A \\cdot B$$



\## 3. Truth Table



| A | B | Y |

|:-:|:-:|:-:|

| 0 | 0 | 0 |

| 0 | 1 | 0 |

| 1 | 0 | 0 |

| 1 | 1 | 1 |



\## 4. Design Specifications



| Parameter | Details |

|-----------|---------|

| HDL | Verilog |

| Modeling Style | Dataflow |

| Circuit Type | Combinational |

| FPGA Board | Basys 3 |

| FPGA Family | Artix-7 |

| Software | AMD Vivado |

| Inputs | 2 |

| Outputs | 1 |



\## 5. Source Files



| File | Description |

|------|-------------|

| \[and\_gate.v](and\_gate.v) | RTL Design |

| \[and\_gate\_tb.v](and\_gate\_tb.v) | Testbench |

| \[and\_gate.xdc](and\_gate.xdc) | FPGA Constraints |



\## 6. RTL Schematic



!\[RTL Schematic](images/rtl\_schematic.png)



\## 7. Simulation Waveform



!\[Simulation Waveform](images/simulation\_waveform.png)



\## 8. Simulation Results



| Time (ns) | A | B | Expected | Actual | Status |

|-----------|---|---|----------|--------|--------|

| 0–10 | 0 | 0 | 0 | 0 | Pass |

| 10–20 | 0 | 1 | 0 | 0 | Pass |

| 20–30 | 1 | 0 | 0 | 0 | Pass |

| 30–40 | 1 | 1 | 1 | 1 | Pass |



\*\*Test Cases Passed: 4/4\*\*



\## 9. FPGA Pin Mapping



| Signal | Direction | Board Component | FPGA Pin |

|--------|-----------|-----------------|----------|

| a | Input | SW0 | V17 |

| b | Input | SW1 | V16 |

| y | Output | LED0 | U16 |



\## 10. Verification Status



\- \[x] RTL Design

\- \[x] Testbench

\- \[x] Behavioral Simulation

\- \[x] RTL Elaboration

\- \[ ] Synthesis

\- \[ ] Hardware Verification

