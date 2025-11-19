# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Nov 13 15:31:58 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../tcl/template.dp.tcl
# entering suspend mode
resume
# resuming normal operation
time_info
get_db lp_clock_gating_min_flops
get_db $DESIGN/
get_db $DESIGN
get_db designs
get_db [get_db designs]
get_db [get_db designs] .lp_clock_gating_max_flops
man .lp_clock_gating_max_flops
man lp_clock_gating_max_flops
report_timing
report_qor
gui_show
