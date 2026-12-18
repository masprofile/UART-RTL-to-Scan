source [file join [file dirname [info script]] scripts dc_common.tcl]
set out $root/results/dft
file mkdir $out
set_svf $out/UART_TX.svf
read_verilog $root/dft/UART_TX_core.v
read_verilog $root/dft/UART_TX_scan.v
current_design UART_TX
if {![link]} {error "DFT design link failed"}
source $root/cons.tcl
set_scan_configuration -style multiplexed_flip_flop -chain_count 1
compile -scan
set_dft_signal -view existing_dft -type ScanClock -port scan_clk -timing {45 55}
set_dft_signal -view existing_dft -type Reset -port scan_rst -active_state 0
# The existing mux selector must be held high during the scan protocol.
set_dft_signal -view existing_dft -type Constant -port test_mode -active_state 1
set_dft_signal -view spec -type ScanEnable -port SE -active_state 1
set_dft_signal -view spec -type ScanDataIn -port SI
set_dft_signal -view spec -type ScanDataOut -port SO
create_test_protocol
redirect -file $out/dft_drc_pre.rpt {dft_drc -verbose}
redirect -file $out/scan_preview.rpt {preview_dft -show scan_summary}
write_test_protocol -output $out/UART_TX_pre_dft.spf
set preview [open $out/scan_preview.rpt r]
set preview_text [read $preview]
close $preview
if {![regexp {Number of chains:[[:space:]]*[1-9][0-9]*} $preview_text]} {
    puts stderr "Scan preview found no usable chains"
    exit 1
}
insert_dft
compile -scan -incremental
redirect -file $out/dft_drc_post_dft.rpt {dft_drc -verbose -coverage_estimate}
redirect -file $out/scan_paths.rpt {report_scan_path -view existing_dft -chain all}
set_case_analysis 0 [get_ports {test_mode SE}]
change_names -rules verilog -hierarchy
write_file -format verilog -hierarchy -output $out/UART_TX.v
reports $out
redirect -file $out/ports.rpt {report_port}
set_svf -off
exit
