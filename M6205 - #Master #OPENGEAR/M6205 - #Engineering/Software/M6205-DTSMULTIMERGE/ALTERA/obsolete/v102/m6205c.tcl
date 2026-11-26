# Copyright (C) 1991-2010 Altera Corporation
# Your use of Altera Corporation's design tools, logic functions 
# and other software and tools, and its AMPP partner logic 
# functions, and any output files from any of the foregoing 
# (including device programming or simulation files), and any 
# associated documentation or information are expressly subject 
# to the terms and conditions of the Altera Program License 
# Subscription Agreement, Altera MegaCore Function License 
# Agreement, or other applicable license agreement, including, 
# without limitation, that your use is for the sole purpose of 
# programming logic devices manufactured by Altera and sold by 
# Altera or its authorized distributors.  Please refer to the 
# applicable agreement for further details.

# Quartus II: Generate Tcl File for Project
# File: m6205c.tcl
# Generated on: Wed Oct 06 15:34:57 2010

# Load Quartus II Tcl Project package
package require ::quartus::project

set need_to_close_project 0
set make_assignments 1

# Check that the right project is open
if {[is_project_open]} {
	if {[string compare $quartus(project) "m6205c"]} {
		puts "Project m6205c is not open"
		set make_assignments 0
	}
} else {
	# Only open if not already open
	if {[project_exists m6205c]} {
		project_open -revision DSE_best_july26 m6205c
	} else {
		project_new -revision DSE_best_july26 m6205c
	}
	set need_to_close_project 1
}

# Make assignments
if {$make_assignments} {
	set_global_assignment -name FAMILY "Cyclone II"
	set_global_assignment -name DEVICE EP2C35F484C6
	set_global_assignment -name TOP_LEVEL_ENTITY m6205d
	set_global_assignment -name ORIGINAL_QUARTUS_VERSION 9.1
	set_global_assignment -name PROJECT_CREATION_TIME_DATE "12:48:41  JULY 26, 2010"
	set_global_assignment -name LAST_QUARTUS_VERSION "9.1 SP2"
	set_global_assignment -name DEVICE_FILTER_PACKAGE FBGA
	set_global_assignment -name DEVICE_FILTER_PIN_COUNT 484
	set_global_assignment -name DEVICE_FILTER_SPEED_GRADE 6
	set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
	set_global_assignment -name RESERVE_ASDO_AFTER_CONFIGURATION "AS INPUT TRI-STATED"
	set_global_assignment -name CYCLONEII_RESERVE_NCEO_AFTER_CONFIGURATION "USE AS REGULAR IO"
	set_global_assignment -name STRATIX_DEVICE_IO_STANDARD LVCMOS
	set_global_assignment -name ADD_DEFAULT_PINS_TO_SIMULATION_OUTPUT_WAVEFORMS OFF
	set_global_assignment -name VECTOR_INPUT_SOURCE "C:\\Ward-Beck systems\\PRODUCTS\\OPEN GEAR\\M62XX\\M6205\\software\\m6205c\\altera\\v100_5.1\\test.vwf"
	set_global_assignment -name SIMULATION_MODE FUNCTIONAL
	set_global_assignment -name OPTIMIZE_HOLD_TIMING "ALL PATHS"
	set_global_assignment -name OPTIMIZE_MULTI_CORNER_TIMING ON
	set_global_assignment -name FITTER_EFFORT "STANDARD FIT"
	set_global_assignment -name MISC_FILE "H:/OPEN GEAR/M62XX/M6205/Software/M6205CE-400/Altera/v100/m6205c.dpf"
	set_global_assignment -name MISC_FILE "H:/OPEN GEAR/M62XX/M6205/Software/M6205CE-400/Altera/v101/m6205c.dpf"
	set_global_assignment -name VERILOG_INPUT_VERSION SYSTEMVERILOG_2005
	set_global_assignment -name VERILOG_SHOW_LMF_MAPPING_MESSAGES OFF
	set_global_assignment -name MISC_FILE "C:/v102/m6205c.dpf"
	set_global_assignment -name LL_ROOT_REGION ON -section_id "Root Region"
	set_global_assignment -name LL_MEMBER_STATE LOCKED -section_id "Root Region"
	set_global_assignment -name SEARCH_PATH rtl
	set_global_assignment -name FMAX_REQUIREMENT "62.5 MHz" -section_id m6205d|AD1895_SCLK1_O
	set_global_assignment -name FMAX_REQUIREMENT "62.5 MHz" -section_id m6205d|AD1895_SCLK2_O
	set_global_assignment -name FMAX_REQUIREMENT "27 MHz" -section_id m6205d|ICS662_HDCLK
	set_global_assignment -name FMAX_REQUIREMENT "27 MHz" -section_id m6205d|PLL1705_AUDIO_CLOCK
	set_global_assignment -name FMAX_REQUIREMENT "25 MHz" -section_id m6205d|DSP_SPI_CLK
	set_global_assignment -name FMAX_REQUIREMENT "150 MHz" -section_id m6205d|RECEIVER_PCLK
	set_global_assignment -name OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name STRATIXII_OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name CYCLONE_OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name CYCLONEII_OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name STRATIX_OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name MAXII_OPTIMIZATION_TECHNIQUE SPEED
	set_global_assignment -name SYNTH_TIMING_DRIVEN_SYNTHESIS ON
	set_global_assignment -name ADV_NETLIST_OPT_SYNTH_WYSIWYG_REMAP ON
	set_global_assignment -name MUX_RESTRUCTURE OFF
	set_global_assignment -name PHYSICAL_SYNTHESIS_COMBO_LOGIC ON
	set_global_assignment -name PHYSICAL_SYNTHESIS_REGISTER_DUPLICATION ON
	set_global_assignment -name PHYSICAL_SYNTHESIS_REGISTER_RETIMING ON
	set_global_assignment -name ROUTER_TIMING_OPTIMIZATION_LEVEL MAXIMUM
	set_global_assignment -name AUTO_PACKED_REGISTERS_STRATIXII NORMAL
	set_global_assignment -name AUTO_PACKED_REGISTERS_MAXII NORMAL
	set_global_assignment -name AUTO_PACKED_REGISTERS_CYCLONE NORMAL
	set_global_assignment -name AUTO_PACKED_REGISTERS NORMAL
	set_global_assignment -name AUTO_PACKED_REGISTERS_STRATIX NORMAL
	set_global_assignment -name RESERVE_ALL_UNUSED_PINS_NO_OUTPUT_GND "AS INPUT TRI-STATED"
	set_global_assignment -name SEED 4
	set_global_assignment -name MISC_FILE "C:/v102/DSE_best_july26.dpf"
	set_global_assignment -name ENABLE_SIGNALTAP ON
	set_global_assignment -name USE_SIGNALTAP_FILE 3g.stp
	set_global_assignment -name SLD_NODE_CREATOR_ID 110 -section_id DOLBY
	set_global_assignment -name SLD_NODE_ENTITY_NAME sld_signaltap -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_POWER_UP_TRIGGER=0" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STORAGE_QUALIFIER_INVERSION_MASK_LENGTH=0" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ATTRIBUTE_MEM_MODE=OFF" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_FLOW_USE_GENERATED=0" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_BITS=11" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_BUFFER_FULL_STOP=1" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_CURRENT_RESOURCE_WIDTH=1" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL=1" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_IN_ENABLED=0" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ADVANCED_TRIGGER_ENTITY=basic,1," -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL_PIPELINE=1" -section_id DOLBY
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ENABLE_ADVANCED_TRIGGER=0" -section_id DOLBY
	set_global_assignment -name SLD_NODE_CREATOR_ID 110 -section_id RECEIVER
	set_global_assignment -name SLD_NODE_ENTITY_NAME sld_signaltap -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_INFO=805334530" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_POWER_UP_TRIGGER=0" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STORAGE_QUALIFIER_INVERSION_MASK_LENGTH=0" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ATTRIBUTE_MEM_MODE=OFF" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_FLOW_USE_GENERATED=0" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_BITS=11" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_BUFFER_FULL_STOP=1" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_CURRENT_RESOURCE_WIDTH=1" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL=1" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_IN_ENABLED=0" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ADVANCED_TRIGGER_ENTITY=basic,1," -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL_PIPELINE=1" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ENABLE_ADVANCED_TRIGGER=0" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_INFO=805334532" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SEGMENT_SIZE=2048" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SAMPLE_DEPTH=2048" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_DATA_BITS=42" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_BITS=42" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK=0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK_LENGTH=151" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_LOWORD=45310" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_HIWORD=1226" -section_id dolby
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_DATA_BITS=58" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_BITS=58" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK=0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK_LENGTH=196" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SEGMENT_SIZE=256" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_LOWORD=12523" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_HIWORD=54636" -section_id RECEIVER
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SAMPLE_DEPTH=256" -section_id RECEIVER
	set_global_assignment -name VHDL_FILE aud24x5_tdm_original.vhd
	set_global_assignment -name VHDL_FILE group_one_detector_SD.vhd
	set_global_assignment -name VHDL_FILE parity_gen16.vhd
	set_global_assignment -name VHDL_FILE sd_active_groups.vhd
	set_global_assignment -name VHDL_FILE mux_active_groups.vhd
	set_global_assignment -name VHDL_FILE non_audio_detector2.vhd
	set_global_assignment -name VHDL_FILE I2S_par2.vhd
	set_global_assignment -name VHDL_FILE switch4x1.vhd
	set_global_assignment -name QIP_FILE ../v101/rtl.qip
	set_global_assignment -name QIP_FILE rtl/audio_data.qip
	set_global_assignment -name QIP_FILE rtl/serializer_pll.qip
	set_global_assignment -name SIGNALTAP_FILE stp1.stp
	set_global_assignment -name SIGNALTAP_FILE sept3.stp
	set_global_assignment -name SIGNALTAP_FILE sept7.stp
	set_global_assignment -name SIGNALTAP_FILE sept8.stp
	set_global_assignment -name SIGNALTAP_FILE interfaces.stp
	set_global_assignment -name SIGNALTAP_FILE FPGA8.stp
	set_global_assignment -name SIGNALTAP_FILE new_board.stp
	set_global_assignment -name SIGNALTAP_FILE 3g.stp
	set_global_assignment -name SIGNALTAP_FILE cntrl_tdm.stp
	set_location_assignment PIN_C21 -to TP1
	set_location_assignment PIN_D22 -to TP2
	set_location_assignment PIN_G5 -to AD1895_BYPASS_1
	set_location_assignment PIN_F4 -to AD1895_BYPASS_2
	set_location_assignment PIN_D3 -to AD1895_LRCLK1_O
	set_location_assignment PIN_G6 -to AD1895_LRCLK2_O
	set_location_assignment PIN_J6 -to AD1895_LRCLK_IN1
	set_location_assignment PIN_J5 -to AD1895_LRCLK_IN2
	set_location_assignment PIN_E4 -to AD1895_MCLK1_OUT
	set_location_assignment PIN_H4 -to AD1895_MCLK2_OUT
	set_location_assignment PIN_L7 -to AD1895_MCLK1_IN
	set_location_assignment PIN_G3 -to AD1895_MCLK2_IN
	set_location_assignment PIN_D6 -to AD1895_SCLK1_O
	set_location_assignment PIN_D5 -to AD1895_SCLK2_O
	set_location_assignment PIN_E3 -to AD1895_SCLK_IN1
	set_location_assignment PIN_F3 -to AD1895_SCLK_IN2
	set_location_assignment PIN_H6 -to AD1895_SDATA1_O
	set_location_assignment PIN_H5 -to AD1895_SDATA2_O
	set_location_assignment PIN_D4 -to AD1895_SDATA_IN1
	set_location_assignment PIN_H3 -to AD1895_SDATA_IN2
	set_location_assignment PIN_T7 -to AT90_FPGA0
	set_location_assignment PIN_U8 -to AT90_FPGA1
	set_location_assignment PIN_T8 -to AT90_FPGA2
	set_location_assignment PIN_V8 -to AT90_FPGA3
	set_location_assignment PIN_W8 -to AT90_FPGA8
	set_location_assignment PIN_Y7 -to AT90_FPGA9
	set_location_assignment PIN_AB6 -to AT90_FPGA10
	set_location_assignment PIN_AB7 -to AT90_FPGA11
	set_location_assignment PIN_AA6 -to AT90_FPGA12
	set_location_assignment PIN_AA5 -to CAN_DRV_RX
	set_location_assignment PIN_AB5 -to CAN_DRV_TX
	set_location_assignment PIN_Y5 -to CAN_DRV_TX_EN_N
	set_location_assignment PIN_U10 -to CBL_EQ_BYPASS
	set_location_assignment PIN_T11 -to CBL_EQ_CD_N
	set_location_assignment PIN_R11 -to CBL_EQ_MUTE
	set_location_assignment PIN_M5 -to CS8416_AES1
	set_location_assignment PIN_M6 -to CS8416_AES2
	set_location_assignment PIN_M7 -to CS8416_AES_2
	set_location_assignment PIN_T3 -to CS8416_CLK1
	set_location_assignment PIN_R4 -to CS8416_CLK2
	set_location_assignment PIN_N5 -to CS8416_IN1
	set_location_assignment PIN_N6 -to CS8416_IN2
	set_location_assignment PIN_P3 -to CS8416_OUT1
	set_location_assignment PIN_P5 -to CS8416_OUT2
	set_location_assignment PIN_M2 -to CS8416_RMCLK1
	set_location_assignment PIN_M8 -to CS8416_SEL1
	set_location_assignment PIN_R6 -to CS8416_SEL2
	set_location_assignment PIN_AA14 -to DOLBY_ACS
	set_location_assignment PIN_W16 -to DOLBY_DABC
	set_location_assignment PIN_R15 -to DOLBY_DADA
	set_location_assignment PIN_T16 -to DOLBY_DADB
	set_location_assignment PIN_W15 -to DOLBY_DADC
	set_location_assignment PIN_W14 -to DOLBY_DADD
	set_location_assignment PIN_V14 -to DOLBY_DADM
	set_location_assignment PIN_Y14 -to DOLBY_DAFS
	set_location_assignment PIN_AB15 -to DOLBY_DLM0
	set_location_assignment PIN_AA15 -to DOLBY_DLM1
	set_location_assignment PIN_AB16 -to DOLBY_DLM2
	set_location_assignment PIN_U13 -to DOLBY_EABC
	set_location_assignment PIN_U15 -to DOLBY_EAD
	set_location_assignment PIN_U14 -to DOLBY_EAFS
	set_location_assignment PIN_AB19 -to DOLBY_ERR
	set_location_assignment PIN_V15 -to DOLBY_MAP0
	set_location_assignment PIN_Y13 -to DOLBY_MAP1
	set_location_assignment PIN_AB18 -to DOLBY_META_IN
	set_location_assignment PIN_AA18 -to DOLBY_MSBC
	set_location_assignment PIN_Y16 -to DOLBY_MSD
	set_location_assignment PIN_Y17 -to DOLBY_MSFS
	set_location_assignment PIN_AB14 -to DOLBY_PDN
	set_location_assignment PIN_AA17 -to DOLBY_PGP
	set_location_assignment PIN_AA16 -to DOLBY_PLE
	set_location_assignment PIN_AB17 -to DOLBY_PLS
	set_location_assignment PIN_AB12 -to DOLBY_PME
	set_location_assignment PIN_AA12 -to DOLBY_PRG0
	set_location_assignment PIN_AB13 -to DOLBY_PRG1
	set_location_assignment PIN_AA13 -to DOLBY_PRG2
	set_location_assignment PIN_R16 -to DOLBY_RESET
	set_location_assignment PIN_AA19 -to DOLBY_SYNC
	set_location_assignment PIN_U2 -to DSP_DAI_P1
	set_location_assignment PIN_T1 -to DSP_DAI_P2
	set_location_assignment PIN_T2 -to DSP_DAI_P3
	set_location_assignment PIN_P1 -to DSP_DAI_P4
	set_location_assignment PIN_Y2 -to DSP_DAI_P8
	set_location_assignment PIN_N2 -to DSP_DAI_P9
	set_location_assignment PIN_Y1 -to DSP_DAI_P10
	set_location_assignment PIN_W3 -to DSP_DAI_P11
	set_location_assignment PIN_V2 -to DSP_DAI_P17
	set_location_assignment PIN_V1 -to DSP_DAI_P18
	set_location_assignment PIN_W5 -to DSP_FLAG0
	set_location_assignment PIN_V4 -to DSP_SPI_CLK
	set_location_assignment PIN_K22 -to FPGA_AES_OUT1
	set_location_assignment PIN_J21 -to FPGA_AES_OUT2
	set_location_assignment PIN_J22 -to FPGA_AES_OUT3
	set_location_assignment PIN_J20 -to FPGA_AES_OUT4
	set_location_assignment PIN_G21 -to FPGA_AES_OUT5
	set_location_assignment PIN_F20 -to FPGA_AES_OUT6
	set_location_assignment PIN_E20 -to FPGA_AES_OUT7
	set_location_assignment PIN_G20 -to FPGA_AES_OUT8
	set_location_assignment PIN_D19 -to FPGA_GPIO1_AUX_N
	set_location_assignment PIN_D20 -to FPGA_GPIO1_AUX_P
	set_location_assignment PIN_H18 -to FPGA_GPIO1_N
	set_location_assignment PIN_H17 -to FPGA_GPIO1_P
	set_location_assignment PIN_E21 -to FPGA_GPIO2_AUX_N
	set_location_assignment PIN_E22 -to FPGA_GPIO2_AUX_P
	set_location_assignment PIN_J17 -to FPGA_GPIO2_N
	set_location_assignment PIN_H16 -to FPGA_GPIO2_P
	set_location_assignment PIN_C2 -to LED0
	set_location_assignment PIN_C1 -to LED1
	set_location_assignment PIN_D2 -to LED2
	set_location_assignment PIN_D1 -to LED3
	set_location_assignment PIN_E2 -to LED4
	set_location_assignment PIN_E1 -to LED5
	set_location_assignment PIN_F2 -to LED6
	set_location_assignment PIN_F1 -to LED7
	set_location_assignment PIN_G2 -to LED8
	set_location_assignment PIN_G1 -to LED9
	set_location_assignment PIN_H2 -to LED10
	set_location_assignment PIN_H1 -to LED11
	set_location_assignment PIN_G17 -to FPGA_LED_1
	set_location_assignment PIN_L19 -to FPGA_LED_CLK
	set_location_assignment PIN_L17 -to FPGA_LED_DATA
	set_location_assignment PIN_AA8 -to FPGA_OUT1_RX
	set_location_assignment PIN_AA9 -to FPGA_OUT2_RX
	set_location_assignment PIN_AB8 -to FPGA_OUT3_RX
	set_location_assignment PIN_AB9 -to FPGA_OUT4_RX
	set_location_assignment PIN_Y6 -to FPGA_RESET_N
	set_location_assignment PIN_L2 -to ICS662_HDCLK
	set_location_assignment PIN_U4 -to ICS662_REF_IN
	set_location_assignment PIN_J2 -to ICS662_SEL0
	set_location_assignment PIN_J3 -to ICS662_SEL1
	set_location_assignment PIN_J4 -to ICS662_SEL2
	set_location_assignment PIN_J1 -to ICS662_SEL3
	set_location_assignment PIN_K21 -to META
	set_location_assignment PIN_K20 -to META_AUX
	set_location_assignment PIN_W12 -to PLL1705_AUDIO_CLOCK
	set_location_assignment PIN_AB20 -to PLL1705_XT1
	set_location_assignment PIN_B16 -to RECEIVER_20BIT_10BIT
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_20BIT_10BIT
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_ACLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AMCLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AOUT_1_2
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AOUT_3_4
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AOUT_5_6
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AOUT_7_8
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_AUDIO_EN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_CS_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[19]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[18]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[17]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[16]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[15]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[14]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[13]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[12]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[11]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[10]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[9]
	set_location_assignment PIN_B12 -to RECEIVER_ACLK
	set_location_assignment PIN_D12 -to RECEIVER_AMCLK
	set_location_assignment PIN_A8 -to RECEIVER_AOUT_1_2
	set_location_assignment PIN_A9 -to RECEIVER_AOUT_3_4
	set_location_assignment PIN_B7 -to RECEIVER_AOUT_5_6
	set_location_assignment PIN_A11 -to RECEIVER_AOUT_7_8
	set_location_assignment PIN_B11 -to RECEIVER_AUDIO_EN
	set_location_assignment PIN_B15 -to RECEIVER_CS_N
	set_location_assignment PIN_F10 -to RECEIVER_DOUT[19]
	set_location_assignment PIN_C9 -to RECEIVER_DOUT[18]
	set_location_assignment PIN_D7 -to RECEIVER_DOUT[17]
	set_location_assignment PIN_E8 -to RECEIVER_DOUT[16]
	set_location_assignment PIN_E9 -to RECEIVER_DOUT[15]
	set_location_assignment PIN_H14 -to RECEIVER_DOUT[14]
	set_location_assignment PIN_F11 -to RECEIVER_DOUT[13]
	set_location_assignment PIN_D8 -to RECEIVER_DOUT[12]
	set_location_assignment PIN_D11 -to RECEIVER_DOUT[11]
	set_location_assignment PIN_A20 -to RECEIVER_DOUT[10]
	set_location_assignment PIN_B20 -to RECEIVER_DOUT[9]
	set_location_assignment PIN_A19 -to RECEIVER_DOUT[8]
	set_location_assignment PIN_C17 -to RECEIVER_DOUT[7]
	set_location_assignment PIN_C18 -to RECEIVER_DOUT[6]
	set_location_assignment PIN_D14 -to RECEIVER_DOUT[5]
	set_location_assignment PIN_C16 -to RECEIVER_DOUT[4]
	set_location_assignment PIN_B8 -to RECEIVER_DOUT[3]
	set_location_assignment PIN_C13 -to RECEIVER_DOUT[2]
	set_location_assignment PIN_C14 -to RECEIVER_DOUT[1]
	set_location_assignment PIN_C10 -to RECEIVER_DOUT[0]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[8]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[7]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[6]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[5]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[4]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[3]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[2]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[1]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DOUT[0]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_DVB_ASI
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_IPROC_EN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_RC_BYP_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SCLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SDIN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SDOUT_TDO
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SDO_EN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SMTPE_BYPASS
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STANDBY
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[5]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[4]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[3]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[2]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[1]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_STAT[0]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_SW_EN
	set_location_assignment PIN_B17 -to RECEIVER_DVB_ASI
	set_location_assignment PIN_A16 -to RECEIVER_IPROC_EN
	set_location_assignment PIN_A13 -to RECEIVER_RC_BYP_N
	set_location_assignment PIN_A17 -to RECEIVER_SCLK
	set_location_assignment PIN_B18 -to RECEIVER_SDIN
	set_location_assignment PIN_A14 -to RECEIVER_SDOUT_TDO
	set_location_assignment PIN_B10 -to RECEIVER_SDO_EN
	set_location_assignment PIN_A15 -to RECEIVER_SMTPE_BYPASS
	set_location_assignment PIN_B9 -to RECEIVER_STANDBY
	set_location_assignment PIN_E11 -to RECEIVER_STAT[5]
	set_location_assignment PIN_J14 -to RECEIVER_STAT[4]
	set_location_assignment PIN_C7 -to RECEIVER_STAT[3]
	set_location_assignment PIN_H11 -to RECEIVER_STAT[2]
	set_location_assignment PIN_E7 -to RECEIVER_STAT[1]
	set_location_assignment PIN_G11 -to RECEIVER_STAT[0]
	set_location_assignment PIN_A18 -to RECEIVER_SW_EN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_TIM_861
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_WCLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_20BIT_10BIT
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_ANC_BLANK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_CS_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DETECT_TRS
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[19]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[18]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[17]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[16]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[15]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[14]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[13]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[12]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[11]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[10]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[9]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[8]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[7]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[6]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[5]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[4]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[3]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[2]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[1]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DIN[0]
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_DVB_ASI
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_F
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_H
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_IOPROC
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_LOCKED
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_PCLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SCLK
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SDIN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SDOUT
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SDO_EN
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SEL0
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SEL1
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_SMPTE_BYPASS_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_STANDBY
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_TIM_861
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_V
	set_location_assignment PIN_B14 -to RECEIVER_TIM_861
	set_location_assignment PIN_B13 -to RECEIVER_WCLK
	set_location_assignment PIN_R18 -to SERIALIZER_20BIT_10BIT
	set_location_assignment PIN_T21 -to SERIALIZER_ANC_BLANK
	set_location_assignment PIN_W20 -to SERIALIZER_CS_N
	set_location_assignment PIN_P21 -to SERIALIZER_DETECT_TRS
	set_location_assignment PIN_P17 -to SERIALIZER_DIN[19]
	set_location_assignment PIN_N15 -to SERIALIZER_DIN[18]
	set_location_assignment PIN_N22 -to SERIALIZER_DIN[17]
	set_location_assignment PIN_N21 -to SERIALIZER_DIN[16]
	set_location_assignment PIN_P22 -to SERIALIZER_DIN[15]
	set_location_assignment PIN_R17 -to SERIALIZER_DIN[14]
	set_location_assignment PIN_R22 -to SERIALIZER_DIN[13]
	set_location_assignment PIN_U22 -to SERIALIZER_DIN[12]
	set_location_assignment PIN_T22 -to SERIALIZER_DIN[11]
	set_location_assignment PIN_T18 -to SERIALIZER_DIN[10]
	set_location_assignment PIN_U18 -to SERIALIZER_DIN[9]
	set_location_assignment PIN_V22 -to SERIALIZER_DIN[8]
	set_location_assignment PIN_V19 -to SERIALIZER_DIN[7]
	set_location_assignment PIN_W22 -to SERIALIZER_DIN[6]
	set_location_assignment PIN_W21 -to SERIALIZER_DIN[5]
	set_location_assignment PIN_Y21 -to SERIALIZER_DIN[4]
	set_location_assignment PIN_W18 -to SERIALIZER_DIN[3]
	set_location_assignment PIN_Y20 -to SERIALIZER_DIN[2]
	set_location_assignment PIN_Y19 -to SERIALIZER_DIN[1]
	set_location_assignment PIN_Y18 -to SERIALIZER_DIN[0]
	set_location_assignment PIN_P15 -to SERIALIZER_DVB_ASI
	set_location_assignment PIN_M16 -to SERIALIZER_F
	set_location_assignment PIN_M18 -to SERIALIZER_H
	set_location_assignment PIN_U20 -to SERIALIZER_IOPROC
	set_location_assignment PIN_U21 -to SERIALIZER_LOCKED
	set_location_assignment PIN_V20 -to SERIALIZER_SCLK
	set_location_assignment PIN_U19 -to SERIALIZER_SDIN
	set_location_assignment PIN_Y22 -to SERIALIZER_SDOUT
	set_location_assignment PIN_P18 -to SERIALIZER_SDO_EN
	set_location_assignment PIN_P20 -to SERIALIZER_SEL0
	set_location_assignment PIN_R20 -to SERIALIZER_SEL1
	set_location_assignment PIN_M15 -to SERIALIZER_SMPTE_BYPASS_N
	set_location_assignment PIN_P19 -to SERIALIZER_STANDBY
	set_location_assignment PIN_R21 -to SERIALIZER_TIM_861
	set_location_assignment PIN_M19 -to SERIALIZER_V
	set_location_assignment PIN_AB3 -to VCO_DN1
	set_location_assignment PIN_AA4 -to VCO_DN2
	set_location_assignment PIN_U11 -to VCO_OUT1
	set_location_assignment PIN_U12 -to VCO_OUT2
	set_location_assignment PIN_AA3 -to VCO_UP1
	set_location_assignment PIN_AB4 -to VCO_UP2
	set_location_assignment PIN_M22 -to SERIALIZER_PCLK
	set_location_assignment PIN_U3 -to CS8416_GPIO_1
	set_location_assignment PIN_P4 -to CS8416_GPIO_2
	set_location_assignment PIN_M1 -to CS8416_RMCLK2
	set_location_assignment PIN_L18 -to FPGA_LED_ST
	set_location_assignment PIN_V21 -to SERIALIZER_RESET_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_RESET_N
	set_instance_assignment -name CLOCK_SETTINGS m6205d|AD1895_SCLK1_O -to AD1895_SCLK1_O
	set_instance_assignment -name CLOCK_SETTINGS m6205d|AD1895_SCLK2_O -to AD1895_SCLK2_O
	set_instance_assignment -name CLOCK_SETTINGS m6205d|ICS662_HDCLK -to ICS662_HDCLK
	set_instance_assignment -name CLOCK_SETTINGS m6205d|PLL1705_AUDIO_CLOCK -to PLL1705_AUDIO_CLOCK
	set_instance_assignment -name CLOCK_SETTINGS m6205d|DSP_SPI_CLK -to DSP_SPI_CLK
	set_instance_assignment -name CUT ON -from AD1895_SCLK2_O -to AD1895_SCLK1_O
	set_instance_assignment -name CUT ON -from ICS662_HDCLK -to AD1895_SCLK1_O
	set_instance_assignment -name CUT ON -from PLL1705_AUDIO_CLOCK -to AD1895_SCLK1_O
	set_instance_assignment -name CUT ON -from DSP_SPI_CLK -to AD1895_SCLK1_O
	set_instance_assignment -name CUT ON -from AD1895_SCLK1_O -to AD1895_SCLK2_O
	set_instance_assignment -name CUT ON -from ICS662_HDCLK -to AD1895_SCLK2_O
	set_instance_assignment -name CUT ON -from PLL1705_AUDIO_CLOCK -to AD1895_SCLK2_O
	set_instance_assignment -name CUT ON -from DSP_SPI_CLK -to AD1895_SCLK2_O
	set_instance_assignment -name CUT ON -from AD1895_SCLK1_O -to ICS662_HDCLK
	set_instance_assignment -name CUT ON -from AD1895_SCLK2_O -to ICS662_HDCLK
	set_instance_assignment -name CUT ON -from PLL1705_AUDIO_CLOCK -to ICS662_HDCLK
	set_instance_assignment -name CUT ON -from DSP_SPI_CLK -to ICS662_HDCLK
	set_instance_assignment -name CUT ON -from AD1895_SCLK1_O -to PLL1705_AUDIO_CLOCK
	set_instance_assignment -name CUT ON -from AD1895_SCLK2_O -to PLL1705_AUDIO_CLOCK
	set_instance_assignment -name CUT ON -from ICS662_HDCLK -to PLL1705_AUDIO_CLOCK
	set_instance_assignment -name CUT ON -from DSP_SPI_CLK -to PLL1705_AUDIO_CLOCK
	set_instance_assignment -name CUT ON -from AD1895_SCLK1_O -to DSP_SPI_CLK
	set_instance_assignment -name CUT ON -from AD1895_SCLK2_O -to DSP_SPI_CLK
	set_instance_assignment -name CUT ON -from ICS662_HDCLK -to DSP_SPI_CLK
	set_instance_assignment -name CUT ON -from PLL1705_AUDIO_CLOCK -to DSP_SPI_CLK
	set_location_assignment PIN_C22 -to TP3
	set_location_assignment PIN_C20 -to TP4
	set_location_assignment PIN_C19 -to TP5
	set_location_assignment PIN_E18 -to TP6
	set_location_assignment PIN_E19 -to TP7
	set_location_assignment PIN_A12 -to RECEIVER_PCLK_PLL
	set_location_assignment PIN_B19 -to RECEIVER_RESET_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_PCLK_PLL
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_RESET_N
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[0] -to RECEIVER_ACLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[1] -to RECEIVER_AMCLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[2] -to RECEIVER_AOUT_1_2 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[0] -to RECEIVER_ACLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[1] -to RECEIVER_AMCLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[2] -to RECEIVER_AOUT_1_2 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_clk -to "i2sx4_aes:i2sx4_aes_inst|mclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[0] -to DOLBY_DABC -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[1] -to DOLBY_DADA -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[2] -to DOLBY_DAFS -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[0] -to DOLBY_DABC -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[1] -to DOLBY_DADA -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[2] -to DOLBY_DAFS -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_clk -to "serializer_pll:serializer_pll_inst|c0" -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[3] -to DOLBY_EABC -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[4] -to DOLBY_EAD -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[5] -to DOLBY_EAFS -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[6] -to DOLBY_ERR -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[7] -to RECEIVER_ACLK -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[8] -to RECEIVER_AOUT_1_2 -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[9] -to RECEIVER_WCLK -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[10] -to "i2sx4_aes:i2sx4_aes_inst|aes1" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[11] -to "i2sx4_aes:i2sx4_aes_inst|i2s1" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[12] -to "i2sx4_aes:i2sx4_aes_inst|lrclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[13] -to "i2sx4_aes:i2sx4_aes_inst|sclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[14] -to "ingress:ingress_inst|data1x[0]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[15] -to "ingress:ingress_inst|data1x[10]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[16] -to "ingress:ingress_inst|data1x[11]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[17] -to "ingress:ingress_inst|data1x[12]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[18] -to "ingress:ingress_inst|data1x[13]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[19] -to "ingress:ingress_inst|data1x[14]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[20] -to "ingress:ingress_inst|data1x[15]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[21] -to "ingress:ingress_inst|data1x[16]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[22] -to "ingress:ingress_inst|data1x[17]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[23] -to "ingress:ingress_inst|data1x[18]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[24] -to "ingress:ingress_inst|data1x[19]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[25] -to "ingress:ingress_inst|data1x[1]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[26] -to "ingress:ingress_inst|data1x[20]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[27] -to "ingress:ingress_inst|data1x[21]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[28] -to "ingress:ingress_inst|data1x[22]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[29] -to "ingress:ingress_inst|data1x[23]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[30] -to "ingress:ingress_inst|data1x[2]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[31] -to "ingress:ingress_inst|data1x[3]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[32] -to "ingress:ingress_inst|data1x[4]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[33] -to "ingress:ingress_inst|data1x[5]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[34] -to "ingress:ingress_inst|data1x[6]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[35] -to "ingress:ingress_inst|data1x[7]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[36] -to "ingress:ingress_inst|data1x[8]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[37] -to "ingress:ingress_inst|data1x[9]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[38] -to "par_ser_lj:dolby_decoder1|lrclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[39] -to "par_ser_lj:dolby_decoder1|lrclk_out" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[40] -to "par_ser_lj:dolby_decoder1|sclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[41] -to "par_ser_lj:dolby_decoder1|sclk_out" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[3] -to DOLBY_EABC -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[4] -to DOLBY_EAD -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[5] -to DOLBY_EAFS -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[6] -to DOLBY_ERR -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[7] -to RECEIVER_ACLK -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[8] -to RECEIVER_AOUT_1_2 -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[9] -to RECEIVER_WCLK -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[10] -to "i2sx4_aes:i2sx4_aes_inst|aes1" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[11] -to "i2sx4_aes:i2sx4_aes_inst|i2s1" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[12] -to "i2sx4_aes:i2sx4_aes_inst|lrclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[13] -to "i2sx4_aes:i2sx4_aes_inst|sclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[14] -to "ingress:ingress_inst|data1x[0]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[15] -to "ingress:ingress_inst|data1x[10]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[16] -to "ingress:ingress_inst|data1x[11]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[17] -to "ingress:ingress_inst|data1x[12]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[18] -to "ingress:ingress_inst|data1x[13]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[19] -to "ingress:ingress_inst|data1x[14]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[20] -to "ingress:ingress_inst|data1x[15]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[21] -to "ingress:ingress_inst|data1x[16]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[22] -to "ingress:ingress_inst|data1x[17]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[23] -to "ingress:ingress_inst|data1x[18]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[24] -to "ingress:ingress_inst|data1x[19]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[25] -to "ingress:ingress_inst|data1x[1]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[26] -to "ingress:ingress_inst|data1x[20]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[27] -to "ingress:ingress_inst|data1x[21]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[28] -to "ingress:ingress_inst|data1x[22]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[29] -to "ingress:ingress_inst|data1x[23]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[30] -to "ingress:ingress_inst|data1x[2]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[31] -to "ingress:ingress_inst|data1x[3]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[32] -to "ingress:ingress_inst|data1x[4]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[33] -to "ingress:ingress_inst|data1x[5]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[34] -to "ingress:ingress_inst|data1x[6]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[35] -to "ingress:ingress_inst|data1x[7]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[36] -to "ingress:ingress_inst|data1x[8]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[37] -to "ingress:ingress_inst|data1x[9]" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[38] -to "par_ser_lj:dolby_decoder1|lrclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[39] -to "par_ser_lj:dolby_decoder1|lrclk_out" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[40] -to "par_ser_lj:dolby_decoder1|sclk" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[41] -to "par_ser_lj:dolby_decoder1|sclk_out" -section_id dolby
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[3] -to RECEIVER_AOUT_3_4 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[4] -to RECEIVER_AOUT_5_6 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[5] -to RECEIVER_AOUT_7_8 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[6] -to RECEIVER_AUDIO_EN -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[7] -to RECEIVER_DOUT[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[8] -to RECEIVER_DOUT[10] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[9] -to RECEIVER_DOUT[11] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[10] -to RECEIVER_DOUT[12] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[11] -to RECEIVER_DOUT[13] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[12] -to RECEIVER_DOUT[14] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[13] -to RECEIVER_DOUT[15] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[14] -to RECEIVER_DOUT[16] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[15] -to RECEIVER_DOUT[17] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[16] -to RECEIVER_DOUT[18] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[17] -to RECEIVER_DOUT[19] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[18] -to RECEIVER_DOUT[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[19] -to RECEIVER_DOUT[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[20] -to RECEIVER_DOUT[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[21] -to RECEIVER_DOUT[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[22] -to RECEIVER_DOUT[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[23] -to RECEIVER_DOUT[6] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[24] -to RECEIVER_DOUT[7] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[25] -to RECEIVER_DOUT[8] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[26] -to RECEIVER_DOUT[9] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[27] -to RECEIVER_STAT[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[28] -to RECEIVER_STAT[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[29] -to RECEIVER_STAT[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[30] -to RECEIVER_STAT[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[31] -to RECEIVER_STAT[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[32] -to RECEIVER_STAT[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[33] -to RECEIVER_WCLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[34] -to SERIALIZER_DIN[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[35] -to SERIALIZER_DIN[10] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[36] -to SERIALIZER_DIN[11] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[37] -to SERIALIZER_DIN[12] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[38] -to SERIALIZER_DIN[13] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[39] -to SERIALIZER_DIN[14] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[40] -to SERIALIZER_DIN[15] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[41] -to SERIALIZER_DIN[16] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[42] -to SERIALIZER_DIN[17] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[43] -to SERIALIZER_DIN[18] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[44] -to SERIALIZER_DIN[19] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[45] -to SERIALIZER_DIN[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[46] -to SERIALIZER_DIN[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[47] -to SERIALIZER_DIN[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[48] -to SERIALIZER_DIN[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[49] -to SERIALIZER_DIN[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[50] -to SERIALIZER_DIN[6] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[51] -to SERIALIZER_DIN[7] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[52] -to SERIALIZER_DIN[8] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[53] -to SERIALIZER_DIN[9] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[54] -to SERIALIZER_DVB_ASI -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[55] -to SERIALIZER_F -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[56] -to SERIALIZER_H -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[57] -to SERIALIZER_V -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[3] -to RECEIVER_AOUT_3_4 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[4] -to RECEIVER_AOUT_5_6 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[5] -to RECEIVER_AOUT_7_8 -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[6] -to RECEIVER_AUDIO_EN -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[7] -to RECEIVER_DOUT[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[8] -to RECEIVER_DOUT[10] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[9] -to RECEIVER_DOUT[11] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[10] -to RECEIVER_DOUT[12] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[11] -to RECEIVER_DOUT[13] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[12] -to RECEIVER_DOUT[14] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[13] -to RECEIVER_DOUT[15] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[14] -to RECEIVER_DOUT[16] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[15] -to RECEIVER_DOUT[17] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[16] -to RECEIVER_DOUT[18] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[17] -to RECEIVER_DOUT[19] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[18] -to RECEIVER_DOUT[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[19] -to RECEIVER_DOUT[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[20] -to RECEIVER_DOUT[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[21] -to RECEIVER_DOUT[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[22] -to RECEIVER_DOUT[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[23] -to RECEIVER_DOUT[6] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[24] -to RECEIVER_DOUT[7] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[25] -to RECEIVER_DOUT[8] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[26] -to RECEIVER_DOUT[9] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[27] -to RECEIVER_STAT[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[28] -to RECEIVER_STAT[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[29] -to RECEIVER_STAT[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[30] -to RECEIVER_STAT[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[31] -to RECEIVER_STAT[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[32] -to RECEIVER_STAT[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[33] -to RECEIVER_WCLK -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[34] -to SERIALIZER_DIN[0] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[35] -to SERIALIZER_DIN[10] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[36] -to SERIALIZER_DIN[11] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[37] -to SERIALIZER_DIN[12] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[38] -to SERIALIZER_DIN[13] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[39] -to SERIALIZER_DIN[14] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[40] -to SERIALIZER_DIN[15] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[41] -to SERIALIZER_DIN[16] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[42] -to SERIALIZER_DIN[17] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[43] -to SERIALIZER_DIN[18] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[44] -to SERIALIZER_DIN[19] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[45] -to SERIALIZER_DIN[1] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[46] -to SERIALIZER_DIN[2] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[47] -to SERIALIZER_DIN[3] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[48] -to SERIALIZER_DIN[4] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[49] -to SERIALIZER_DIN[5] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[50] -to SERIALIZER_DIN[6] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[51] -to SERIALIZER_DIN[7] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[52] -to SERIALIZER_DIN[8] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[53] -to SERIALIZER_DIN[9] -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[54] -to SERIALIZER_DVB_ASI -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[55] -to SERIALIZER_F -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[56] -to SERIALIZER_H -section_id RECEIVER
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[57] -to SERIALIZER_V -section_id RECEIVER

	# Commit assignments
	export_assignments

	# Close project
	if {$need_to_close_project} {
		project_close
	}
}
