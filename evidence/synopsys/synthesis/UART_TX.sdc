###################################################################

# Created by write_sdc on Fri Dec 18 08:29:33 2026

###################################################################
set sdc_version 2.1

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current mA
set_operating_conditions -analysis_type bc_wc -max                             \
scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -max_library                             \
scmetro_tsmc_cl013g_rvt_ss_1p08v_125c\
                         -min scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c            \
-min_library scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c
set_driving_cell -lib_cell BUFX2M [get_ports CLK]
set_driving_cell -lib_cell BUFX2M [get_ports RST]
set_driving_cell -lib_cell BUFX2M [get_ports PAR_TYP]
set_driving_cell -lib_cell BUFX2M [get_ports PAR_EN]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[7]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[6]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[5]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[4]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[3]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[2]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[1]}]
set_driving_cell -lib_cell BUFX2M [get_ports {P_DATA[0]}]
set_driving_cell -lib_cell BUFX2M [get_ports DATA_VALID]
set_load -pin_load 0.1 [get_ports TX_OUT]
set_load -pin_load 0.1 [get_ports Busy]
create_clock [get_ports CLK]  -period 1000  -waveform {0 500}
set_clock_uncertainty -setup 0.025  [get_clocks CLK]
set_clock_uncertainty -hold 0.01  [get_clocks CLK]
set_input_delay -clock CLK  300  [get_ports PAR_TYP]
set_input_delay -clock CLK  300  [get_ports PAR_EN]
set_input_delay -clock CLK  300  [get_ports {P_DATA[7]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[6]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[5]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[4]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[3]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[2]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[1]}]
set_input_delay -clock CLK  300  [get_ports {P_DATA[0]}]
set_input_delay -clock CLK  300  [get_ports DATA_VALID]
set_output_delay -clock CLK  300  [get_ports TX_OUT]
set_output_delay -clock CLK  300  [get_ports Busy]
