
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

# read_def ../def/tdsp_core.def

read_sdc ../constraints/tdsp_core.sdc
check_timing_intent 


set_db [get_db designs] .lp_clock_gating_max_flops 16 
set_db [get_db designs] .lp_clock_gating_min_flops 4 
source ../tcl/cost_groups.tcl

set_db iopt_ultra_optimization true
# set_db [get_db modules m16x16] .retime true 
syn_generic
syn_map
syn_opt
  
report_timing
report_qor
report_area

set_multicycle_path -through [get_db insts MPY_32_INST_M16X16_INST_pipe_reg*] -setup 2
# set_multicycle_path -through [get_db insts MPY_32_INST_M16X16_INST_mul_14_12*] -setup 2
# set_multicycle_path -through [get_db insts MPY_32_INST/M16X16_INST] -setup 2
# set_dc_commands disabled
# set_db iopt_ultra_optimization true

syn_opt -incremental 
report_timing
report_qor
report_area
 
write_db -common INVS -design tdsp_core
write_hdl -lec tdsp_core > tdsp_core.lec.v
report_qor
