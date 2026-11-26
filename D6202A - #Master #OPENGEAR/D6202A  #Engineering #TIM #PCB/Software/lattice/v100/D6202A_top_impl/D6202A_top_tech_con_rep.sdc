###################################################################################
# Mentor Graphics Corporation
#
###################################################################################

#################
# Attributes
#################
set_attribute -name PICSPEC -value "LFXP3C" -type string /work/D6202A_top/a -design gatelevel 
set_attribute -name PICSPEED -value "5" -type string /work/D6202A_top/a -design gatelevel 


##################
# Clocks
##################
create_clock  -domain Design_Clock -name Design_Clock -period 2.500000 -waveform { 0.000000 1.250000 } -design gatelevel 

##################
# Input delays
##################
set_input_delay 0.000 -clock Design_Clock -add_delay  -design gatelevel  {U5_LRCLK U5_MCLK U5_SCLK}

###################
# Output delays
###################
set_output_delay 0.000 -clock Design_Clock -add_delay  -design gatelevel  {out_clk}

