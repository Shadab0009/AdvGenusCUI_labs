current_design dtmf_chip
create_clock {refclk} -name refclk -period 6
create_generated_clock -name vclk1 -source {refclk} -divide_by 1 {DTMF_INST/PLLCLK_INST/clk1x DTMF_INST/TDSP_CORE_INST/write DTMF_INST/TDSP_CORE_INST/read DTMF_INST/RESULTS_CONV_INST/digit_clk}
create_generated_clock -name vclk2 -source {refclk} -multiply_by 2 {DTMF_INST/PLLCLK_INST/clk2x}
set_clock_uncertainty 0.1  -from [all_clocks] -to [all_clocks]
create_clock {scan_clk} -name scan_clk -period 6

set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports port_pad_data_in*]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {int}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {pllrst}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {spi_fs}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {ibias}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {reset}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {spi_data}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {scan_en}]
set_input_delay .5 -clock [get_clocks {vclk2}] [get_ports {test_mode}]

set_output_delay .5 -clock [get_clocks {vclk2}] [get_ports port_pad_data_out*]
set_output_delay .5 -clock [get_clocks {vclk2}] [get_ports tdigit*]
set_output_delay .5 -clock [get_clocks {vclk2}] [get_ports {tdigit_flag}]
set_output_delay .5 -clock [get_clocks {vclk2}] [get_ports {vc*}]

set_driving_cell -lib_cell PDO04CDG -library tpz973gtc -no_design_rule -pin PAD -from_pin I [all_inputs]
set_load 6.9770 [all_outputs]

set_false_path -from [get_ports {reset}] 
set_false_path -from [get_ports {spi_fs spi_data}]
set_false_path -from [get_ports {test_mode}]
set_false_path -from [get_ports {scan_en}]

set_case_analysis 0 [get_ports {scan_en}]
set_case_analysis 0 [get_ports {test_mode}]
set_wire_load_mode enclosed
set_wire_load_model -library slow_normal -name tsmc090_wl150 DTMF_INST
set_wire_load_selection_group -library tpz973gtc WireAreaCon
