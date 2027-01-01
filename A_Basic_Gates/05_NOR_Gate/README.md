[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　05

![NOR Gate on Basys 3: both switches off, LED0 on.](images/nor-gate.png)

**LED0 lights only when both switches are off.** Any HIGH input turns the LED off.

[Verilog design](nor_gate.v) · [Testbench](nor_gate_tb.v) · [Pin constraints](nor_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The NOR gate implements **Y = ¬(A + B)** using an OR operation followed by inversion.

```verilog
assign y = ~(a | b);
```

## RTL schematic

![Vivado elaborated NOR logic](images/vivado-rtl.webp)

Vivado represents the design using `RTL_OR` followed by `RTL_INV`. The output bubble indicates inversion.

## Reading the waveform

**All four input combinations match the truth table in the supplied waveform.** At 10 ns b becomes HIGH and the output falls LOW. It remains LOW through 40 ns.

![Vivado behavioral simulation](images/vivado-waveform.png)

| Time (ns) | a | b | Expected y | Observed y | LED0 (expected) |
|:---:|:-:|:-:|:-:|:-:|:---:|
| 0–10 | 0 | 0 | 1 | 1 | On |
| 10–20 | 0 | 1 | 0 | 0 | Off |
| 20–30 | 1 | 0 | 0 | 0 | Off |
| 30–40 | 1 | 1 | 0 | 0 | Off |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| LED0 | `y` | U16 | Output |

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/05_NOR_Gate/create_project.tcl`. If already created, open `build/nor_gate/nor_gate.xpr` instead.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Check all four cases and the console result.
3. Select **RTL Analysis → Open Elaborated Design → Schematic**.

For manual setup, select part `xc7a35tcpg236-1`, design top `nor_gate`, simulation top `nor_gate_tb`, and add the XDC under Constraints.

</details>

**Verified in Vivado (supplied screenshots)** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · NAND](../04_NAND_Gate/)
