source ../tcl/setup.phys.tcl
set DESIGN tdsp_core
include read_lib.phys.tcl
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
source ../tcl/cost_groups.tcl

set_db [get_db cost_groups m_clk] .initial_target 0 
set_db iopt_ultra_optimization true
set_db [get_db modules m16x16] .retime true 
set_db [get_db modules m16x16] .ungroup_ok false 
set_db [get_db modules m16x16] .retime_hard_region true
set_db retime_verification_flow true

set_db syn_generic_effort high
syn_generic 
set_db syn_map_effort high
set_db syn_opt_effort high

syn_map

write_do_lec -top tdsp_core -golden_design RTL -revised_design fv_map -flat -no_exit -write_session lec_genus_dp_int -verbose -log_file lec_genus_int.dp.log > lec_run_int.dp.do

syn_opt

report_qor
report_timing
report_area

#retime -prepare
#retime -min_delay


syn_opt -incremental 
report_qor
report_timing
report_area

write_db -common INVS -design tdsp_core

write_hdl > tdsp_core.dp.final.v

# write_do_lec -top tdsp_core -golden_design RTL -revised_design tdsp_core.dp.final.v  -flat -no_exit -write_session lec_genus -verbose -log_file lec_genus.final.log > lec_run_final.dp.do

write_do_lec -top tdsp_core -golden_design fv_map -revised_design tdsp_core.dp.final.v  -flat -no_exit -write_session lec_genus -verbose -log_file lec_genus.final.log > lec_run_final.dp.do

