#-----------------------------------------------------------
# Defining cost groups (input to clock, clock to output, input to output, and clock to clock)
#-----------------------------------------------------------
#set DESIGN dtmf_recvr_core
set DESIGN [find / -des *]
#### Uncomment to remove already existing costgroups before creating new ones.
## rm [find /design/* -cost_group *]

if {[llength [all::all_seqs]] > 0} {
  define_cost_group -name I2C -design $DESIGN
  define_cost_group -name C2O -design $DESIGN
  path_group -from [all::all_seqs] -to [all::all_outs] -group C2O -name C2O
  path_group -from [all::all_inps]  -to [all::all_seqs] -group I2C -name I2C
}

define_cost_group -name I2O -design $DESIGN
path_group -from [all::all_inps]  -to [all::all_outs] -group I2O -name I2O
