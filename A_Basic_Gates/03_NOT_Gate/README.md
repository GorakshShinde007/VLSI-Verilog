[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　03

![NOT Gate on Basys 3: SW0 is off and LED0 is on.](images/not-gate.png)

**The output is always the complement of the input.** Turn SW0 off to light LED0; turn it on to extinguish LED0.

[Verilog design](not_gate.v) · [Testbench](not_gate_tb.v) · [Pin constraints](not_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The bitwise inversion operator `~` implements **Y = A̅**. A NOT gate is also called an inverter.

```verilog
assign y = ~a;
```

## RTL schematic

![Vivado RTL_INV schematic](images/vivado-rtl.webp)

The triangle and small output bubble represent inversion. Vivado elaborates the design as a single `RTL_INV` element.

## Reading the waveform

**Both input combinations matched the truth table in the supplied waveform.** At 10 ns, `a` rises from 0 to 1 while `y` falls from 1 to 0.

![Vivado behavioral simulation](images/vivado-waveform.png)

| Time (ns) | a | Expected y | Observed y | LED0 (expected) |
|:---------:|:-:|:----------:|:----------:|:---------------:|
| 0–10 | 0 | **1** | 1 | On |
| 10–20 | 1 | **0** | 0 | Off |

The self-checking testbench compares both output values and reports the result at 20 ns.

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:----------------|:----:|:--------:|:----------|
| SW0 | `a` | V17 | Input |
| LED0 | `y` | U16 | Output |

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/03_NOT_Gate/create_project.tcl`. On later runs, open `build/not_gate/not_gate.xpr` instead.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Check both input combinations and the console result.
3. Select **RTL Analysis → Open Elaborated Design → Schematic**. Look for `RTL_INV`.

For manual setup, use `not_gate` as the design top and `not_gate_tb` as the simulation top. Add the XDC under Constraints and select part `xc7a35tcpg236-1`.

</details>

**Verified in Vivado** · RTL elaboration and behavioral waveform (2/2 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · OR](../02_OR_Gate/)
