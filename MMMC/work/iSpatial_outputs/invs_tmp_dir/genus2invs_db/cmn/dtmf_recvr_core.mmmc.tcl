#################################################################################
#
# Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Fri Nov 14 13:40:05 IST 2025
#
#################################################################################

## library_sets
create_library_set -name PVT_1P08V_125C \
    -timing { /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/gsclib045_v3.5/timing/slow.lib \
              /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/pllclk_slow.lib \
              /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_S128x16.lib \
              /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_S256x16.lib \
              /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/macro_libs/CDK_R512x16.lib }

## opcond
create_opcond -name max \
    -process 1.0 \
    -voltage 1.08 \
    -temperature 125.0

## timing_condition
create_timing_condition -name slow \
    -opcond max \
    -library_sets { PVT_1P08V_125C }

## rc_corner
create_rc_corner -name rc_max \
    -temperature 125.0 \
    -qrc_tech /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work/../LIB/qrcTechFile \
    -pre_route_res 1.0 \
    -pre_route_cap 1.0 \
    -pre_route_clock_res 0.0 \
    -pre_route_clock_cap 0.0 \
    -post_route_res {1.0 1.0 1.0} \
    -post_route_cap {1.0 1.0 1.0} \
    -post_route_cross_cap {1.0 1.0 1.0} \
    -post_route_clock_res {1.0 1.0 1.0} \
    -post_route_clock_cap {1.0 1.0 1.0}

## delay_corner
create_delay_corner -name slow_maxrc \
    -early_timing_condition { slow } \
    -late_timing_condition { slow } \
    -early_rc_corner rc_max \
    -late_rc_corner rc_max

## constraint_mode
create_constraint_mode -name func \
    -sdc_files { ./iSpatial_outputs/invs_tmp_dir/genus2invs_db/cmn/dtmf_recvr_core.mmmc/modes/func/func.sdc.gz }

## analysis_view
create_analysis_view -name func-slow_maxrc \
    -constraint_mode func \
    -delay_corner slow_maxrc

## set_analysis_view
set_analysis_view -setup { func-slow_maxrc } \
                  -hold { func-slow_maxrc } \
                  -leakage func-slow_maxrc \
                  -dynamic func-slow_maxrc

## latency
