onerror {quit -code 1 -f}
if {![file exists work]} {vlib work}
vlog -sv rtl/uart_rx.v tb/tb_uart_rx.sv
vsim -voptargs=+acc work.tb_uart_rx +vcd
catch {do wave.do}
run -all
