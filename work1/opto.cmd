# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Nov 13 14:45:10 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../tcl/template.opto.tcl
# entering suspend mode
resume
# resuming normal operation
# entering suspend mode
resume
# resuming normal operation
time_info FINAL
report_timing
report_timing_summary
report_clock_gating
report_power
report_summary
report_gates
get_db lib*
get_db libraries
get_db library_set
get_db library_sets
get_db * -category lib*
get_db * -category lib* > /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work1/opto_get_db_lib.txt
get_db * -category lib* > /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work1/t.txt
get_db * -category lib* > /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work1/t.txt
gui_show
report_timing
report_timing -path_type full_clock
report_logic_levels_histogram
report_timing -path_type full_clock
exit
