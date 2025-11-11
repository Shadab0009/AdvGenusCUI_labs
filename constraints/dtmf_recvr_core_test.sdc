# ####################################################################

#  Created by RTL Compiler (RC) v05.20-s025_1 on Mon Jun 19 02:15:57 PM CST 2006

# ####################################################################

set sdc_version 1.4


# Set the current design
current_design dtmf_recvr_core

set_case_analysis 1 [get_ports test_mode]
set_case_analysis 1 [get_ports scan_en]
create_clock -name "scanclk" -period 10.0 -waveform {0.0 5.0} [get_ports scan_clk]

set_false_path -from [list \
  [get_ports reset]  \
  [get_ports test_mode] ]


