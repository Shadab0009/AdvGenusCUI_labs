set OUTPUT_PATH "OUTPUT_45NM/outputs"
set REPORT_PATH "OUTPUT_45NM/reports"

if {!file exists $OUTPUT_PATH} {
  file mkdir $OUTPUT_PATH
  puts "Creating directory $OUTPUT_PATH"
}

if {!file exists $REPORT_PATH} {
  file mkdir $REPORT_PATH
  puts "Creating directory $REPORT_PATH"
}

set SYN_EFF medium 
set MAP_EFF medium
set OPT_EFF medium

set libs_path "/home/shadab/shadab/AdvGenusCUI_labs/MMMC/LIB/macro_libs"
read_libs [list \
/home/shadab/shadab/AdvGenusCUI_labs/MMMC/LIB/Nangate45/Nangate45_slow.lib \
$libs_path/CDK_S128x16.lib \
$libs_path/CDK_R512x16.lib \
$libs_path/CDK_S256x16.lib \
$libs_path/pllclk_slow.lib \
$libs_path/pllclk.lib \
]

set_db max_cpus_per_server 8 

set_db syn_generic_effort $SYN_EFF 
set_db syn_map_effort $MAP_EFF 
set_db syn_opt_effort $OPT_EFF 

set_db information_level 9 


set_db tns_opto true 
set_db lp_insert_clock_gating true

puts "Now load the rtl list"

set rtlDir "/home/shadab/shadab/AdvGenusCUI_labs/MMMC/RTL"
set rltList " \
${rtlDir}/pllclk.v \
${rtlDir}/accum_stat.v \
${rtlDir}/alu_32.v \
${rtlDir}/arb.v \
${rtlDir}/data_bus_mach.v \
${rtlDir}/data_sample_mux.v \
${rtlDir}/decode_i.v \
${rtlDir}/decoder.v \
${rtlDir}/digit_reg.v \
${rtlDir}/conv_subreg.v \
${rtlDir}/dma.v \
${rtlDir}/dtmf_recvr_core.v \
${rtlDir}/execute_i.v \
${rtlDir}/m16x16.v \
${rtlDir}/mult_32_dp.v \
${rtlDir}/port_bus_mach.v \
${rtlDir}/prog_bus_mach.v \
${rtlDir}/results_conv.v \
${rtlDir}/spi.v \
${rtlDir}/tdsp_core_glue.v \
${rtlDir}/tdsp_core_mach.v \
${rtlDir}/tdsp_core.v \
${rtlDir}/tdsp_data_mux.v \
${rtlDir}/tdsp_ds_cs.v \
${rtlDir}/test_control.v \
${rtlDir}/ulaw_lin_conv.v \
${rtlDir}/power_manager.v \
${rtlDir}/macro_bb_rtl/ram_128x16_test.v \
${rtlDir}/macro_bb_rtl/ram_256x16_test.v \
"

read_physical -lef " \
$libs_path/CDK_S128x16.lef \
$libs_path/CDK_R512x16.lef \
$libs_path/CDK_S256X16.lef \
$libs_path/pll.lef \
"
set DESIGN dtmf_recvr_core
read_hdl $rtlList
elaborate $DESIGN
init_design

time_info init_design
check_design -unresolved

syn_generic

write_snapshot -directory $OUTPUT_PATH -tag syn_generic 
report_summary -directory $REPORT_PATH
puts "Runtime & Memory after 'syn_generic'"
time_info GENERIC

syn_map

write_snapshot -directory $OUTPUT_PATH -tag syn_map 
report_summary -directory $REPORT_PATH
puts "Runtime & Memory after 'syn_map'"
time_info MAPPED

syn_opt

## generate reports to save the Innovus stats
write_snapshot -innovus -directory $OUTPUT_PATH -tag syn_opt
report_summary -directory $REPORT_PATH
puts "Runtime & Memory after syn_opt"
time_info OPT

## write out the final database
write_db -to_file ${DESIGN}.db

puts "Final Runtime & Memory."
time_info FINAL
puts "============================"
puts "Synthesis Finished ........."
puts "============================"

#quit

