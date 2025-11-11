#-----------------------------------------------------------
# Defining cost groups (input to clock, clock to output, input to output, and clock to clock)
#-----------------------------------------------------------
set DESIGN tdsp_core
#### Uncomment to remove already existing costgroups before creating new ones.
## delete_obj [get_db cost_groups]

if {[llength [all_registers]] > 0} {
  define_cost_group -name I2C -design $DESIGN
  define_cost_group -name C2O -design $DESIGN
  define_cost_group -name C2C -design $DESIGN
  path_group -from [all_registers] -to [all_registers] -group C2C -name C2C
  path_group -from [all_registers] -to [all_outputs] -group C2O -name C2O
  path_group -from [all_inputs]  -to [all_registers] -group I2C -name I2C
}

define_cost_group -name I2O -design $DESIGN
path_group -from [all_inputs]  -to [all_outputs] -group I2O -name I2O
