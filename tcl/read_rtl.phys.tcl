# ****************************************************************************
# * Script Name  : RTL reader
# * Developed by : Carl Schwink (schwink@cadence.com)
# * Version      : 1.0         
# * Copyright 2004 Cadence Design Systems, Inc.  All Rights Reserved
# ****************************************************************************
# * Description:
# *
# * Reads in the RTL for the Genus-LP workshop compiles.  Called from within
# * Genus, after the libraries have been loaded.
# *
# ****************************************************************************
# * Change History:
# *
# * Version Date      Change
# *   1.0   08/26/04  Carl Schwink (schwink@cadence.com) - Initial version
# *   1.1   09/08/04  Carl - added preserve for unused registers
# *   1.2  03/01/07   Loomis - Added updates for 6.2 RTM workshop
# *
# ****************************************************************************

set rtlList " \
accum_stat.v \
alu_32.v \
arb.v \
data_bus_mach.v \
decode_i.v \
decoder.v \
execute_i.v \
m16x16.v \
mult_32.v \
port_bus_mach.v \
prog_bus_mach.v \
tdsp_core_glue.v \
tdsp_core_mach.v \
tdsp_core.v \
power_manager.v \
"

# Make sure we preserve all registers ... no optimizations desired
# in this workshop...
set_db hdl_preserve_unused_registers true 

read_hdl $rtlList

# If we are going to insert scan, set attributes to force scan flops to be used 
# from the very start, and set up the scan style for the design...

#if {$scan == 1} {
#   set_db [get_db designs] .dft_scan_map_mode force_all 
#   set_db [get_db designs] .dft_connect_shift_enable_during_mapping tie_off 
#   set_db [get_db designs] .dft_connect_scan_data_pins_during_mapping loopback 
#   set_db [get_db designs] .dft_mix_clock_edges_in_scan_chains true 
#   }
#
