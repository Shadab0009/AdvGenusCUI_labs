# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Wed Nov 12 10:13:04 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../SCRIPTS/run.tcl
# entering suspend mode
gui_show
check_timing_intent
resume
# resuming normal operation
man PHYS-1010
write_db -to_file ${DESIGN}.db
report_timing
report_timing -max_paths 100
report_timing -max_paths 50
report_timing -max_paths 30
write_snapshot
write_snapshot -directory
write_summary
report_summary
man write_snapshot
time_info
time_info MAPPED
time_info OPT
report_timing
report_timing -incr_derate
man report_timing
report_timing -views view_wcl_slow
report_timing -views view_wcl_slow -fields {incr}
report_timing -views view_wcl_slow -fields {incr_delay}
report_timing -views view_wcl_slow -fields {incr_delay socv}
report_timing -views view_wcl_slow -fields {incr_delay ocv}
help report_timing -field
report_timing -views view_wcl_slow -fields {timing_point flags arc edge cell fanout load transition delay delay_mean delay_sigma total_derate incr_derate socv_derate voltage wire_length pin_location instance_location}
report_timing -fields {timing_point flags arc edge cell fanout load transition delay delay_mean delay_sigma total_derate incr_derate socv_derate voltage wire_length pin_location instance_location}
report_timing -fields {timing_point flags arc edge cell fanout load transition delay delay_mean delay_sigma total_derate incr_derate socv_derate voltage wire_length pin_location instance_location}
report_timing -fields {timing_point flags arc edge cell fanout load transition delay delay_mean delay_sigma total_derate incr_derate socv_derate voltage wire_length pin_location instance_location} -path_type full_clock
report_timing
report_timing -path_type full
report_timing -path_type full_clock
help *depth*
get_db design:dtmf_recvr_core .slack_by_mode
get_db design:dtmf_recvr_core .tns_by_mode
get_db design:dtmf_recvr_core .setup_views
get_db_design
get_db design
get_db designs
get_db aocv_library
get_db library
get_db library_set
get_logical_name
report_timing
get_logic_levels report_timing
report_timing -from TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK -to RAM_256x16_TEST_INST_RAM_256x16_INST/ADDRESS[5]
get_logic_levels "report_timing -from TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK -to RAM_256x16_TEST_INST_RAM_256x16_INST/ADDRESS[5]"
help *levels*
report_logic_levels_histogram
report_logic_levels_histogram -view view_wcl_fast
report_logic_levels_histogram -view view_wcl_typical
report_logic_levels_histogram  "report_timing -from TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK -to RAM_256x16_TEST_INST_RAM_256x16_INST/ADDRESS[5]"
report_logic_levels_histogram  "report_timing -from TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK -to RAM_256x16_TEST_INST_RAM_256x16_INST/ADDRESS[5]"
report_logic_levels_histogram -details TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK
man report_logic_levels_histogram
man report_logic_levels
report_logic_levels "report_timing -from TDSP_CORE_INST_EXECUTE_INST_ar0_reg[1]/CK -to RAM_256x16_TEST_INST_RAM_256x16_INST/ADDRESS[5]"
help *logic*
report_timing -path_type endpoint -exceptions [get_db exceptions -if .exception_type==multi_cycle]
get_db exceptions
get_db exceptions -if .exception_type==.multi_cycle
get_db exceptions -if .exception_type==multi_cycle
get_db exceptions -if .exception_type==false_path
get_db exceptions -if.exception_type==false_path
get_db exceptions -if .exception_type==false_path
get_db exceptions -if .exception_type == multi_cycle
get_db exceptions -if .exception_type == flase_path
get_db exceptions
report_timing
report_area
report_area -summary
report_area -depth 5
report_area -depth 50
report_area -detail
report_area -detail -gates
report_area -detail -gates and
report_area -detail -gates AND*
report_area -detail -gates AND2X4
report_area -gates AND2X4
report_area -detail
report_area -detail -hinst
man report_area
report_area -detail -show_leaf_cells -show_full_names
report_area -detail -show_leaf_cells
report_area -show_leaf_cells
report_area
report_gates
report_gates -view fast
get_db design:dtmf_recvr_core .setup_views
report_gates -view view_wcl_fast
report_gates -view view_wcl_fast
help report_gates -view
report_gates -view view_wcl_fast
report_gates -view view_wcl_fast -power
report_gates
report_gates -view view_wcl_fast -power
report_gates -power -library_domain
report_gates -power -yield
report_lib
get_db .library
get_db [get_db designs /designs/dtmf_recvr_core] .library
get_db [get_db designs designs dtmf_recvr_core] .library
get_db designs
