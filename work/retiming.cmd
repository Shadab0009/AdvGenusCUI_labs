# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Wed Nov 12 14:24:34 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../tcl/template.dp.tcl
# entering suspend mode
resume
# resuming normal operation
report_qor
report_timing
report_timing -logic_levels
report_timing -logic_levels 10
report_timing
report_timing -fields {logic_levels}
report_timing -fields {logic_level}
get_db design
get_db design:tdsp_core
get_design
get_design
man get_design
get_design *
get_db designs
get_db design:tdsp_core
get_db design_
get_db designs
report_logic_levels_histogram
report_yield
report_timing_summary
report_timing_summary -checks
report_timing_summary -checks all
report_timing_summary -checks all
report_timing_summary -checks timing
man report_timing_summary
report_summary
report_summary -directory
man report_summary
report_case_analysis
man report_case_analysis
report_case_analysis [get_db designs]
get_db designs
report_case_analysis tdsp_core
report_case_analysis [get_db designs]
report_clock_gating
report_hierarchy
report_clocks
report_runtime
report_ungroup_modules
report_flow
report_messages
report_mod
report_mode
report_module
report_summary
report_summary tdsp_core
report_summary -directory fv
report_units
help *lib*
report_timing_derate
report_logic_levels_histogram
report_timing
@genus:root: 50% get_logic_levels "report_timing -from TDSP_CORE_INST/EXECUTE_INST_sel_op_b_reg[2]/CP -to TDSP_CORE_INST/EXECUTE_INST_p_reg[31]/SI"
50% get_logic_levels "report_timing -from TDSP_CORE_INST/EXECUTE_INST_sel_op_b_reg[2]/CP -to TDSP_CORE_INST/EXECUTE_INST_p_reg[31]/SI"
get_logic_levels "report_timing -from TDSP_CORE_INST/EXECUTE_INST_sel_op_b_reg[2]/CP -to TDSP_CORE_INST/EXECUTE_INST_p_reg[31]/SI"
help *logic_levels*
report_timing -from TDSP_CORE_INST/EXECUTE_INST_sel_op_b_reg[2]/CP \
              -to TDSP_CORE_INST/EXECUTE_INST_p_reg[31]/SI \
              -nworst 1 -path_type full \
              -delay_type max \
              -max_paths 1
help *logic_levels*
check_design
check_timing_intent
check_timing_intent -verbose
check_floorplan
check_design -all
report_summary
report_utilization
gui_show
write_do_lec -top tdsp_core -golden_design RTL -revised_design fv_map -
flat -no_exit -write_session lec_genus_dp_int -verbose -log_file
lec_genus_int.dp.log > lec_run_int.dp.do
write_do_lec -top tdsp_core -golden_design RTL -revised_design fv/tdsp_core/fv_map.v.gz -no_exit -write_session lec_genus_dp_int -verbose -log_file lec_genus_int.dp.log > lec_run_int_dp.do
write_hdl > tdsp_core.dp.final.v
report_gates
get_db designs
report_lib
help *report_lib*
report_library_message_summary
report_summary
report_summary -directory all
report_timing_summary
check_design
check_timing_intent
exit
