\[← VLSI-Verilog](../../README.md)　/　\[Basic gates](../)　/　01



!\[Two switches set to 1 feed an AND gate and light LED0 on the Basys 3.](images/and-gate.png)



\*\*LED0 lights only when both switches are on.\*\* Turn either switch off and the LED goes dark.



\[Verilog design](and\_gate.v) · \[Testbench](and\_gate\_tb.v) · \[Pin constraints](and\_gate.xdc)



\## From switches to logic



One line of Verilog implements \*\*Y = A · B\*\*.



```verilog

assign y = a \& b;

```



!\[Vivado elaborated RTL showing a and b connected to RTL\_AND and its output y.](images/vivado-rtl.webp)



\## Reading the waveform



\*\*4 of 4 input combinations matched the truth table.\*\* At 20 ns, `a` rises while `b` falls, so `y` stays low. At 30 ns, `b` rises while `a` is still high, so `y` goes high.



!\[Vivado behavioral simulation showing y high only from 30 to 40 ns.](images/vivado-waveform.png)



| Time (ns) | a | b | Expected y | Observed y |

|:---------:|:-:|:-:|:----------:|:----------:|

| 0–10      | 0 | 0 | 0 | 0 |

| 10–20     | 0 | 1 | 0 | 0 |

| 20–30     | 1 | 0 | 0 | 0 |

| \*\*30–40\*\* | \*\*1\*\* | \*\*1\*\* | \*\*1\*\* | \*\*1\*\* |



\## Try it on the Basys 3



| Board component | Port | FPGA pin | Direction |

|:--------------|:----:|:--------:|:----------|

| SW0 | `a` | V17 | Input |

| SW1 | `b` | V16 | Input |

| LED0 | `y` | U16 | Output |



<details>

<summary><strong>Reproduce the simulation in Vivado</strong></summary>



1\. Create an RTL project for the Basys 3 (`xc7a35tcpg236-1`).

2\. Add \[and\_gate.v](and\_gate.v) to \*\*Design Sources\*\* and \[and\_gate.xdc](and\_gate.xdc) to \*\*Constraints\*\*. Set `and\_gate` as the design top.

3\. Add \[and\_gate\_tb.v](and\_gate\_tb.v) to \*\*Simulation Sources\*\* and set `and\_gate\_tb` as the simulation top.

4\. Select \*\*Run Simulation → Run Behavioral Simulation\*\*. Run for 40 ns and select \*\*Zoom Fit\*\*.

5\. Compare the signals with the table above. To inspect the logic, open \*\*RTL Analysis → Open Elaborated Design → Schematic\*\*.



</details>



\*\*Verified in Vivado\*\* · RTL elaboration and behavioral simulation  

\*\*Pending\*\* · Synthesis and physical board testing



