# Script for Non Physical run
source ../tcl/setup.phys.tcl
set DESIGN tdsp_core
include read_lib.phys.tcl
#set_db lib_lef_consistency_check_enable false 
set_db read_def_libcell_mismatch_error 0
read_libs $LIBRARY 
read_physical -lef $LEF_LIBRARY 
set_db cap_table_file ../libraries/tsmc13fsg.capTbl 
set_db lp_insert_clock_gating true 
set_db tns_opto true
include read_rtl.phys.tcl
elaborate $DESIGN
check_design
read_def ../def/tdsp_core.def
read_sdc ../constraints/tdsp_core.sdc
check_timing_intent 
set_db [get_db designs] .lp_clock_gating_max_flops 200 
set_db [get_db designs] .lp_clock_gating_min_flops 4 
set_db [get_db modules m16x16] .retime true
set_db innovus_executable /icd/flow/INNOVUS/INNOVUS191/19.10-p002_1/lnx86/bin/innovus
syn_generic -physical
syn_map -physical
syn_opt -physical 
report_qor
