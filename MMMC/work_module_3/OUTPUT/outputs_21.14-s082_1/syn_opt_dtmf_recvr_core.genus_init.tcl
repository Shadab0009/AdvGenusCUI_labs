################################################################################
#
# Init setup file
# Created by Genus(TM) Synthesis Solution on 01/15/2026 10:04:03
#
################################################################################
if { ![is_common_ui_mode] } { error "ERROR: This script requires common_ui to be active."}
::legacy::set_attribute -quiet init_mmmc_version 2 /

read_mmmc OUTPUT/outputs_21.14-s082_1/syn_opt_dtmf_recvr_core.mmmc.tcl

read_physical -lef {/home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/gsclib045_v3.5/lef/gsclib045_tech.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/gsclib045_v3.5/lef/gsclib045_macro.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/macro_lefs/pllclk.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/macro_lefs/CDK_S128x16.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/macro_lefs/CDK_S256x16.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work_module_3/../LEF/macro_lefs/CDK_R512x16.lef}

read_netlist OUTPUT/outputs_21.14-s082_1/syn_opt_dtmf_recvr_core.v.gz

init_design -skip_sdc_read
