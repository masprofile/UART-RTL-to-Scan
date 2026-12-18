source [file join [file dirname [info script]] scripts dc_common.tcl]
set out $root/results/synthesis
file mkdir $out
set_svf $out/UART_TX.svf
read_verilog $root/rtl/UART_TX.v
current_design UART_TX
if {![link]} {error "UART_TX link failed"}
source $root/cons.tcl
check_design
compile
change_names -rules verilog -hierarchy
write_file -format verilog -hierarchy -output $out/UART_TX.v
write_file -format ddc -hierarchy -output $out/UART_TX.ddc
write_sdc $out/UART_TX.sdc
write_sdf $out/UART_TX.sdf
reports $out
set_svf -off
exit
