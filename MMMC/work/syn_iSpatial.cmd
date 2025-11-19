# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Fri Nov 14 13:21:05 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../SCRIPTS/run_iSpatial.tcl
check_design -all
suppress_messages
report_summary
resume
report_timing
puts "Runtime & Memory after 'syn_opt -spatial'"
time_info ISPATIAL
report_messages > $_REPORTS_PATH/${DESIGN}_messages.rpt      ;# Summarizes the information, Warnings, Errors issued by Genus in the current run since last report
report_gates > $_REPORTS_PATH/${DESIGN}_gates.rpt            ;# Reports the technology library cells that were implemented
report_power > $_REPORTS_PATH/${DESIGN}_power.rpt            ;# Reports the leakage power and dynamic power
write_reports -directory $_REPORTS_PATH -tag final           ;# Generate reports from Genus session
write_do_lec -golden_design fv_map -revised_design ${_OUTPUTS_PATH}/final/${DESIGN}.v.gz -no_exit -logfile  ${_LOG_PATH}/fv_map_2_final.lec.log > ${_OUTPUTS_PATH}/fv_map_2_final.lec.do
report_timing
report_timing -views func-fast_maxrc
write_db -common INVS -design dtmf_recvr_core
puts "Final Runtime & Memory."
time_info FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"
    
file copy [get_db stdout_log ] ${_LOG_PATH}/.
 
check_floorplan
read_def -fuzzy_match ../DEF/fp.def
check_floorplan -detailed
foreach view [get_db analysis_views -if {.is_setup == true}] {
        if {[llength [all_registers]] > 0} { 
    define_cost_group -name I2C -design $DESIGN
    define_cost_group -name C2O -design $DESIGN
        #We will use the clock cost groups created by the SDCs instead of C2C
    #define_cost_group -name C2C -design $DESIGN
    path_group -from [all_registers] -to [all_outputs] -group C2O -name C2O -view $view
    path_group -from [all_inputs]  -to [all_registers] -group I2C -name I2C -view $view
    #path_group -from [all_registers] -to [all_registers] -group C2C -name C2C -view $view
        }
        
        define_cost_group -name I2O -design $DESIGN
        path_group -from [all_inputs]  -to [all_outputs] -group I2O -name I2O -view $view
    }
    
foreach cg [get_db cost_groups *] {
      report_timing -group [list $cg] >> $_REPORTS_PATH/${DESIGN}_pretim.rpt
    }
syn_generic -physical
puts "Runtime & Memory after 'syn_generic -physical'"
time_info GENERIC
    
write_reports -directory $_REPORTS_PATH -tag generic
write_db ${_OUTPUTS_PATH}/${DESIGN}_generic.db
    
syn_map -physical
puts "Runtime & Memory after 'syn_map -physical'"
time_info MAPPED
    
write_reports -directory $_REPORTS_PATH -tag map
write_db ${_OUTPUTS_PATH}/${DESIGN}_map.db
    
foreach cg [get_db cost_groups *] {
      report_timing -group [list $cg] > $_REPORTS_PATH/${DESIGN}_[vbasename $cg]_post_map.rpt
    }
    
write_do_lec -golden_design rtl -revised_design fv_map -no_exit -logfile ${_LOG_PATH}/rtl_2_fv_map.lec.log > ${_OUTPUTS_PATH}/rtl_2_fv_map.lec.do
set_db invs_save_db true
syn_opt -spatial
puts "Runtime & Memory after 'syn_opt -spatial'"
time_info ISPATIAL
    
report_messages > $_REPORTS_PATH/${DESIGN}_messages.rpt      ;# Summarizes the information, Warnings, Errors issued by Genus in the current run since last report
report_gates > $_REPORTS_PATH/${DESIGN}_gates.rpt            ;# Reports the technology library cells that were implemented
report_power > $_REPORTS_PATH/${DESIGN}_power.rpt            ;# Reports the leakage power and dynamic power
write_reports -directory $_REPORTS_PATH -tag final           ;# Generate reports from Genus session
write_do_lec -golden_design fv_map -revised_design ${_OUTPUTS_PATH}/final/${DESIGN}.v.gz -no_exit -logfile  ${_LOG_PATH}/fv_map_2_final.lec.log > ${_OUTPUTS_PATH}/fv_map_2_final.lec.do
write_db -common INVS -design dtmf_recvr_core
puts "Final Runtime & Memory."
time_info FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"
    
file copy [get_db stdout_log ] ${_LOG_PATH}/.
 
report_timing
report_area
report_analysis_views
gui_show
help leaf_Cell
man leaf_Cell
ls
pwd
gvim syn_mmmc.log
report_timing
report_timing -max_paths 10
