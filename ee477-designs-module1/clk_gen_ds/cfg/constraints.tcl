# constraints.tcl
#
# This file is where design timing constraints are defined for Genus and Innovus.
# There are multiple files in toplevels/common that define helper
# functions for setting up complex timing constraints and block constraints
# for components such ass bsg_comm_link, bsg_tag and bsg_clk_gen.
#

# TODO: add constraints here!

# Defining clock period for clock generator's output using Q0.1
create_clock -name clk_gen_out -period 5 [get_pins CG/clk_o]
# create_clock -name clk_gen_out -period 5 [get_pins DS/CG/clk_o] // Downsample clock

# Clock uncertainty set to 10% relative to clock period 5 ns
# set_clock_uncertainty 0.10 [get_clocks clk_gen_out]

# Adding input and output delay constraints for the downsampler
# 0 for clock hold checks
# set_input_delay 0 -min -clock [get_clocks clk_gen_out] -port [all_inputs]
# set_output_delay 0 -min -clock [get_clocks clk_gen_out] -port [remove_from_collection [all_outputs [get_ports clk_o]]]

# Setting max input and output delays for clock setup at half periods (5 ns/2 = 2.5 ns)
# set_input_delay 2.5 -max -clock [get_clocks clk_gen_out] -port [all_inputs]
# set_output_delay 2.5 -max -clock [get_clocks clk_gen_out] -port [remove_from_collection [all_outputs [get_ports clk_o]]]


# Disable timing analysis from source/input (B) to output (Y) and resets path analysis
# set_disable_timing -from B -to Y DS/CG/reset

