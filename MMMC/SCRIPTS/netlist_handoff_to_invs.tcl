# Innovus preCTS script for netlist handoff
set _OUTPUTS_PATH "iSpatial_outputs"
set DESIGN dtmf_recvr_core

set LEF_FILES "../LEF/gsclib045_v3.5/lef/gsclib045_tech.lef \
  ../LEF/gsclib045_v3.5/lef/gsclib045_macro.lef \
  ../LEF/macro_lefs/pllclk.lef \
  ../LEF/macro_lefs/CDK_S128x16.lef \
  ../LEF/macro_lefs/CDK_S256x16.lef \
  ../LEF/macro_lefs/CDK_R512x16.lef"

# load only specific files from Genus 
read_mmmc ../SCRIPTS/mmmc_iSpatial.tcl
read_physical -lef $LEF_FILES

read_netlist ${_OUTPUTS_PATH}/final_netlist/${DESIGN}.v 
init_design 
read_def ../DEF/fp.def
# should include scan def too if scan is present
suspend
# run prects optimization 
place_opt_design

