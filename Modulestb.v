uart_tx.v – UART transmitter
uart_rx.v – UART receiver
fifo.v – Parameterized FIFO memory
uart_fifo.v – Top-level UART with FIFO module
uart_fifo_tb.v – Simulation testbench
Verification
The testbench verifies:
FIFO write operation
FIFO read operation
UART transmission
UART reception
Data integrity between transmitter and receiver
FIFO full and empty conditions