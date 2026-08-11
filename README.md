# uart-with-fifo
UART with FIFO

Description

This project implements a UART (Universal Asynchronous Receiver/Transmitter) communication system with FIFO buffers. The FIFO helps temporarily store data during transmission and reception, preventing data loss when the UART is busy.

Features

- UART transmitter
- UART receiver
- TX FIFO and RX FIFO
- Start and stop bit generation/detection
- FIFO full and empty flags
- Parameterized data width and clock frequency
- Verilog HDL implementation
- Testbench for functional verification
- Simulation waveform analysis

Block Diagram

             ┌──────────────┐
TX Data ────►│   TX FIFO    │
             └──────┬───────┘
                    │
                    ▼
             ┌──────────────┐
             │ UART         │──────► TX
             │ Transmitter  │
             └──────────────┘

RX ─────────►┌──────────────┐
             │ UART         │
             │ Receiver     │
             └──────┬───────┘
                    │
                    ▼
             ┌──────────────┐
             │   RX FIFO    │──────► RX Data
             └──────────────┘

Working

The transmitter stores parallel data in the TX FIFO. The UART transmitter reads data from the FIFO and converts it into serial data using a start bit, data bits, and stop bit.

The UART receiver receives serial data, converts it back into parallel data, and stores the received data in the RX FIFO. The user logic can then read the received data from the FIFO.

Modules

- "uart_tx.v" – UART transmitter
- "uart_rx.v" – UART receiver
- "fifo.v" – Parameterized FIFO memory
- "uart_fifo.v" – Top-level UART with FIFO module
- "uart_fifo_tb.v" – Simulation testbench

Verification

The testbench verifies:

1. FIFO write operation
2. FIFO read operation
3. UART transmission
4. UART reception
5. Data integrity between transmitter and receiver
6. FIFO full and empty conditions

Simulation

The design can be simulated using tools such as:

- ModelSim
- QuestaSim
- Vivado Simulator
- Icarus Verilog
- GTKWave

Expected Result

The transmitted data should be correctly received at the receiver side through the UART interface. The simulation waveform should show the UART TX/RX signals and FIFO control signals operating correctly.

Applications

- Microcontroller communication
- FPGA-based serial communication
- Embedded systems
- Data buffering
- Digital communication systems

Author

UART with FIFO – Verilog HDL Project
author:sai teja sree 
