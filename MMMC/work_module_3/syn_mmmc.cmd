# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Jan 15 10:00:32 2026
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

source ../SCRIPTS/run.tcl
# entering suspend mode
resume
# resuming normal operation
check_design -unresolved
check_design -all
check_timing_intent
check_timing_intent -verbose
