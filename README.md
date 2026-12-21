
# 8-Bit Arithmetic Logic Unit (ALU) using Verilog HDL

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU)
using Verilog HDL.

The ALU is a combinational digital circuit that performs
arithmetic, logical, shift, rotate and data-transfer operations
based on a 4-bit opcode.

The design also generates four status flags:
Carry, Zero, Negative and Overflow.

## Features

- 8-bit input operands
- 8-bit output result
- 4-bit operation selector
- 16 different operations
- Carry flag generation
- Zero flag generation
- Negative flag generation
- Overflow flag generation
- Combinational RTL design

## Supported Operations

| Opcode | Operation |
|--------|-----------|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | AND |
| 0011 | OR |
| 0100 | XOR |
| 0101 | NOR |
| 0110 | NAND |
| 0111 | XNOR |
| 1000 | NOT |
| 1001 | Shift Left |
| 1010 | Shift Right |
| 1011 | Rotate Left |
| 1100 | Rotate Right |
| 1101 | Increment |
| 1110 | Decrement |
| 1111 | Pass A |

## Status Flags

| Flag | Description |
|------|-------------|
| Carry | Indicates carry-out or shifted-out bit |
| Zero | Indicates that the result is zero |
| Negative | Represents the MSB of the result |
| Overflow | Indicates signed arithmetic overflow |

## Project Structure

8bit-ALU-Verilog-RTL/
|
|-- rtl/
|   |-- alu_8bit.v
|
|-- testbench/
|   |-- alu_8bit_tb.v
|
|-- docs/
|
|-- README.md

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- GTKWave (for waveform analysis)

## Simulation and Verification

The design is verified using a Verilog testbench.

The testbench applies different input combinations,
checks the ALU output and status flags against expected
values, and reports PASS or FAIL.

## Future Improvements

- Randomized functional verification
- Additional corner-case testing
- Synthesis and resource analysis
- RTL waveform analysis

## Author

Khushi Shah

Electronics and Communication Engineering
