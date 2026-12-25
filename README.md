# UART Transceiver RTL Design

A Verilog-based UART (Universal Asynchronous Receiver/Transmitter) design featuring independent transmitter and receiver modules, FSM-based architecture, and simulation-driven verification.

## Project Overview

This project aims to design and verify a UART transceiver using Verilog HDL.

The design will support asynchronous serial communication using configurable baud rates and the standard 8N1 frame format.

The project is developed and verified entirely through simulation, without requiring FPGA hardware.

## Project Specifications

| Parameter | Specification |
|---|---|
| HDL | Verilog |
| Data Width | 8 bits |
| Frame Format | 8N1 |
| Parity | None |
| Bit Order | LSB First |
| Initial Clock Frequency | 50 MHz |
| Initial Baud Rate | 115200 bps |
| Simulation | Icarus Verilog |
| Waveform Analysis | GTKWave |

## Project Architecture

The project consists of three major components:

1. UART Transmitter — Parallel-to-serial conversion.
2. UART Receiver — Serial-to-parallel conversion.
3. UART Transceiver — Integration and loopback verification.

## Development Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Git and GitHub

## Verification Approach

Functional verification will be performed using Verilog testbenches.

Simulation waveforms will be inspected using GTKWave to validate data transmission, bit timing, framing, and receiver operation.

## Project Status

- [x] Repository setup
- [ ] UART protocol study
- [ ] Baud-rate generator
- [ ] UART transmitter
- [ ] UART receiver
- [ ] Transmitter-receiver integration
- [ ] Loopback verification

## Future Improvements

- Parameterized baud-rate configuration
- Configurable data width and parity
- Consecutive frame transmission
- Robust error handling