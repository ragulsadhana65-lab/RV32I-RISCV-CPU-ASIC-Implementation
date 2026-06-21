# RV32I RISC-V Processor ASIC Implementation

## Overview

This project implements a custom RV32I RISC-V Processor in Verilog HDL and demonstrates the complete ASIC design flow using OpenLane and the SKY130 PDK.

## Features

Supported RV32I Instructions:

* ADD
* SUB
* AND
* OR
* XOR
* ADDI
* LW
* SW
* BEQ
* JAL
* JALR
* LUI
* AUIPC

## Architecture

Program Counter (PC) → Instruction Memory → Instruction Decoder → Control Unit → Register File → ALU → Data Memory → Write Back

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* OpenLane
* OpenROAD
* Magic Layout Tool
* SKY130 PDK

## Verification Waveform

![Waveform](https://github.com/user-attachments/assets/5d073598-6bb8-4c34-8fff-5ecf45be87c9)

The waveform verifies correct execution of arithmetic, memory, branch, jump, and immediate instructions.

## Physical Design Result

![GDS Layout](https://github.com/user-attachments/assets/880f721c-2507-47f5-b2f7-3bf1269e9555)

The design was synthesized and implemented through the complete OpenLane ASIC flow, resulting in successful GDSII generation.

## ASIC Design Flow

1. RTL Design
2. Functional Verification
3. Logic Synthesis
4. Floorplanning
5. Placement
6. Clock Tree Synthesis (CTS)
7. Routing
8. GDSII Generation

## Project Structure

```text
rtl/
├── cpu_top.v
├── program_counter.v
├── instruction_memory.v
├── instruction_decoder.v
├── control_unit.v
├── register_file.v
├── alu.v
├── alu_control.v
└── data_memory.v
```

## Author

Ragul

VLSI Engineering Student
