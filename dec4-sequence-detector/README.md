# DOB Pattern Detector Using FSM

## 1. Project Overview
This project implements a Date of Birth (DOB) Sequence Detector using a Finite State Machine (FSM) in Verilog HDL.

## 2. Problem Statement
Design a sequence detector that detects a specific Date of Birth (DOB) pattern from a random input bitstream using an FSM. The month is represented using 4 bits because there are 12 months in a year, and the day is represented using 5 bits because the maximum number of days in a month is 31.

* Month: December = 12 = `1100`
* Day: 4 = `00100`
* Combined DOB Pattern: `110000100`

## 3. Design Specifications
* Design Language: Verilog HDL
* Design Tool: EDA Playground (Icarus Verilog 12.0, EPWave)
* Design Methodology: Finite State Machine (Mealy FSM)
* Input: Serial data bitstream
* Target Pattern: `110000100`
* Output: Pattern detection indicator (`d_out`)

## 4. Working Principle
1. The input bitstream is applied serially to the sequence detector.
2. The FSM monitors the incoming bits.
3. Each incoming bit is compared with the expected DOB pattern.
4. When all 9 bits match the predefined sequence, the detection output is activated.
5. If the sequence does not match, the FSM continues searching for the pattern.

## 5. FSM Description
A Finite State Machine is used to track the incoming bit sequence. Each state (S0 to S8) represents the progress of matching the DOB pattern. The FSM changes its state depending on the current input bit and generates the detection output when the complete pattern is matched.

![State diagram](images/state_diagram.jpg)

## 6. Simulation
The design is verified using a Verilog testbench (`tb_dec_4.v`) on EDA Playground. The testbench sends 20 pseudo-random bits from an LFSR, followed by the DOB pattern. The waveform is used to observe:

* Clock signal
* Reset signal
* Serial input data
* FSM state transitions
* Pattern detection output

![Waveform](images/waveform.png)

## 7. Expected Output
When the input bitstream contains the sequence `110000100`, the detector generates a detection signal. In this simulation, `d_out` is high from 2850 ns to 2950 ns.

## 8. Conclusion
The DOB Pattern Detector demonstrates the implementation of a sequence detector using an FSM in Verilog HDL. The design detects a predefined 9-bit birthday pattern in a serial bitstream, and its operation is verified through simulation on EDA Playground.
