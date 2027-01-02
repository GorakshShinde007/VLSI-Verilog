[← VLSI-Verilog](../../README.md)　/　[Combinational circuits](../)　/　02

![Full Adder: three high inputs produce sum and carry both high](images/full-adder.png)

**Add three single-bit inputs, including carry-in, to produce a two-bit binary result.**

[Verilog design](full_adder.v) · [Testbench](full_adder_tb.v) · [Pin constraints](full_adder.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

```verilog
assign sum = a ^ b ^ cin;
assign cout = (a & b) | (cin & (a ^ b));
```

The result is `{cout, sum}`. For example, 1 + 1 + 1 = 11 in binary. Carry-out is high when at least two inputs are high.

## RTL schematic

![Vivado elaborated RTL](images/vivado-rtl.webp)

Two XOR gates calculate sum, two AND gates generate intermediate carries, and one OR gate combines them. No clock is required.

## Reading the waveform

![Vivado behavioral simulation](images/vivado-waveform.png)

All eight input combinations match the expected results in the supplied waveform.

| Time (ns) | a | b | cin | Expected sum | Observed sum | Expected cout | Observed cout |
|:---:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 0–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10–20 | 0 | 0 | 1 | 1 | 1 | 0 | 0 |
| 20–30 | 0 | 1 | 0 | 1 | 1 | 0 | 0 |
| 30–40 | 0 | 1 | 1 | 0 | 0 | 1 | 1 |
| 40–50 | 1 | 0 | 0 | 1 | 1 | 0 | 0 |
| 50–60 | 1 | 0 | 1 | 0 | 0 | 1 | 1 |
| 60–70 | 1 | 1 | 0 | 0 | 0 | 1 | 1 |
| 70–80 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| SW2 | `cin` | W16 | Input |
| LED0 | `sum` | U16 | Output |
| LED1 | `cout` | E19 | Output |

<details>
<summary><strong>Reproduce the simulation in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source B_Combinational_Circuits/02_Full_Adder/create_project.tcl`. If already created, open `build/full_adder/full_adder.xpr` instead.
2. Run Behavioral Simulation and select Zoom Fit.
3. Open Elaborated Design and select Schematic.

</details>

**Verified from supplied Vivado screenshots** · RTL elaboration and behavioral waveform (8/8 cases)

**Pending** · Console testbench result, synthesis and physical board testing
