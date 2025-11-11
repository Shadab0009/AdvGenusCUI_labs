# Innovus preCTS script for DB handoff
set _OUTPUTS_PATH "iSpatial_outputs"
set DESIGN dtmf_recvr_core

# Fill in OUTPUTS_PATH below
read_db ${_OUTPUTS_PATH}/final_db/${DESIGN}.stylus.enc
time_design -report_only 

suspend
# run prects optimization 
place_opt_design

