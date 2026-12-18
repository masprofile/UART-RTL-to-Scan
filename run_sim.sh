#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
iverilog -g2012 -Wall -s tb_uart_tx -o build/tx.vvp rtl/UART_TX.v tb/tb_uart_tx.sv
iverilog -g2012 -Wall -s tb_uart_rx -o build/rx.vvp rtl/uart_rx.v tb/tb_uart_rx.sv
iverilog -g2012 -Wall -s tb_uart_rx -Ptb_uart_rx.BAUD=6250000 -o build/rx_fast.vvp rtl/uart_rx.v tb/tb_uart_rx.sv
cd build
vvp tx.vvp
vvp rx.vvp +vcd
vvp rx_fast.vvp
