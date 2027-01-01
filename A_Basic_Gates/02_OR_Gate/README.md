[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　02

![OR Gate on the Basys 3. SW0 is on and SW1 is off, so LED0 lights.](images/or-gate.png)

**Either switch can light LED0.** With both switches on, the LED stays lit. It turns off only when both switches are off.

[Verilog design](or_gate.v) · [Testbench](or_gate_tb.v) · [Pin constraints](or_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The bitwise OR operator `|` implements **Y = A + B** for these one-bit inputs. In Boolean algebra, the plus sign means OR, so 1 + 1 still gives 1.

```verilog
assign y = a | b;
```

## RTL schematic

![Vivado RTL OR gate](images/vivado-rtl.webp)

## Reading the waveform

**All four input combinations matched the truth table in the supplied waveform.** Watch **20 ns**. The testbench switches from `01` to `10` in a single assignment. The high input changes from `b` to `a`, so `y` should stay high across the transition in the RTL simulation.

| Time (ns) | a | b | Expected y | Observed y | LED0 |
|:---------:|:-:|:-:|:----------:|:----------:|:----:|
| 0–10 | 0 | 0 | **0** | 0 | Off |
| 10–20 | 0 | 1 | **1** | 1 | On |
| 20–30 | 1 | 0 | **1** | 1 | On |
| 30–40 | 1 | 1 | **1** | 1 | On |

The testbench compares each output with the truth table after 10 ns. A passing run prints `PASS - all four inputs verified` at 40 ns.

![Vivado behavioral simulation](images/vivado-waveform.png)

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:----------------|:----:|:--------:|:----------|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| LED0 | `y` | U16 | Output |

Start with both switches off. Turn on SW0 alone, then turn on SW1 and turn off SW0. LED0 should remain lit until you turn off SW1.

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in Vivado's Tcl Console, run `source A_Basic_Gates/02_OR_Gate/create_project.tcl`. The script creates `build/or_gate/or_gate.xpr` for part `xc7a35tcpg236-1`. On later runs, open the existing project.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Compare the signals with the expected values above and check the Tcl Console for the result.
3. Under **RTL Analysis**, select **Open Elaborated Design → Schematic**. Look for two inputs feeding a single OR gate.

For manual setup, add `or_gate.v` under Design Sources, `or_gate_tb.v` under Simulation Sources and `or_gate.xdc` under Constraints. Use `or_gate` as design top and `or_gate_tb` as simulation top.

</details>

**Verified in Vivado** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · AND](../01_AND_Gate/)
