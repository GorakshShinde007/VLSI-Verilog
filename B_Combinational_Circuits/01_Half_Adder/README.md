[← VLSI-Verilog](../../README.md)　/　[Combinational circuits](../)　/　01

![Half Adder: two high inputs produce sum zero and carry one](images/half-adder.png)

**Add two single-bit binary numbers using an XOR gate for sum and an AND gate for carry.**

[Verilog design](half_adder.v) · [Testbench](half_adder_tb.v) · [Pin constraints](half_adder.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

```verilog
assign sum = a ^ b;
assign carry = a & b;
```

Both assignments operate concurrently. The two-bit result is `{carry, sum}`. For example, 1 + 1 = 10 in binary.

## RTL schematic

![Vivado elaborated RTL](images/vivado-rtl.webp)

The inputs feed `RTL_AND` and `RTL_XOR` in parallel. No clock is required.

## Reading the waveform

![Vivado behavioral simulation](images/vivado-waveform.png)

Sum is high from 10 to 30 ns. Carry is high from 30 to 40 ns. All four input combinations match the expected results.

| Time (ns) | a | b | Expected sum | Observed sum | Expected carry | Observed carry |
|:---:|:-:|:-:|:-:|:-:|:-:|:-:|
| 0–10 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10–20 | 0 | 1 | 1 | 1 | 0 | 0 |
| 20–30 | 1 | 0 | 1 | 1 | 0 | 0 |
| 30–40 | 1 | 1 | 0 | 0 | 1 | 1 |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| LED0 | `sum` | U16 | Output |
| LED1 | `carry` | E19 | Output |

<details>
<summary><strong>Reproduce the simulation in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source B_Combinational_Circuits/01_Half_Adder/create_project.tcl`. If already created, open `build/half_adder/half_adder.xpr` instead.
2. Run Behavioral Simulation and select Zoom Fit.
3. Open Elaborated Design and select Schematic.

</details>

**Verified from supplied Vivado screenshots** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Console testbench result, synthesis and physical board testing
