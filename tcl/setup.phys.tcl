# *********************************************************
# * Script Name  : Genus initialization script
# *********************************************************


set LOCAL_DIR "[exec pwd]/.."
set SYNTH_DIR ${LOCAL_DIR}/work1
set TCL_PATH		${LOCAL_DIR}/tcl
set REPORTS_PATH          ${LOCAL_DIR}/work1/reports                            
# set LIB_PATH		"${LOCAL_DIR}/libraries/TIMING/CUSTOM ${LOCAL_DIR}/libraries/TIMING/IO ${LOCAL_DIR}/libraries/TIMING/STDCELL ${LOCAL_DIR}/libraries/LEF/CUSTOM ${LOCAL_DIR}/libraries/LEF/IO ${LOCAL_DIR}/libraries/LEF/STDCELL"

set LIB_PATH		"${LOCAL_DIR}/libraries/TIMING/STDCELL ${LOCAL_DIR}/libraries/LEF/STDCELL"

set RTL_PATH		{../rtl}
set top_module 		"tdsp_core"
set MODULE		$top_module


set MSGS_TO_BE_SUPRESSED {LBR-30 LBR-31 LBR-58 LBR-40 LBR-41 LBR-83 VLOGPT-35}

set SYN_EFFORT          high
set MAP_EFFORT          high
set INC_EFFORT		high

set THE_DATE            [exec date +%m%d.%H%M]

# *********************************************************
# * Include Utilities Provided by Cadence
# *********************************************************
include load_etc.tcl

# *********************************************************
# * Display the system info and Start Time
# *********************************************************

puts "The output file  PREFIX is ${THE_DATE} \n"

# *********************************************************
# * Define the Diagnostic Variables (Remove the comments from the desired settings)
# *********************************************************
set iopt_stats 1
set map_fancy_names 1

# *********************************************************
# * Define the QoR Related Variables (Remove the comments from the desired settings
# *********************************************************

# *********************************************************
# * Define Tool Setup and Compatibility
# *********************************************************

set_db information_level 9 	;# valid range: 1 (least verbose) through 9(most verbose)
set_db tns_opto false      ;# This will affect global and incr opto

# By default, allow optimizations below.  If not desired, remove comments.
#set_db  delete_unloaded_seqs false 
#set_db  optimize_constant_0_flops false 
#set_db  optimize_constant_1_flops  false

# *********************************************************
# * Strain out extraneous messages
# *********************************************************
suppress_messages $MSGS_TO_BE_SUPRESSED

# Set the power target/report units
set_db lp_power_unit uW 

set_db  init_lib_search_path ${LIB_PATH} 
set_db init_hdl_search_path ${RTL_PATH} 
set_db  script_search_path ${TCL_PATH} 
set_db  hdl_track_filename_row_col true

echo on
