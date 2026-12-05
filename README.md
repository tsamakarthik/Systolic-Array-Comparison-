
# 3×3 Systolic Array Matrix Multiplier Using Verilog

**Design and Implementation of a 3×3 Systolic Array Architecture for Matrix Multiplication Using Structural Verilog HDL**

---

## 1. Project Overview

A systolic array is a parallel processing architecture used to perform computationally intensive operations efficiently by passing data between multiple processing elements (PEs).

This project implements a 3×3 Systolic Array Matrix Multiplier using structural Verilog HDL.

The design consists of nine Multiply-Accumulate (MAC) processing elements arranged in a 3×3 architecture. Matrix A elements flow horizontally, while Matrix B elements flow vertically through the processing elements.

The design uses input skewing through shift registers to synchronize the data flow and an enable/done mechanism to hold the final multiplication results.

The project demonstrates systolic array architecture, RTL design, functional verification, ASIC synthesis, physical design and FPGA implementation.

## 2. Project Objectives

- To design a 3×3 systolic array matrix multiplier using Verilog HDL.
- To implement nine MAC processing elements.
- To perform parallel matrix multiplication using a systolic architecture.
- To implement input skewing using shift registers.
- To design an enable and done control mechanism.
- To verify the functionality using RTL simulation.
- To perform post-layout simulation using SDF back-annotation.
- To perform ASIC synthesis using Cadence Genus.
- To implement physical design using Cadence Innovus.
- To perform FPGA synthesis and implementation using Xilinx Vivado.

## 3. Project Architecture

The systolic array architecture consists of nine MAC processing elements, six input shift-register blocks and enable/done control logic connected through the top module `systolic_array`.

These blocks work together to perform parallel matrix multiplication using the systolic data-flow architecture.

### Major Components

1. **MAC Processing Elements (MAC1–MAC9):** Each processing element performs multiplication and accumulation operations. It contains a multiplier, adder/accumulator and registers for data propagation.

2. **Input Shift Registers:** Six shift-register blocks introduce the required clock delays for the rows of Matrix A and columns of Matrix B.

3. **Matrix A Data Path:** Matrix A elements propagate horizontally through the systolic array.

4. **Matrix B Data Path:** Matrix B elements propagate vertically through the systolic array.

5. **Enable Control:** The enable signal controls the MAC registers and prevents further updates after the final result is generated.

6. **Done Control:** A 4-bit counter and done register control the completion of the matrix multiplication operation. The done signal is asserted after the required clock cycles.

7. **Output Registers:** Nine 18-bit accumulators store the final matrix multiplication results.

### Systolic Array Architecture Diagram

![Systolic Array Architecture](https://github.com/tsamakarthik/Systolic-Array-Comparison-/blob/main/%20systolic_array_architecture.png)

### Matrix Multiplication

The design performs the operation:

`C = A × B`

The input matrices are supplied through a parallel input interface.

### Input Matrix A

```text
A = | 1  2  3 |
    | 4  5  6 |
    | 7  8  9 |
```

### Input Matrix B

```text
B = | 9  8  7 |
    | 6  5  4 |
    | 3  2  1 |
```

### Expected Output Matrix C

```text
C = |  30   24   18 |
    |  84   69   54 |
    | 138  114   90 |
```

## 4. Simulation and Functional Verification

The design was verified using Cadence Xcelium 22.09 and SimVision.

The testbench verifies the matrix multiplication functionality using different input conditions.

### Simulation Test Cases

1. **Positive Value Test:** Verifies matrix multiplication using positive input values.

2. **Signed Value Test:** Verifies the functionality using positive and negative input values.

3. **Extreme Value Test:** Verifies the design using extreme signed input values to check the arithmetic functionality.

The RTL simulation results match the expected output values for all test cases.

### RTL Simulation Waveform

![RTL Simulation Waveform](https://github.com/tsamakarthik/Systolic-Array-Comparison-/blob/main/waveform_rtl_simvision.png)

### Post-Layout Simulation

Post-layout simulation was performed using the Innovus-generated gate-level netlist and SDF back-annotated timing information.

The simulation produces the same matrix multiplication results as the RTL simulation.

![Post Layout Simulation](images/timing_post_layout_simvision.png)

## 5. Technologies Used

### Hardware Description and Design

- Verilog HDL
- Structural RTL Design
- Systolic Array Architecture
- Multiply-Accumulate (MAC) Units
- Shift Registers
- Finite-State and Control Logic
- Matrix Multiplication

### EDA Tools

- Cadence Xcelium 22.09
- Cadence SimVision
- Cadence Genus 21.14
- Cadence Innovus 21.15
- Xilinx Vivado 2018.1
- GSCLib045 Standard Cell Library

## 6. Project Files

| File Name | Description |
|---|---|
| `systolic_array.v` | Main Verilog source containing the 3×3 systolic array design |
| `tb_systolic_array_paper.v` | Testbench used for functional verification |
| `xrun_rtl.log` | RTL simulation log |
| `xrun_post_layout.log` | Post-layout simulation log |
| `systolic_array_architecture.png` | Systolic array architecture diagram |
| `timing_simvision.png` | RTL simulation waveform |
| `timing_post_layout_simvision.png` | Post-layout simulation waveform |
| `genus_synthesis.png` | Genus synthesis results screenshot |
| `innovus_floorplan.png` | Innovus floorplan screenshot |
| `innovus_placement.png` | Innovus placement screenshot |
| `innovus_cts.png` | Innovus clock tree synthesis screenshot |
| `innovus_routed_layout.png` | Final routed physical layout |
| `Systolic_Array_Comparison_Report_Final.docx` | Complete project documentation |

## 7. Working Principle

The matrix multiplication operation follows these steps:

1. The input matrices A and B are supplied through the parallel input interface.
2. The input shift registers introduce the required clock delays to synchronize the matrix elements.
3. Matrix A propagates horizontally through the processing elements.
4. Matrix B propagates vertically through the processing elements.
5. Each MAC processing element multiplies the incoming data and accumulates the result.
6. The nine processing elements operate in parallel to generate the output matrix elements.
7. The 4-bit counter controls the completion sequence of the matrix multiplication.
8. The done signal is asserted after the required clock cycles.
9. The enable mechanism stops further MAC register updates and holds the final output values.

## 8. Physical Design and Layout

The systolic array design was taken through ASIC synthesis and physical design using Cadence Genus and Cadence Innovus.

### Genus Synthesis

The RTL design was synthesised using Cadence Genus 21.14 with the GSCLib045 standard-cell library and a 2.0 ns clock constraint.

### Genus Synthesis Results

| Parameter | Result |
|---|---:|
| Total Leaf Instances | 4,108 |
| Sequential Instances | 360 |
| Combinational Instances | 3,748 |
| Total Cell Area | 9,070.2 µm² |
| Sequential Area | 2,170.0 µm² |
| Logic Area | 6,521.3 µm² |
| Critical Path Delay | 1,872 ps |

### Genus Synthesis Screenshot

![Genus Synthesis](images/genus_synthesis.png)

### Innovus Physical Design

The synthesized netlist was implemented using Cadence Innovus 21.15.

The physical design flow includes:

- Floorplanning
- Power planning
- Placement
- Clock Tree Synthesis (CTS)
- Routing
- Timing analysis
- DRC verification
- Connectivity verification

### Innovus Implementation Results

| Parameter | Result |
|---|---:|
| Signal Nets | 6,069 |
| Clock Tree Sinks | 360 |
| Post-Route Setup WNS | -0.058 ns |
| Hold WNS | +0.028 ns |
| DRC Violations | 0 |
| Connectivity Problems | 0 |

The post-route implementation has no DRC violations or connectivity problems. However, the 2.0 ns clock target was not fully met after routing.

### Innovus Floorplan

![Innovus Floorplan](images/innovus_floorplan.png)

### Innovus Placement

![Innovus Placement](images/innovus_placement.png)

### Innovus Clock Tree Synthesis

![Innovus CTS](images/innovus_cts.png)

### Innovus Routed Layout

![Innovus Routed Layout](images/innovus_routed_layout.png)

## 9. FPGA Implementation

The systolic array design was also synthesised and implemented using Xilinx Vivado 2018.1.

### Target FPGA Device

- FPGA Family: Zynq-7000
- Device: xc7z020clg484-1
- Development Board: ZedBoard
- Clock Target: 100 MHz

### FPGA Implementation Results

| Parameter | Result |
|---|---:|
| LUTs | 949 |
| Registers | 565 |
| Slices | 354 |
| BRAM | 0 |
| DSP | 0 |
| Clock Frequency | 100 MHz |
| Setup Slack | +1.474 ns |
| Hold Slack | +0.050 ns |

The FPGA implementation uses LUTs and carry-chain resources for the arithmetic operations without using dedicated DSP or block RAM resources.

## 10. Conclusion

This project demonstrates the design and implementation of a 3×3 Systolic Array Matrix Multiplier using structural Verilog HDL.

The architecture integrates nine MAC processing elements, input shift registers and enable/done control logic to perform parallel matrix multiplication.

The design was successfully verified through RTL and post-layout simulation. All nine output matrix elements matched the expected results for the reported test cases.

ASIC synthesis was performed using Cadence Genus, and physical implementation was completed using Cadence Innovus. FPGA synthesis and implementation were also performed using Xilinx Vivado.

The project provides practical understanding of systolic array architectures, parallel processing, RTL design, functional verification, ASIC physical design and FPGA implementation.

## 11. Project Report

The complete project report contains detailed information about the project introduction, systolic array architecture, Verilog implementation, simulation results, ASIC synthesis, physical design, FPGA implementation and comparison with the reference paper architecture.

### Complete Project Documentation

[View 3×3 Systolic Array Project Report](Systolic_Array_Comparison_Report_Final.docx)

---

## Project Information

**Project Title:** 3×3 Systolic Array Matrix Multiplier

**Architecture:** 3×3 Systolic Array

**Processing Elements:** 9 MAC Units

**Hardware Description Language:** Structural Verilog HDL

**Input Operand Width:** 8 Bits

**Accumulator Width:** 18 Bits

**Top Module:** `systolic_array`

**Simulation Tool:** Cadence Xcelium 22.09 / SimVision

**Synthesis Tool:** Cadence Genus 21.14

**Physical Design Tool:** Cadence Innovus 21.15

**FPGA Tool:** Xilinx Vivado 2018.1

**Standard Cell Library:** GSCLib045

**Clock Constraint:** 2.0 ns
