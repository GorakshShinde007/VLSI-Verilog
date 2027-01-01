[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　07

![XNOR Gate on Basys 3: SW0 on, SW1 on, LED0 on.](images/xnor-gate.png)

**LED0 lights only when the switches are equal.** Different inputs turn the LED off.

[Verilog design](xnor_gate.v) · [Testbench](xnor_gate_tb.v) · [Pin constraints](xnor_gate.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

The XNOR gate implements **Y = ¬(A ⊕ B)** by inverting the exclusive OR operation.

```verilog
assign y = ~(a ^ b);
```

## RTL schematic

![Vivado elaborated XNOR logic](images/vivado-rtl.webp)

Vivado represents the design using an `RTL_XOR` element followed by an `RTL_INV` inverter.

## Reading the waveform

**All four input combinations match the truth table in the supplied waveform.** At 10 ns the output falls LOW, stays LOW through the input exchange at 20 ns, and rises HIGH at 30 ns.

![Vivado behavioral simulation](images/vivado-waveform.png)

| Time (ns) | a | b | Expected y | Observed y | LED0 (expected) |
|:---:|:-:|:-:|:-:|:-:|:---:|
| 0–10 | 0 | 0 | 1 | 1 | On |
| 10–20 | 0 | 1 | 0 | 0 | Off |
| 20–30 | 1 | 0 | 0 | 0 | Off |
| 30–40 | 1 | 1 | 1 | 1 | On |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `b` | V16 | Input |
| LED0 | `y` | U16 | Output |

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/07_XNOR_Gate/create_project.tcl`. If already created, open `build/xnor_gate/xnor_gate.xpr` instead.
2. Select **Run Simulation → Run Behavioral Simulation** and use **Zoom Fit**. Check all four cases and the console result.
3. Select **RTL Analysis → Open Elaborated Design → Schematic**.

For manual setup, select part `xc7a35tcpg236-1`, design top `xnor_gate`, simulation top `xnor_gate_tb`, and add the XDC under Constraints.

</details>

**Verified in Vivado (supplied screenshots)** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis and physical board testing

[← Previous gate · XOR](../06_XOR_Gate/)
