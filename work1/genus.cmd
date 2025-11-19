# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Thu Nov 13 16:14:22 2025
# Host: ra01 (x86_64 w/Linux 3.10.0-1160.119.1.el7.x86_64) (6cores*12cpus*1physical cpu*Intel(R) Core(TM) i5-10400 CPU @ 2.90GHz 12288KB)
# OS:   CentOS Linux release 7.9.2009 (Core)

man lp_clock_gating_min_flops
man lp_clock_gating_min_flops
man lp_clock_gating_min_flops > /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work1/lp_clock_gating_min_flops.txt
man read_rtl.phys.tcl
help read_rtl.phys.tcl
check_design
man check_design
man check_design > /home/shadab/shadab/AdvGenusCUI_labs/MMMC/work1/check_design.txt
pwd
ls -lrt
man opt_spatial_effort
man innovus_executable
man invs_temp_dir
man invs_temp_dir > invs_temp_dir.txt
man invs_temp_dir
man lib_lef_consistency_check_enable
man check_timing_intent
man check_timing_intent > check_timing_intent.txt
ls -lrt
man invs_enable_common_preserve
man invs_enable_common_preserve > invs_enable_common_preserve.txt
GENUS 21.14-s082_1 Cadence Design Systems, Inc.
elaborate(1)                  General Commands Manual                  elaborate(1)
Name
elaborate - create a design hierarchy consisting of a top-level design and its referenced subdesigns from
Verilog/SystemVerilog modules or VHDL entity/architectures
Syntax
elaborate [-parameters string] [-lib_path path]+ [-lib_extension extension]+ [module+]
Description
elaborate creates a design hierarchy consisting of a top-level design and its referenced subdesigns from
Verilog/SystemVerilog modules or VHDL entity/architectures. If the top-level design is not specified, it
elaborates all the modules not instantiated by any other module as toplevel and elaborates them all along with
their subdesigns.
The command transforms each module/architecture to be represented as a design in the form of a structural
netlist. It also performs semantic checking, sequential register (flops/latches) inferencing, and high-level HDL
optimizations. Instances of undefined modules/entities are marked as unresolved and the corresponding
modules/entities reported as blackboxes. You can set the attribute hdl_error_on_latch to true, to error out
for latches inferred during elaborate and set the attribute hdl_error_on_blackbox to true, to error out for
blackboxes during elaborate
The command returns the directory path to the top-level design(s) that it creates.
Note: Before elaborating a design, load your library using the library attribute and load your design using the
read_hdl command into the Genus shell.
Parameters
-parameters string
Changes the values of Verilog parameters or VHDL generics that are used within the top level code to the
specified values.
VHDL generics can be specified in the following forms: integer: 3, -10 Verilog bit string: 1'b1, 8'hff,
9'so777 boolean: true, false, 1'b1, 1'b0, 1, 0 string literal: {"hello, world"}
Specify the new values in the same sequence as the parameter definitions appear in the code to ensure
proper substitution during elaboration.
Genus supports pure and sized integer specifications, and specifications of parameters for submodules and
interfaces.
The following example shows a sized integer specification. In this case, 6 is the size (number of bits),
d the format (decimal), and 43 the value.
elaborate -parameters {6'd43}
You can specify a parameter positionally, as an integer in the parameter list, or by name, as a two-
element Tcl list. The first element is the name and the second element is the value. For example, you can
do either:
elaborate -parameters {5 10}
elaborate -parameters {{width 5} {depth 10}}
The following example shows the specification of parameters for submodules or interface instances:
elaborate -parameters {{b2.m 0} {b1.w 7'd111}}
Note: This option does not support complex parameters like unpacked arrays and structures.
-lib_extension extension
Specifies the extension of the Verilog library files.
User-specified extensions overwrite the default extensions.
Default: .v and .V
-lib_path path
Specifies the search path to be used to look for unresolved Verilog module instances.
You can specify a relative path with respect to the working directory (.) or an absolu
~ is currently not supported.
module+
Specifies one or multiple names of either top-level modules o
Synt
iven Leaf Pin(s)              0
Undriven hierarchical Pin(s)
izing for best performance, power
and area
Syntax
  
level
current directory in the design hierarchy is used. If multiple top-level
   
Instructs Genus to perform physical-aware mapping. If not specified, Genus will do logical optimization
get_db invs_enable_common_preserve
man lib_lef_consistency_check_enable
man read_def
man read_def > read_def.txt
man check_floorplan
man check_floorplan > check_floorplan.txt
man analysis_views
man analysis_views > analysis_views.txt
man define_cost_group
man define_cost_group > define_cost_group.txt
man path_group
man path_group > path_group.txt
man report_timing
man report_timing > report_timing.txt
man LNK-004
set_db invs_save_db true
man invs_save_db
man invs_save_db > invs_save_db.txt
man def_move
man def_move > def_move.txt
exit
