[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　04

![NAND Gate on Basys 3: both switches on, LED0 off.](images/nand-gate.png)

**LED0 turns off only when both switches are on.** All other input combinations produce a HIGH output.

[Verilog design](nand_gate.v) · [Testbench](nand_gate_tb.v) · [Pin constraints](nand_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The NAND gate implements **Y = ¬(A · B)** using an AND operation followed by inversion.

```verilog
assign y = ~(a & b);
```

## RTL schematic

![Vivado elaborated NAND logic](images/vivado-rtl.webp)

Vivado represents the design using `RTL_AND` followed by `RTL_INV`. The output bubble indicates inversion.

## Reading the waveform

**All four input combinations match the truth table in the supplied waveform.** At 30 ns both inputs become HIGH and the output falls LOW.

![Vivado behavioral simulation](images/vivado-waveform.png)

| Time (ns) | a | b | Expected y | Observed y | LED0 (expected) |
|:---:|:-:|:-:|:-:|:-:|:---:|
| 0–10 | 0 | 0 | 1 | 1 | On |
| 10–20 | 0 | 1 | 1 | 1 | On |
| 20–30 | 1 | 0 | 1 | 1 | On |
| 30–40 | 1 | 1 | 0 | 0 | Off |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| LED0 | `y` | U16 | Output |

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/04_NAND_Gate/create_project.tcl`. If already created, open `build/nand_gate/nand_gate.xpr` instead.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Check all four cases and the console result.
3. Select **RTL Analysis → Open Elaborated Design → Schematic**.

For manual setup, select part `xc7a35tcpg236-1`, design top `nand_gate`, simulation top `nand_gate_tb`, and add the XDC under Constraints.

</details>

**Verified in Vivado (supplied screenshots)** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · NOT](../03_NOT_Gate/)
