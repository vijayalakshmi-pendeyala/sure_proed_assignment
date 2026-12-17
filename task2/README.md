# DOB Sequence Detector using Verilog

## Project Overview

This project implements a Date of Birth (DOB) sequence detector using Verilog HDL.

The target 9-bit binary sequence is generated from the month and day values.

- Month: 9 = `1001`
- Day: 24 = `11000`
- Target Sequence: `100111000`

The sequence is detected from a serial input bitstream using two different approaches.

## 1. FSM Approach

A Finite State Machine (FSM) is designed to detect the target sequence.

### Files
- `dob_design.v` – FSM design module.
- `dob_testbench.v` – Testbench for verifying the FSM.
- `fsm_output.png` – Simulation waveform.
- `fsm_schematic.png` – FSM schematic.

### Design Features
- Moore FSM
- Asynchronous active-high reset
- Overlapping sequence detection

## 2. SIPO Approach

A Serial-In Parallel-Out (SIPO) shift register is used to store incoming serial bits and detect the target sequence.

### Files
- `dob.v` – SIPO design module.
- `dob_test.v` – Testbench for verifying the SIPO design.
- `sipo_schematics.png` – SIPO circuit schematic.
- `sipo_waveform.png` – Simulation waveform.

### Design Features
- 9-bit shift register
- Serial data input
- Parallel output
- Sequence comparison

## Tools Used
- Verilog HDL
- Vivado
- GitHub

## Conclusion

The DOB sequence detector is implemented and simulated using two approaches: FSM and SIPO. Both approaches demonstrate sequence detection in a serial input bitstream.
