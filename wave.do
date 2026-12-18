add wave -radix binary sim:/tb_uart_rx/clk sim:/tb_uart_rx/rst sim:/tb_uart_rx/rx_serial
add wave -radix hexadecimal sim:/tb_uart_rx/rx_data
add wave sim:/tb_uart_rx/rx_valid sim:/tb_uart_rx/rx_ready
add wave sim:/tb_uart_rx/framing_error sim:/tb_uart_rx/overrun
