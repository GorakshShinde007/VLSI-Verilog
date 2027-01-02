[← VLSI-Verilog](../../README.md)　/　[Basic gates](../)　/　08

![Tri-state buffer with active-high enable](images/tri-state-buffer.png)

**When enabled, the output follows the input. When disabled, the output is high impedance (Z).**

[Verilog design](tri_state_buffer.v) · [Testbench](tri_state_buffer_tb.v) · [Pin constraints](tri_state_buffer.xdc) · [Vivado setup](create_project.tcl)

## From switches to logic

```verilog
assign y = en ? a : 1'bz;
```

Z means the output is not actively driven; it is not logic zero.

## RTL schematic

![Vivado RTL schematic](images/vivado-rtl.webp)

Vivado infers `RTL_TRISTATE`, with data input I, active-high output enable OE and output O.

## Reading the waveform

![Vivado behavioral simulation](images/vivado-waveform.png)

The blue intervals indicate high impedance. All four intervals match the expected behavior.

| Time (ns) | a | en | Expected y | Observed y |
|:---:|:-:|:-:|:-:|:-:|
| 0–10 | 0 | 0 | Z | Z |
| 10–20 | 0 | 1 | 0 | 0 |
| 20–30 | 1 | 0 | Z | Z |
| 30–40 | 1 | 1 | 1 | 1 |

## Try it on the Basys 3

| Board component | Port | FPGA pin | Direction |
|:---|:---:|:---:|:---|
| SW0 | `a` | V17 | Input |
| SW1 | `en` | V16 | Input |
| LED0 | `y` | U16 | Output |

An LED cannot reliably distinguish LOW from high impedance. Use a suitable external I/O pin and pull-resistor measurement circuit for physical Z verification. Internal FPGA tri-state logic is generally implemented as ordinary logic rather than physical tri-state drivers.

<details>
<summary><strong>Run the design in Vivado</strong></summary>

1. Close any open project. From the repository root in the Tcl Console, run `source A_Basic_Gates/08_Tri_State_Buffer/create_project.tcl`. If already created, open `build/tri_state_buffer/tri_state_buffer.xpr` instead.
2. Run Behavioral Simulation and select Zoom Fit.
3. Open Elaborated Design and select Schematic.

</details>

**Verified from supplied Vivado screenshots** · RTL elaboration and behavioral waveform (4/4 cases)

**Pending** · Synthesis, console testbench result and physical board testing

[← Previous gate · XNOR](../07_XNOR_Gate/)
