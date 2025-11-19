################################################################################
#
# Init setup file
# Created by Genus(TM) Synthesis Solution on 11/14/2025 13:24:16
#
################################################################################
if { ![is_common_ui_mode] } { error "ERROR: This script requires common_ui to be active."}
::legacy::set_attribute -quiet init_mmmc_version 2 /

read_mmmc ./iSpatial_outputs/invs_tmp_dir/genus2invs.mmmc.tcl

read_physical -lef {/home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LEF/gsclib045_v3.5/lef/gsclib045_tech.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LEF/gsclib045_v3.5/lef/gsclib045_macro.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/pllclk.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_S128x16.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_S256x16.lef /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_R512x16.lef}

read_netlist ./iSpatial_outputs/invs_tmp_dir/genus2invs.v.gz

init_design -skip_sdc_read
