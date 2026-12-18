source [file join [file dirname [info script]] common.tcl]
set out $root/results/$stage
set dest $root/results/$formal_stage
file mkdir $dest
set_app_var synopsys_auto_setup true
set_svf $out/UART_TX.svf
read_db [list $::env(SLOW_DB) $::env(FAST_DB)]
read_verilog -r $root/rtl/UART_TX.v
set_top r:/WORK/UART_TX
read_verilog -i $out/UART_TX.v
set_top i:/WORK/UART_TX
if {$stage eq "dft"} {
    foreach pin {test_mode SE SI scan_clk scan_rst} {
        set_constant i:/WORK/UART_TX/$pin 0
    }
    set_dont_verify_points i:/WORK/UART_TX/SO
}
match
set passed [verify]
report_passing_points > $dest/passing_points.rpt
report_failing_points > $dest/failing_points.rpt
report_unmatched_points > $dest/unmatched_points.rpt
report_unverified_points > $dest/unverified_points.rpt
report_aborted_points > $dest/aborted_points.rpt
if {!$passed} {exit 1}
exit
