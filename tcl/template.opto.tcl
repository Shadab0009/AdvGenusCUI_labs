# Lab: Timing Optimization: Tcl optimization file.
source ../tcl/setup.phys.tcl
set DESIGN tdsp_core
include read_lib.phys.tcl
read_libs $LIBRARY 
read_physical -lef $LEF_LIBRARY 
suspend
set_db cap_table_file ../libraries/tsmc13fsg.capTbl 
set_db lp_insert_clock_gating true 
include read_rtl.phys.tcl
elaborate $DESIGN
check_design
suspend
read_sdc ../constraints/tdsp_core.sdc 
# source ../tcl/others.tcl
check_timing_intent
set_db [get_db designs] .lp_clock_gating_max_flops 16 
set_db [get_db designs] .lp_clock_gating_min_flops 4 
syn_generic
syn_map
syn_opt
report_qor
