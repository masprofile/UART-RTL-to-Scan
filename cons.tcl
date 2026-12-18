# Values assume library units of ns and pF.
foreach key {DRIVE_CELL SLOW_LIB FAST_LIB SLOW_OP FAST_OP} {
    if {![info exists ::env($key)]} {error "Set $key to the lab library value"}
}
create_clock -name CLK -period 1000 [get_ports CLK]
set_clock_uncertainty -setup 0.025 [get_clocks CLK]
set_clock_uncertainty -hold 0.01 [get_clocks CLK]
set data_inputs [remove_from_collection [all_inputs] [get_ports {CLK RST}]]
set_input_delay 300 -clock CLK $data_inputs
set_output_delay 300 -clock CLK [all_outputs]
set_driving_cell -lib_cell $::env(DRIVE_CELL) [all_inputs]
set_load 0.1 [all_outputs]
set_dont_touch_network [get_ports {CLK RST}]
set_operating_conditions -analysis_type bc_wc -max $::env(SLOW_OP) -max_library $::env(SLOW_LIB) -min $::env(FAST_OP) -min_library $::env(FAST_LIB)
