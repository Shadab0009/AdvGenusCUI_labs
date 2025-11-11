# Lab 1 Tcl optimization file.
source ../tcl/setup.phys.tcl
set DESIGN tdsp_core
include read_lib.phys.tcl
read_libs $LIBRARY 
read_physical -lef $LEF_LIBRARY
set_db cap_table_file ../libraries/tsmc13fsg.capTbl 
set_db lp_insert_clock_gating true 
include read_rtl.phys.tcl
elaborate $DESIGN
check_design
read_def ../def/tdsp_core.def
read_sdc ../constraints/tdsp_core.sdc
check_timing_intent 
suspend
set_db [get_db designs] .lp_clock_gating_max_flops 200 
set_db [get_db designs] .lp_clock_gating_min_flops 4 
set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high

syn_generic
syn_map
syn_opt
report_qor
