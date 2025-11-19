################################################################################
#
# Genus(TM) Synthesis Solution setup file
# Created by Genus(TM) Synthesis Solution 21.14-s082_1
#   on 11/13/2025 14:53:28
#
# This file can only be run in Genus Common UI mode.
#
################################################################################


# This script is intended for use with Genus(TM) Synthesis Solution version 21.14-s082_1


# Remove Existing Design
################################################################################
if {[::legacy::find -design design:dtmf_recvr_core] ne ""} {
  puts "** A design with the same name is already loaded. It will be removed. **"
  delete_obj design:dtmf_recvr_core
}


# To allow user-readonly attributes
################################################################################
::legacy::set_attribute -quiet force_tui_is_remote 1 /


# Source INIT Setup file
################################################################################
source OUTPUT/outputs_21.14-s082_1/syn_opt_dtmf_recvr_core.genus_init.tcl
read_metric -id current OUTPUT/outputs_21.14-s082_1/syn_opt_dtmf_recvr_core.metrics.json

phys::read_script OUTPUT/outputs_21.14-s082_1/syn_opt_dtmf_recvr_core.g.gz
puts "\n** Restoration Completed **\n"


# Data Integrity Check
################################################################################
# program version
if {"[string_representation [::legacy::get_attribute program_version /]]" != "21.14-s082_1"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-91] "golden program_version: 21.14-s082_1  current program_version: [string_representation [::legacy::get_attribute program_version /]]"
}
# license
if {"[string_representation [::legacy::get_attribute startup_license /]]" != "Genus_Synthesis"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-91] "golden license: Genus_Synthesis  current license: [string_representation [::legacy::get_attribute startup_license /]]"
}
# slack
set _slk_ [::legacy::get_attribute slack design:dtmf_recvr_core]
if {[regexp {^-?[0-9.]+$} $_slk_]} {
  set _slk_ [format %.1f $_slk_]
}
if {$_slk_ != "-555.7"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden slack: -555.7,  current slack: $_slk_"
}
unset _slk_
# multi-mode slack
if {"[string_representation [::legacy::get_attribute slack_by_mode design:dtmf_recvr_core]]" != "{{mode:dtmf_recvr_core/view_wcl_slow 0.1} {mode:dtmf_recvr_core/view_wcl_fast -555.7} {mode:dtmf_recvr_core/view_wcl_typical 280.5}}"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden slack_by_mode: {{mode:dtmf_recvr_core/view_wcl_slow 0.1} {mode:dtmf_recvr_core/view_wcl_fast -555.7} {mode:dtmf_recvr_core/view_wcl_typical 280.5}}  current slack_by_mode: [string_representation [::legacy::get_attribute slack_by_mode design:dtmf_recvr_core]]"
}
# tns
set _tns_ [::legacy::get_attribute tns design:dtmf_recvr_core]
if {[regexp {^-?[0-9.]+$} $_tns_]} {
  set _tns_ [format %.0f $_tns_]
}
if {$_tns_ != "9231"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden tns: 9231,  current tns: $_tns_"
}
unset _tns_
# cell area
set _cell_area_ [::legacy::get_attribute cell_area design:dtmf_recvr_core]
if {[regexp {^-?[0-9.]+$} $_cell_area_]} {
  set _cell_area_ [format %.0f $_cell_area_]
}
if {$_cell_area_ != "241615"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden cell area: 241615,  current cell area: $_cell_area_"
}
unset _cell_area_
# net area
set _net_area_ [::legacy::get_attribute net_area design:dtmf_recvr_core]
if {[regexp {^-?[0-9.]+$} $_net_area_]} {
  set _net_area_ [format %.0f $_net_area_]
}
if {$_net_area_ != "5693"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden net area: 5693,  current net area: $_net_area_"
}
unset _net_area_
# library domain count
if {[llength [::legacy::find /libraries -library_domain *]] != "3"} {
   mesg_send [::legacy::find -message /messages/PHYS/PHYS-92] "golden # library domains: 3  current # library domains: [llength [::legacy::find /libraries -library_domain *]]"
}
