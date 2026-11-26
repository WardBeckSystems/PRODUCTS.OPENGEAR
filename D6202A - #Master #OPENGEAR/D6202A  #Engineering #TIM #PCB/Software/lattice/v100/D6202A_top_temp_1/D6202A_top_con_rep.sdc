###################################################################################
# Mentor Graphics Corporation
#
###################################################################################

#################
# Attributes
#################

##################
# Clocks
##################
create_clock  -domain Design_Clock -name Design_Clock -period 2.500000 -waveform { 0.000000 1.250000 } -design rtl 

##################
# Input delays
##################
set_input_delay 0.000 -clock Design_Clock -add_delay  -design rtl  {U5_LRCLK U5_MCLK U5_SCLK}

###################
# Output delays
###################
set_output_delay 0.000 -clock Design_Clock -add_delay  -design rtl  {out_clk}

