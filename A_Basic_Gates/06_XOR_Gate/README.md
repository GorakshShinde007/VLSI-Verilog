[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　06

![XOR Gate on Basys 3: SW0 off, SW1 on, LED0 on.](images/xor-gate.png)

**LED0 lights only when the switches differ.** Equal inputs turn the LED off.

[Verilog design](xor_gate.v) · [Testbench](xor_gate_tb.v) · [Pin constraints](xor_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The XOR gate implements **Y = A ⊕ B** using the exclusive OR operation.

```verilog
assign y = a ^ b;
```

## RTL schematic

![Vivado elaborated XOR logic](images/vivado-rtl.webp)

Vivado represents the design using a single `RTL_XOR` element.

## Reading the waveform

**All four input combinations match the truth table in the supplied waveform.** At 10 ns the output rises HIGH, stays HIGH through the input exchange at 20 ns, and falls LOW at 30 ns.

![Vivado behavioral simulation](images/vivado-waveform.png)

| Time (ns) | a | b | Expected y | Observed y | LED0 (expected) |
|:---:|:-:|:-:|:-:|:-:|:---:|
| 0–10 | 0 | 0 | 0 | 0 | Off |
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

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/06_XOR_Gate/create_project.tcl`. If already created, open `build/xor_gate/xor_gate.xpr` instead.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Check all four cases and the console result.
3. Select **RTL Analysis → Open Elaborated Design → Schematic**.

For manual setup, select part `xc7a35tcpg236-1`, design top `xor_gate`, simulation top `xor_gate_tb`, and add the XDC under Constraints.

</details>

**Verified in Vivado (supplied screenshots)** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · NOR](../05_NOR_Gate/)
