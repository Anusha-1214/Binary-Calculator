# Binary Calculator using Verilog

## Description

This project implements an 8-bit Binary Calculator
using Verilog HDL.

The calculator performs arithmetic, logical and
comparison operations on two 8-bit binary numbers.

## Features

1. Binary addition
2. Binary subtraction
3. Binary AND
4. Binary OR
5. Binary XOR
6. Binary NOT
7. Binary comparison
8. Carry detection
9. Borrow detection
10. Overflow detection
11. Zero detection
12. Clear operation
13. Reset functionality

## Operation Codes

000 = Addition
001 = Subtraction
010 = AND
011 = OR
100 = XOR
101 = NOT A
110 = Comparison
111 = Clear

## Inputs

A = 8-bit binary input

B = 8-bit binary input

Operation = 3-bit operation selector

## Outputs

Result = 8-bit result

Carry = Carry/Borrow indication

Overflow = Signed arithmetic overflow

Equal = A equals B

Greater = A greater than B

Less = A less than B

Zero = Result is zero

## Files

binary_calculator.v
- Main Verilog design

binary_calculator_tb.v
- Testbench

README.md
- Project documentation

## Tools Used

- VS Code
- Verilog HDL
- Icarus Verilog
- GTKWave

## Concepts Used

- Arithmetic operators
- Bitwise operators
- Case statements
- Comparators
- Registers
- Sequential logic
- Clock
- Reset
- Testbench
