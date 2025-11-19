# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Fri Nov 14 13:54:13 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

gvim ../SCRIPTS/setup.iSpatial.tcl
gui_show
source ../SCRIPTS/setup.iSpatial.tcl
which innovus
set_db opt_spatial_effort extreme
set_db innovus_executable /home/install/INNOVUS211/bin/innovus
gvim ../SCRIPTS/run_iSpatial.tcl
