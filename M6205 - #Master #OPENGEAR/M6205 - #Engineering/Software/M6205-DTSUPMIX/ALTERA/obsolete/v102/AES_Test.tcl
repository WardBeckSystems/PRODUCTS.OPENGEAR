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
# File: AES_Test.tcl
# Generated on: Fri Dec 03 17:06:45 2010

# Load Quartus II Tcl Project package
package require ::quartus::project

set need_to_close_project 0
set make_assignments 1

# Check that the right project is open
if {[is_project_open]} {
	if {[string compare $quartus(project) "AES_Test"]} {
		puts "Project AES_Test is not open"
		set make_assignments 0
	}
} else {
	# Only open if not already open
	if {[project_exists AES_Test]} {
		project_open -revision AES_Test AES_Test
	} else {
		project_new -revision AES_Test AES_Test
	}
	set need_to_close_project 1
}

# Make assignments
if {$make_assignments} {
	set_global_assignment -name INCREMENTAL_COMPILATION OFF
	set_global_assignment -name FAMILY "Cyclone II"
	set_global_assignment -name DEVICE EP2C35F484C6
	set_global_assignment -name DEVICE_FILTER_PACKAGE FBGA
	set_global_assignment -name DEVICE_FILTER_PIN_COUNT 484
	set_global_assignment -name DEVICE_FILTER_SPEED_GRADE 6
	set_global_assignment -name VERILOG_FILE rtl/AES_Test.v
	set_global_assignment -name MIN_CORE_JUNCTION_TEMP 0
	set_global_assignment -name MAX_CORE_JUNCTION_TEMP 85
	set_global_assignment -name VERILOG_INPUT_VERSION SYSTEMVERILOG_2005
	set_global_assignment -name VERILOG_SHOW_LMF_MAPPING_MESSAGES OFF
	set_global_assignment -name SIGNALTAP_FILE stp1.stp
	set_global_assignment -name ENABLE_SIGNALTAP ON
	set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
	set_global_assignment -name RESERVE_ASDO_AFTER_CONFIGURATION "AS INPUT TRI-STATED"
	set_global_assignment -name CYCLONEII_RESERVE_NCEO_AFTER_CONFIGURATION "USE AS REGULAR IO"
	set_global_assignment -name STRATIX_DEVICE_IO_STANDARD LVCMOS
	set_global_assignment -name ADD_DEFAULT_PINS_TO_SIMULATION_OUTPUT_WAVEFORMS OFF
	set_global_assignment -name RESERVE_ALL_UNUSED_PINS_NO_OUTPUT_GND "AS INPUT TRI-STATED"
	set_global_assignment -name PARTITION_NETLIST_TYPE POST_FIT -section_id Top
	set_global_assignment -name PARTITION_COLOR 16764057 -section_id Top
	set_global_assignment -name LL_ROOT_REGION ON -section_id "Root Region"
	set_global_assignment -name LL_MEMBER_STATE LOCKED -section_id "Root Region"
	set_global_assignment -name PARTITION_FITTER_PRESERVATION_LEVEL PLACEMENT_AND_ROUTING -section_id Top
	set_global_assignment -name SEARCH_PATH rtl/test
	set_global_assignment -name SEARCH_PATH rtl/altera_memories
	set_global_assignment -name SEARCH_PATH rtl/Misc/
	set_global_assignment -name SEARCH_PATH rtl/MegaWizard/
	set_global_assignment -name SEARCH_PATH rtl/IngressVideo/
	set_global_assignment -name SEARCH_PATH rtl/IngressAudio/
	set_global_assignment -name SEARCH_PATH rtl/EgressVideo/
	set_global_assignment -name SEARCH_PATH rtl/EgressAudio/
	set_global_assignment -name SEARCH_PATH rtl/Control/
	set_global_assignment -name SEARCH_PATH rtl/AudioSW/
	set_global_assignment -name LAST_QUARTUS_VERSION "10.0 SP1"
	set_global_assignment -name SIGNALTAP_FILE aesgen.stp
	set_global_assignment -name USE_SIGNALTAP_FILE //server12/company/JRTI/J01/J01/Audio_Video_parallel/stp1.stp
	set_global_assignment -name SIGNALTAP_FILE mclk.stp
	set_global_assignment -name SIGNALTAP_FILE audio_group_det.stp
	set_global_assignment -name QIP_FILE rtl/altera_memories/lpm_fifo_dc0.qip
	set_global_assignment -name QIP_FILE //server12/company/JRTI/J01/J01/Audio_VideoIn_oldFIFO/rtl/MegaWizard/audioPLL.qip
	set_global_assignment -name SIGNALTAP_FILE //server12/company/JRTI/J01/J01/Audio_VideoIn_oldFIFO_NOV4_audioMonitor_V1pins_videoOut/stp1.stp
	set_global_assignment -name SIGNALTAP_FILE //server12/company/JRTI/J01/J01/Audio_Video_parallel/stp1.stp
	set_global_assignment -name SLD_NODE_CREATOR_ID 110 -section_id receiverpclk
	set_global_assignment -name SLD_NODE_ENTITY_NAME sld_signaltap -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_INFO=805334528" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_POWER_UP_TRIGGER=0" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STORAGE_QUALIFIER_INVERSION_MASK_LENGTH=0" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ATTRIBUTE_MEM_MODE=OFF" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_FLOW_USE_GENERATED=0" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_BITS=11" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_BUFFER_FULL_STOP=1" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_CURRENT_RESOURCE_WIDTH=1" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL=1" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_IN_ENABLED=0" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ADVANCED_TRIGGER_ENTITY=basic,1," -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL_PIPELINE=1" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ENABLE_ADVANCED_TRIGGER=0" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_CREATOR_ID 110 -section_id audio
	set_global_assignment -name SLD_NODE_ENTITY_NAME sld_signaltap -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_INFO=805334529" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_POWER_UP_TRIGGER=0" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STORAGE_QUALIFIER_INVERSION_MASK_LENGTH=0" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ATTRIBUTE_MEM_MODE=OFF" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_FLOW_USE_GENERATED=0" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_BITS=11" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_BUFFER_FULL_STOP=1" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_CURRENT_RESOURCE_WIDTH=1" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL=1" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_IN_ENABLED=0" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ADVANCED_TRIGGER_ENTITY=basic,1," -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL_PIPELINE=1" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ENABLE_ADVANCED_TRIGGER=0" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SEGMENT_SIZE=128" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SAMPLE_DEPTH=128" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_CREATOR_ID 110 -section_id aes
	set_global_assignment -name SLD_NODE_ENTITY_NAME sld_signaltap -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_INFO=805334530" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_POWER_UP_TRIGGER=0" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STORAGE_QUALIFIER_INVERSION_MASK_LENGTH=0" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ATTRIBUTE_MEM_MODE=OFF" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_FLOW_USE_GENERATED=0" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_STATE_BITS=11" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_BUFFER_FULL_STOP=1" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_CURRENT_RESOURCE_WIDTH=1" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL=1" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_IN_ENABLED=0" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ADVANCED_TRIGGER_ENTITY=basic,1," -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_LEVEL_PIPELINE=1" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_ENABLE_ADVANCED_TRIGGER=0" -section_id aes
	set_global_assignment -name QIP_FILE //server12/company/JRTI/J01/J01/Audio_Video_parallel/rtl/MegaWizard/serializer_pll.qip
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SEGMENT_SIZE=256" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SAMPLE_DEPTH=256" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SEGMENT_SIZE=256" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_SAMPLE_DEPTH=256" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_DATA_BITS=192" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_BITS=192" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK=0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK_LENGTH=598" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_HIWORD=65154" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_DATA_BITS=594" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_BITS=594" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK=0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK_LENGTH=1804" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_HIWORD=21136" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_LOWORD=31527" -section_id aes
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_LOWORD=52375" -section_id audio
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_DATA_BITS=147" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_TRIGGER_BITS=147" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK=000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_INVERSION_MASK_LENGTH=462" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_LOWORD=56322" -section_id receiverpclk
	set_global_assignment -name SLD_NODE_PARAMETER_ASSIGNMENT "SLD_NODE_CRC_HIWORD=21456" -section_id receiverpclk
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
	set_location_assignment PIN_R21 -to SERIALIZER_DIN[13]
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
	set_location_assignment PIN_R19 -to SERIALIZER_SEL1
	set_location_assignment PIN_M15 -to SERIALIZER_SMPTE_BYPASS_N
	set_location_assignment PIN_P19 -to SERIALIZER_STANDBY
	set_location_assignment PIN_R20 -to SERIALIZER_TIM_861
	set_location_assignment PIN_M19 -to SERIALIZER_V
	set_location_assignment PIN_AB3 -to VCO_DN1
	set_location_assignment PIN_AA4 -to VCO_DN2
	set_location_assignment PIN_U12 -to VCO_OUT1
	set_location_assignment PIN_U11 -to VCO_OUT2
	set_location_assignment PIN_AA3 -to VCO_UP1
	set_location_assignment PIN_AB4 -to VCO_UP2
	set_location_assignment PIN_R22 -to SERIALIZER_PCLK
	set_location_assignment PIN_U3 -to CS8416_GPIO_1
	set_location_assignment PIN_P4 -to CS8416_GPIO_2
	set_location_assignment PIN_M1 -to CS8416_RMCLK2
	set_location_assignment PIN_L18 -to FPGA_LED_ST
	set_location_assignment PIN_V21 -to SERIALIZER_RESET_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to SERIALIZER_RESET_N
	set_location_assignment PIN_C22 -to TP3
	set_location_assignment PIN_C20 -to TP4
	set_location_assignment PIN_C19 -to TP5
	set_location_assignment PIN_E18 -to TP6
	set_location_assignment PIN_E19 -to TP7
	set_location_assignment PIN_A12 -to RECEIVER_PCLK_PLL
	set_location_assignment PIN_B19 -to RECEIVER_RESET_N
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_PCLK_PLL
	set_instance_assignment -name IO_STANDARD "1.8 V" -to RECEIVER_RESET_N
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
	set_instance_assignment -name PARTITION_HIERARCHY root_partition -to | -section_id Top
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_clk -to RECEIVER_PCLK_PLL -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[0] -to DOLBY_ACS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[1] -to DOLBY_DABC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[2] -to DOLBY_DADA -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[3] -to DOLBY_DADB -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[4] -to DOLBY_DADC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[5] -to DOLBY_DADD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[6] -to DOLBY_DADM -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[7] -to DOLBY_DAFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[8] -to DOLBY_DLM0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[9] -to DOLBY_DLM1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[10] -to DOLBY_DLM2 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[11] -to DOLBY_EABC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[12] -to DOLBY_EAD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[13] -to DOLBY_EAFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[14] -to DOLBY_ERR -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[15] -to DOLBY_MAP0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[16] -to DOLBY_MAP1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[17] -to DOLBY_META_IN -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[18] -to DOLBY_MSBC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[19] -to DOLBY_MSD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[20] -to DOLBY_MSFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[21] -to DOLBY_PDN -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[22] -to DOLBY_PGP -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[23] -to DOLBY_PLE -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[24] -to DOLBY_PLS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[25] -to DOLBY_PME -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[26] -to DOLBY_PRG0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[27] -to DOLBY_PRG1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[28] -to DOLBY_PRG2 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[29] -to DOLBY_RESET -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[30] -to DOLBY_SYNC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[0] -to DOLBY_ACS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[1] -to DOLBY_DABC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[2] -to DOLBY_DADA -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[3] -to DOLBY_DADB -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[4] -to DOLBY_DADC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[5] -to DOLBY_DADD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[6] -to DOLBY_DADM -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[7] -to DOLBY_DAFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[8] -to DOLBY_DLM0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[9] -to DOLBY_DLM1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[10] -to DOLBY_DLM2 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[11] -to DOLBY_EABC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[12] -to DOLBY_EAD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[13] -to DOLBY_EAFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[14] -to DOLBY_ERR -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[15] -to DOLBY_MAP0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[16] -to DOLBY_MAP1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[17] -to DOLBY_META_IN -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[18] -to DOLBY_MSBC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[19] -to DOLBY_MSD -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[20] -to DOLBY_MSFS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[21] -to DOLBY_PDN -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[22] -to DOLBY_PGP -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[23] -to DOLBY_PLE -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[24] -to DOLBY_PLS -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[25] -to DOLBY_PME -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[26] -to DOLBY_PRG0 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[27] -to DOLBY_PRG1 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[28] -to DOLBY_PRG2 -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[29] -to DOLBY_RESET -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[30] -to DOLBY_SYNC -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[0] -to "Egress:Egress_inst|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[1] -to "Egress:Egress_inst|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[2] -to "Egress:Egress_inst|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[3] -to "Egress:Egress_inst|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[4] -to "Egress:Egress_inst|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[5] -to "Egress:Egress_inst|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[6] -to "Egress:Egress_inst|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[7] -to "Egress:Egress_inst|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[8] -to "Egress:Egress_inst|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[9] -to "Egress:Egress_inst|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[10] -to "Egress:Egress_inst|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[11] -to "Egress:Egress_inst|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[12] -to "Egress:Egress_inst|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[13] -to "Egress:Egress_inst|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[14] -to "Egress:Egress_inst|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[15] -to "Egress:Egress_inst|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[16] -to "Egress:Egress_inst|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[17] -to "Egress:Egress_inst|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[18] -to "Egress:Egress_inst|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[19] -to "Egress:Egress_inst|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[20] -to "Egress:Egress_inst|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[21] -to "Egress:Egress_inst|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[22] -to "Egress:Egress_inst|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[23] -to "Egress:Egress_inst|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[0] -to "Egress:Egress_inst|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[1] -to "Egress:Egress_inst|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[2] -to "Egress:Egress_inst|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[3] -to "Egress:Egress_inst|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[4] -to "Egress:Egress_inst|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[5] -to "Egress:Egress_inst|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[6] -to "Egress:Egress_inst|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[7] -to "Egress:Egress_inst|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[8] -to "Egress:Egress_inst|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[9] -to "Egress:Egress_inst|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[10] -to "Egress:Egress_inst|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[11] -to "Egress:Egress_inst|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[12] -to "Egress:Egress_inst|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[13] -to "Egress:Egress_inst|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[14] -to "Egress:Egress_inst|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[15] -to "Egress:Egress_inst|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[16] -to "Egress:Egress_inst|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[17] -to "Egress:Egress_inst|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[18] -to "Egress:Egress_inst|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[19] -to "Egress:Egress_inst|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[20] -to "Egress:Egress_inst|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[21] -to "Egress:Egress_inst|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[22] -to "Egress:Egress_inst|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[23] -to "Egress:Egress_inst|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[31] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[32] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[33] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[34] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[35] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[36] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[37] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[38] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[39] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[40] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[41] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[42] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[43] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[44] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[45] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[46] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[47] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[48] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[49] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[50] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[51] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[52] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[53] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[54] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[55] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|data" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[56] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|lrclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[57] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|lrclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[58] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|reset" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[59] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|sclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[60] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|sclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[61] -to "LJ_par:dolby_decoder47|CH1A[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[62] -to "LJ_par:dolby_decoder47|CH1A[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[63] -to "LJ_par:dolby_decoder47|CH1A[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[64] -to "LJ_par:dolby_decoder47|CH1A[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[65] -to "LJ_par:dolby_decoder47|CH1A[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[66] -to "LJ_par:dolby_decoder47|CH1A[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[67] -to "LJ_par:dolby_decoder47|CH1A[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[68] -to "LJ_par:dolby_decoder47|CH1A[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[69] -to "LJ_par:dolby_decoder47|CH1A[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[70] -to "LJ_par:dolby_decoder47|CH1A[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[71] -to "LJ_par:dolby_decoder47|CH1A[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[72] -to "LJ_par:dolby_decoder47|CH1A[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[73] -to "LJ_par:dolby_decoder47|CH1A[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[74] -to "LJ_par:dolby_decoder47|CH1A[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[75] -to "LJ_par:dolby_decoder47|CH1A[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[76] -to "LJ_par:dolby_decoder47|CH1A[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[77] -to "LJ_par:dolby_decoder47|CH1A[24]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[78] -to "LJ_par:dolby_decoder47|CH1A[25]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[79] -to "LJ_par:dolby_decoder47|CH1A[26]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[80] -to "LJ_par:dolby_decoder47|CH1A[27]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[81] -to "LJ_par:dolby_decoder47|CH1A[28]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[82] -to "LJ_par:dolby_decoder47|CH1A[29]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[83] -to "LJ_par:dolby_decoder47|CH1A[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[84] -to "LJ_par:dolby_decoder47|CH1A[30]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[85] -to "LJ_par:dolby_decoder47|CH1A[31]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[86] -to "LJ_par:dolby_decoder47|CH1A[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[87] -to "LJ_par:dolby_decoder47|CH1A[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[88] -to "LJ_par:dolby_decoder47|CH1A[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[89] -to "LJ_par:dolby_decoder47|CH1A[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[90] -to "LJ_par:dolby_decoder47|CH1A[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[91] -to "LJ_par:dolby_decoder47|CH1A[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[92] -to "LJ_par:dolby_decoder47|CH1A[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[93] -to "LJ_par:dolby_decoder47|CH1B[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[94] -to "LJ_par:dolby_decoder47|CH1B[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[95] -to "LJ_par:dolby_decoder47|CH1B[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[96] -to "LJ_par:dolby_decoder47|CH1B[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[97] -to "LJ_par:dolby_decoder47|CH1B[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[98] -to "LJ_par:dolby_decoder47|CH1B[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[99] -to "LJ_par:dolby_decoder47|CH1B[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[100] -to "LJ_par:dolby_decoder47|CH1B[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[101] -to "LJ_par:dolby_decoder47|CH1B[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[102] -to "LJ_par:dolby_decoder47|CH1B[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[103] -to "LJ_par:dolby_decoder47|CH1B[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[104] -to "LJ_par:dolby_decoder47|CH1B[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[105] -to "LJ_par:dolby_decoder47|CH1B[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[106] -to "LJ_par:dolby_decoder47|CH1B[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[107] -to "LJ_par:dolby_decoder47|CH1B[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[108] -to "LJ_par:dolby_decoder47|CH1B[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[109] -to "LJ_par:dolby_decoder47|CH1B[24]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[110] -to "LJ_par:dolby_decoder47|CH1B[25]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[111] -to "LJ_par:dolby_decoder47|CH1B[26]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[112] -to "LJ_par:dolby_decoder47|CH1B[27]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[113] -to "LJ_par:dolby_decoder47|CH1B[28]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[114] -to "LJ_par:dolby_decoder47|CH1B[29]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[115] -to "LJ_par:dolby_decoder47|CH1B[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[116] -to "LJ_par:dolby_decoder47|CH1B[30]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[117] -to "LJ_par:dolby_decoder47|CH1B[31]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[118] -to "LJ_par:dolby_decoder47|CH1B[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[119] -to "LJ_par:dolby_decoder47|CH1B[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[120] -to "LJ_par:dolby_decoder47|CH1B[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[121] -to "LJ_par:dolby_decoder47|CH1B[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[122] -to "LJ_par:dolby_decoder47|CH1B[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[123] -to "LJ_par:dolby_decoder47|CH1B[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[124] -to "LJ_par:dolby_decoder47|CH1B[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[125] -to "LJ_par:dolby_decoder47|I2S_1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[126] -to "LJ_par:dolby_decoder47|LRCK_IN" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[127] -to "LJ_par:dolby_decoder47|LRCK_OUT" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[128] -to "LJ_par:dolby_decoder47|SCLK" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[129] -to "det1001:det1001_inst|out1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[130] -to "par_ser_lj:dolby_decoder1|audio1[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[131] -to "par_ser_lj:dolby_decoder1|audio1[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[132] -to "par_ser_lj:dolby_decoder1|audio1[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[133] -to "par_ser_lj:dolby_decoder1|audio1[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[134] -to "par_ser_lj:dolby_decoder1|audio1[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[135] -to "par_ser_lj:dolby_decoder1|audio1[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[136] -to "par_ser_lj:dolby_decoder1|audio1[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[137] -to "par_ser_lj:dolby_decoder1|audio1[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[138] -to "par_ser_lj:dolby_decoder1|audio1[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[139] -to "par_ser_lj:dolby_decoder1|audio1[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[140] -to "par_ser_lj:dolby_decoder1|audio1[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[141] -to "par_ser_lj:dolby_decoder1|audio1[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[142] -to "par_ser_lj:dolby_decoder1|audio1[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[143] -to "par_ser_lj:dolby_decoder1|audio1[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[144] -to "par_ser_lj:dolby_decoder1|audio1[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[145] -to "par_ser_lj:dolby_decoder1|audio1[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[146] -to "par_ser_lj:dolby_decoder1|audio1[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[147] -to "par_ser_lj:dolby_decoder1|audio1[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[148] -to "par_ser_lj:dolby_decoder1|audio1[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[149] -to "par_ser_lj:dolby_decoder1|audio1[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[150] -to "par_ser_lj:dolby_decoder1|audio1[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[151] -to "par_ser_lj:dolby_decoder1|audio1[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[152] -to "par_ser_lj:dolby_decoder1|audio1[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[153] -to "par_ser_lj:dolby_decoder1|audio1[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[154] -to "par_ser_lj:dolby_decoder1|audio2[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[155] -to "par_ser_lj:dolby_decoder1|audio2[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[156] -to "par_ser_lj:dolby_decoder1|audio2[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[157] -to "par_ser_lj:dolby_decoder1|audio2[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[158] -to "par_ser_lj:dolby_decoder1|audio2[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[159] -to "par_ser_lj:dolby_decoder1|audio2[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[160] -to "par_ser_lj:dolby_decoder1|audio2[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[161] -to "par_ser_lj:dolby_decoder1|audio2[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[162] -to "par_ser_lj:dolby_decoder1|audio2[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[163] -to "par_ser_lj:dolby_decoder1|audio2[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[164] -to "par_ser_lj:dolby_decoder1|audio2[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[165] -to "par_ser_lj:dolby_decoder1|audio2[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[166] -to "par_ser_lj:dolby_decoder1|audio2[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[167] -to "par_ser_lj:dolby_decoder1|audio2[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[168] -to "par_ser_lj:dolby_decoder1|audio2[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[169] -to "par_ser_lj:dolby_decoder1|audio2[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[170] -to "par_ser_lj:dolby_decoder1|audio2[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[171] -to "par_ser_lj:dolby_decoder1|audio2[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[172] -to "par_ser_lj:dolby_decoder1|audio2[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[173] -to "par_ser_lj:dolby_decoder1|audio2[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[174] -to "par_ser_lj:dolby_decoder1|audio2[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[175] -to "par_ser_lj:dolby_decoder1|audio2[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[176] -to "par_ser_lj:dolby_decoder1|audio2[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[177] -to "par_ser_lj:dolby_decoder1|audio2[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[178] -to "par_ser_lj:dolby_decoder1|data" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[179] -to "par_ser_lj:dolby_decoder1|lrclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[180] -to "par_ser_lj:dolby_decoder1|lrclk_1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[181] -to "par_ser_lj:dolby_decoder1|lrclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[182] -to "par_ser_lj:dolby_decoder1|reset1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[183] -to "par_ser_lj:dolby_decoder1|sclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[184] -to "par_ser_lj:dolby_decoder1|sclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[185] -to "switch4x1:dolby_decoder56|in1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[186] -to "switch4x1:dolby_decoder56|in2" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[187] -to "switch4x1:dolby_decoder56|in3" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[188] -to "switch4x1:dolby_decoder56|in4" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[189] -to "switch4x1:dolby_decoder56|out1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[190] -to "switch4x1:dolby_decoder56|sel1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[191] -to "switch4x1:dolby_decoder56|sel2" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[31] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[32] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[33] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[34] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[35] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[36] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[37] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[38] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[39] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[40] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[41] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[42] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[43] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[44] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[45] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[46] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[47] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[48] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[49] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[50] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[51] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[52] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[53] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[54] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[55] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|data" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[56] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|lrclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[57] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|lrclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[58] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|reset" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[59] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|sclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[60] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|sclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[61] -to "LJ_par:dolby_decoder47|CH1A[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[62] -to "LJ_par:dolby_decoder47|CH1A[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[63] -to "LJ_par:dolby_decoder47|CH1A[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[64] -to "LJ_par:dolby_decoder47|CH1A[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[65] -to "LJ_par:dolby_decoder47|CH1A[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[66] -to "LJ_par:dolby_decoder47|CH1A[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[67] -to "LJ_par:dolby_decoder47|CH1A[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[68] -to "LJ_par:dolby_decoder47|CH1A[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[69] -to "LJ_par:dolby_decoder47|CH1A[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[70] -to "LJ_par:dolby_decoder47|CH1A[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[71] -to "LJ_par:dolby_decoder47|CH1A[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[72] -to "LJ_par:dolby_decoder47|CH1A[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[73] -to "LJ_par:dolby_decoder47|CH1A[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[74] -to "LJ_par:dolby_decoder47|CH1A[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[75] -to "LJ_par:dolby_decoder47|CH1A[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[76] -to "LJ_par:dolby_decoder47|CH1A[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[77] -to "LJ_par:dolby_decoder47|CH1A[24]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[78] -to "LJ_par:dolby_decoder47|CH1A[25]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[79] -to "LJ_par:dolby_decoder47|CH1A[26]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[80] -to "LJ_par:dolby_decoder47|CH1A[27]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[81] -to "LJ_par:dolby_decoder47|CH1A[28]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[82] -to "LJ_par:dolby_decoder47|CH1A[29]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[83] -to "LJ_par:dolby_decoder47|CH1A[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[84] -to "LJ_par:dolby_decoder47|CH1A[30]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[85] -to "LJ_par:dolby_decoder47|CH1A[31]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[86] -to "LJ_par:dolby_decoder47|CH1A[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[87] -to "LJ_par:dolby_decoder47|CH1A[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[88] -to "LJ_par:dolby_decoder47|CH1A[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[89] -to "LJ_par:dolby_decoder47|CH1A[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[90] -to "LJ_par:dolby_decoder47|CH1A[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[91] -to "LJ_par:dolby_decoder47|CH1A[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[92] -to "LJ_par:dolby_decoder47|CH1A[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[93] -to "LJ_par:dolby_decoder47|CH1B[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[94] -to "LJ_par:dolby_decoder47|CH1B[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[95] -to "LJ_par:dolby_decoder47|CH1B[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[96] -to "LJ_par:dolby_decoder47|CH1B[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[97] -to "LJ_par:dolby_decoder47|CH1B[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[98] -to "LJ_par:dolby_decoder47|CH1B[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[99] -to "LJ_par:dolby_decoder47|CH1B[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[100] -to "LJ_par:dolby_decoder47|CH1B[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[101] -to "LJ_par:dolby_decoder47|CH1B[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[102] -to "LJ_par:dolby_decoder47|CH1B[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[103] -to "LJ_par:dolby_decoder47|CH1B[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[104] -to "LJ_par:dolby_decoder47|CH1B[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[105] -to "LJ_par:dolby_decoder47|CH1B[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[106] -to "LJ_par:dolby_decoder47|CH1B[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[107] -to "LJ_par:dolby_decoder47|CH1B[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[108] -to "LJ_par:dolby_decoder47|CH1B[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[109] -to "LJ_par:dolby_decoder47|CH1B[24]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[110] -to "LJ_par:dolby_decoder47|CH1B[25]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[111] -to "LJ_par:dolby_decoder47|CH1B[26]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[112] -to "LJ_par:dolby_decoder47|CH1B[27]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[113] -to "LJ_par:dolby_decoder47|CH1B[28]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[114] -to "LJ_par:dolby_decoder47|CH1B[29]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[115] -to "LJ_par:dolby_decoder47|CH1B[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[116] -to "LJ_par:dolby_decoder47|CH1B[30]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[117] -to "LJ_par:dolby_decoder47|CH1B[31]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[118] -to "LJ_par:dolby_decoder47|CH1B[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[119] -to "LJ_par:dolby_decoder47|CH1B[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[120] -to "LJ_par:dolby_decoder47|CH1B[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[121] -to "LJ_par:dolby_decoder47|CH1B[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[122] -to "LJ_par:dolby_decoder47|CH1B[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[123] -to "LJ_par:dolby_decoder47|CH1B[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[124] -to "LJ_par:dolby_decoder47|CH1B[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[125] -to "LJ_par:dolby_decoder47|I2S_1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[126] -to "LJ_par:dolby_decoder47|LRCK_IN" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[127] -to "LJ_par:dolby_decoder47|LRCK_OUT" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[128] -to "LJ_par:dolby_decoder47|SCLK" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[129] -to "det1001:det1001_inst|out1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[130] -to "par_ser_lj:dolby_decoder1|audio1[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[131] -to "par_ser_lj:dolby_decoder1|audio1[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[132] -to "par_ser_lj:dolby_decoder1|audio1[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[133] -to "par_ser_lj:dolby_decoder1|audio1[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[134] -to "par_ser_lj:dolby_decoder1|audio1[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[135] -to "par_ser_lj:dolby_decoder1|audio1[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[136] -to "par_ser_lj:dolby_decoder1|audio1[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[137] -to "par_ser_lj:dolby_decoder1|audio1[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[138] -to "par_ser_lj:dolby_decoder1|audio1[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[139] -to "par_ser_lj:dolby_decoder1|audio1[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[140] -to "par_ser_lj:dolby_decoder1|audio1[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[141] -to "par_ser_lj:dolby_decoder1|audio1[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[142] -to "par_ser_lj:dolby_decoder1|audio1[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[143] -to "par_ser_lj:dolby_decoder1|audio1[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[144] -to "par_ser_lj:dolby_decoder1|audio1[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[145] -to "par_ser_lj:dolby_decoder1|audio1[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[146] -to "par_ser_lj:dolby_decoder1|audio1[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[147] -to "par_ser_lj:dolby_decoder1|audio1[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[148] -to "par_ser_lj:dolby_decoder1|audio1[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[149] -to "par_ser_lj:dolby_decoder1|audio1[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[150] -to "par_ser_lj:dolby_decoder1|audio1[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[151] -to "par_ser_lj:dolby_decoder1|audio1[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[152] -to "par_ser_lj:dolby_decoder1|audio1[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[153] -to "par_ser_lj:dolby_decoder1|audio1[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[154] -to "par_ser_lj:dolby_decoder1|audio2[0]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[155] -to "par_ser_lj:dolby_decoder1|audio2[10]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[156] -to "par_ser_lj:dolby_decoder1|audio2[11]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[157] -to "par_ser_lj:dolby_decoder1|audio2[12]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[158] -to "par_ser_lj:dolby_decoder1|audio2[13]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[159] -to "par_ser_lj:dolby_decoder1|audio2[14]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[160] -to "par_ser_lj:dolby_decoder1|audio2[15]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[161] -to "par_ser_lj:dolby_decoder1|audio2[16]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[162] -to "par_ser_lj:dolby_decoder1|audio2[17]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[163] -to "par_ser_lj:dolby_decoder1|audio2[18]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[164] -to "par_ser_lj:dolby_decoder1|audio2[19]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[165] -to "par_ser_lj:dolby_decoder1|audio2[1]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[166] -to "par_ser_lj:dolby_decoder1|audio2[20]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[167] -to "par_ser_lj:dolby_decoder1|audio2[21]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[168] -to "par_ser_lj:dolby_decoder1|audio2[22]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[169] -to "par_ser_lj:dolby_decoder1|audio2[23]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[170] -to "par_ser_lj:dolby_decoder1|audio2[2]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[171] -to "par_ser_lj:dolby_decoder1|audio2[3]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[172] -to "par_ser_lj:dolby_decoder1|audio2[4]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[173] -to "par_ser_lj:dolby_decoder1|audio2[5]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[174] -to "par_ser_lj:dolby_decoder1|audio2[6]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[175] -to "par_ser_lj:dolby_decoder1|audio2[7]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[176] -to "par_ser_lj:dolby_decoder1|audio2[8]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[177] -to "par_ser_lj:dolby_decoder1|audio2[9]" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[178] -to "par_ser_lj:dolby_decoder1|data" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[179] -to "par_ser_lj:dolby_decoder1|lrclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[180] -to "par_ser_lj:dolby_decoder1|lrclk_1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[181] -to "par_ser_lj:dolby_decoder1|lrclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[182] -to "par_ser_lj:dolby_decoder1|reset1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[183] -to "par_ser_lj:dolby_decoder1|sclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[184] -to "par_ser_lj:dolby_decoder1|sclk_out" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[185] -to "switch4x1:dolby_decoder56|in1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[186] -to "switch4x1:dolby_decoder56|in2" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[187] -to "switch4x1:dolby_decoder56|in3" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[188] -to "switch4x1:dolby_decoder56|in4" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[189] -to "switch4x1:dolby_decoder56|out1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[190] -to "switch4x1:dolby_decoder56|sel1" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[191] -to "switch4x1:dolby_decoder56|sel2" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[24] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[25] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[26] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[27] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[28] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[29] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[30] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[31] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[32] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[33] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[34] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[35] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[36] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[37] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[38] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[39] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[40] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[41] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[42] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[43] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[44] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[45] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[46] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[47] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[48] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[49] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[50] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[51] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[52] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[53] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[54] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[55] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[56] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[57] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[58] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[59] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[60] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[61] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[62] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[63] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[64] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[65] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[66] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[67] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[68] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[69] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[70] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[71] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[72] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[73] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[74] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[75] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[76] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[77] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[78] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[79] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[80] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[81] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[82] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[83] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[84] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[85] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[86] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[87] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[88] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[89] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[90] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[91] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[92] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[93] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[94] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[95] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[96] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[97] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[98] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[99] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[100] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[101] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[102] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[103] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[104] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[105] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[106] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[107] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[108] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[109] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[110] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[111] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[112] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[113] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[114] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[115] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[116] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[117] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[118] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[119] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[120] -to "IngressVideo:IngressVideo_inst|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[121] -to "IngressVideo:IngressVideo_inst|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[122] -to "IngressVideo:IngressVideo_inst|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[123] -to "IngressVideo:IngressVideo_inst|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[124] -to "IngressVideo:IngressVideo_inst|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[125] -to "IngressVideo:IngressVideo_inst|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[126] -to "IngressVideo:IngressVideo_inst|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[127] -to "IngressVideo:IngressVideo_inst|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[128] -to "IngressVideo:IngressVideo_inst|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[129] -to "IngressVideo:IngressVideo_inst|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[130] -to "IngressVideo:IngressVideo_inst|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[131] -to "IngressVideo:IngressVideo_inst|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[132] -to "IngressVideo:IngressVideo_inst|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[133] -to "IngressVideo:IngressVideo_inst|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[134] -to "IngressVideo:IngressVideo_inst|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[135] -to "IngressVideo:IngressVideo_inst|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[136] -to "IngressVideo:IngressVideo_inst|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[137] -to "IngressVideo:IngressVideo_inst|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[138] -to "IngressVideo:IngressVideo_inst|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[139] -to "IngressVideo:IngressVideo_inst|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[140] -to "IngressVideo:IngressVideo_inst|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[141] -to "IngressVideo:IngressVideo_inst|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[142] -to "IngressVideo:IngressVideo_inst|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[143] -to "IngressVideo:IngressVideo_inst|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[144] -to "LJ_par:dolby_decoder47|CH1A[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[145] -to "LJ_par:dolby_decoder47|CH1A[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[146] -to "LJ_par:dolby_decoder47|CH1A[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[147] -to "LJ_par:dolby_decoder47|CH1A[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[148] -to "LJ_par:dolby_decoder47|CH1A[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[149] -to "LJ_par:dolby_decoder47|CH1A[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[150] -to "LJ_par:dolby_decoder47|CH1A[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[151] -to "LJ_par:dolby_decoder47|CH1A[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[152] -to "LJ_par:dolby_decoder47|CH1A[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[153] -to "LJ_par:dolby_decoder47|CH1A[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[154] -to "LJ_par:dolby_decoder47|CH1A[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[155] -to "LJ_par:dolby_decoder47|CH1A[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[156] -to "LJ_par:dolby_decoder47|CH1A[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[157] -to "LJ_par:dolby_decoder47|CH1A[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[158] -to "LJ_par:dolby_decoder47|CH1A[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[159] -to "LJ_par:dolby_decoder47|CH1A[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[160] -to "LJ_par:dolby_decoder47|CH1A[24]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[161] -to "LJ_par:dolby_decoder47|CH1A[25]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[162] -to "LJ_par:dolby_decoder47|CH1A[26]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[163] -to "LJ_par:dolby_decoder47|CH1A[27]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[164] -to "LJ_par:dolby_decoder47|CH1A[28]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[165] -to "LJ_par:dolby_decoder47|CH1A[29]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[166] -to "LJ_par:dolby_decoder47|CH1A[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[167] -to "LJ_par:dolby_decoder47|CH1A[30]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[168] -to "LJ_par:dolby_decoder47|CH1A[31]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[169] -to "LJ_par:dolby_decoder47|CH1A[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[170] -to "LJ_par:dolby_decoder47|CH1A[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[171] -to "LJ_par:dolby_decoder47|CH1A[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[172] -to "LJ_par:dolby_decoder47|CH1A[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[173] -to "LJ_par:dolby_decoder47|CH1A[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[174] -to "LJ_par:dolby_decoder47|CH1A[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[175] -to "LJ_par:dolby_decoder47|CH1A[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[176] -to "LJ_par:dolby_decoder47|CH1B[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[177] -to "LJ_par:dolby_decoder47|CH1B[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[178] -to "LJ_par:dolby_decoder47|CH1B[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[179] -to "LJ_par:dolby_decoder47|CH1B[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[180] -to "LJ_par:dolby_decoder47|CH1B[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[181] -to "LJ_par:dolby_decoder47|CH1B[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[182] -to "LJ_par:dolby_decoder47|CH1B[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[183] -to "LJ_par:dolby_decoder47|CH1B[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[184] -to "LJ_par:dolby_decoder47|CH1B[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[185] -to "LJ_par:dolby_decoder47|CH1B[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[186] -to "LJ_par:dolby_decoder47|CH1B[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[187] -to "LJ_par:dolby_decoder47|CH1B[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[188] -to "LJ_par:dolby_decoder47|CH1B[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[189] -to "LJ_par:dolby_decoder47|CH1B[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[190] -to "LJ_par:dolby_decoder47|CH1B[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[191] -to "LJ_par:dolby_decoder47|CH1B[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[192] -to "LJ_par:dolby_decoder47|CH1B[24]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[193] -to "LJ_par:dolby_decoder47|CH1B[25]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[194] -to "LJ_par:dolby_decoder47|CH1B[26]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[195] -to "LJ_par:dolby_decoder47|CH1B[27]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[196] -to "LJ_par:dolby_decoder47|CH1B[28]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[197] -to "LJ_par:dolby_decoder47|CH1B[29]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[198] -to "LJ_par:dolby_decoder47|CH1B[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[199] -to "LJ_par:dolby_decoder47|CH1B[30]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[200] -to "LJ_par:dolby_decoder47|CH1B[31]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[201] -to "LJ_par:dolby_decoder47|CH1B[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[202] -to "LJ_par:dolby_decoder47|CH1B[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[203] -to "LJ_par:dolby_decoder47|CH1B[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[204] -to "LJ_par:dolby_decoder47|CH1B[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[205] -to "LJ_par:dolby_decoder47|CH1B[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[206] -to "LJ_par:dolby_decoder47|CH1B[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[207] -to "LJ_par:dolby_decoder47|CH1B[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[208] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[209] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[210] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[211] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[212] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[213] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[214] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[215] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[216] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[217] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[218] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[219] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[220] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[221] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[222] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[223] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[224] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[225] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[226] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[227] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[228] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[229] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[230] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[231] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[232] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[233] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[234] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[235] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[236] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[237] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[238] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[239] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[240] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[241] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[242] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[243] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[244] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[245] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[246] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[247] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[248] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[249] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[250] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[251] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[252] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[253] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[254] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[255] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[256] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[257] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[258] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[259] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[260] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[261] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[262] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[263] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[264] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[265] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[266] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[267] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[268] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[269] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[270] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[271] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[272] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[273] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[274] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[275] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[276] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[277] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[278] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[279] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[280] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[281] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[282] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[283] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[284] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[285] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[286] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[287] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[288] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[289] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[290] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[291] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[292] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[293] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[294] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[295] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[296] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[297] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[298] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[299] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[300] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[301] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[302] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[303] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[304] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[305] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[306] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[307] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[308] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[309] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[310] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[311] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[312] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[313] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[314] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[315] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[316] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[317] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[318] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[319] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[320] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[321] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[322] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[323] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[324] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[325] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[326] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[327] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[328] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[329] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[330] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[331] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[332] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[333] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[334] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[335] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[336] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[337] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[338] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[339] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[340] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[341] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[342] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[343] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[344] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[345] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[346] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[347] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[348] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[349] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[350] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[351] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[352] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[353] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[354] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[355] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[356] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[357] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[358] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[359] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[360] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[361] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[362] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[363] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[364] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[365] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[366] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[367] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[368] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[369] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[370] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[371] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[372] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[373] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[374] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[375] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[376] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[377] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[378] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[379] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[380] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[381] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[382] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[383] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[384] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[385] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[386] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[387] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[388] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[389] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[390] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[391] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[392] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[393] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[394] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[395] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[396] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[397] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[398] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[399] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[400] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[401] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[402] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[403] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[404] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[405] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[406] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[407] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[408] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[409] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[410] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[411] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[412] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[413] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[414] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[415] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[416] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[417] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[418] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[419] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[420] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[421] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[422] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[423] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[424] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[425] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[426] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[427] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[428] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[429] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[430] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[431] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[432] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[433] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[434] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[435] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[436] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[437] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[438] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[439] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[440] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[441] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[442] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[443] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[444] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[445] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[446] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[447] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[448] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[449] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[450] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[451] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[452] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[453] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[454] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[455] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[456] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[457] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[458] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[459] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[460] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[461] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[462] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[463] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[464] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[465] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[466] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[467] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[468] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[469] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[470] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[471] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[472] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[473] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[474] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[475] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[476] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[477] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[478] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[479] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[480] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[481] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[482] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[483] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[484] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[485] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[486] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[487] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[488] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[489] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[490] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[491] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[492] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[493] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[494] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[495] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[496] -to "par_sel_1of2:par_sel_1of2_sdiE12|reset_n" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[497] -to "par_sel_1of2:par_sel_1of2_sdiE12|sel" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[498] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[499] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[500] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[501] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[502] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[503] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[504] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[505] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[506] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[507] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[508] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[509] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[510] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[511] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[512] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[513] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[514] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[515] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[516] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[517] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[518] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[519] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[520] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[521] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[522] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[523] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[524] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[525] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[526] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[527] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[528] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[529] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[530] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[531] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[532] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[533] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[534] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[535] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[536] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[537] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[538] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[539] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[540] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[541] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[542] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[543] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[544] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[545] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[546] -to "par_ser_lj:dolby_decoder1|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[547] -to "par_ser_lj:dolby_decoder1|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[548] -to "par_ser_lj:dolby_decoder1|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[549] -to "par_ser_lj:dolby_decoder1|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[550] -to "par_ser_lj:dolby_decoder1|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[551] -to "par_ser_lj:dolby_decoder1|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[552] -to "par_ser_lj:dolby_decoder1|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[553] -to "par_ser_lj:dolby_decoder1|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[554] -to "par_ser_lj:dolby_decoder1|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[555] -to "par_ser_lj:dolby_decoder1|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[556] -to "par_ser_lj:dolby_decoder1|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[557] -to "par_ser_lj:dolby_decoder1|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[558] -to "par_ser_lj:dolby_decoder1|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[559] -to "par_ser_lj:dolby_decoder1|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[560] -to "par_ser_lj:dolby_decoder1|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[561] -to "par_ser_lj:dolby_decoder1|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[562] -to "par_ser_lj:dolby_decoder1|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[563] -to "par_ser_lj:dolby_decoder1|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[564] -to "par_ser_lj:dolby_decoder1|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[565] -to "par_ser_lj:dolby_decoder1|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[566] -to "par_ser_lj:dolby_decoder1|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[567] -to "par_ser_lj:dolby_decoder1|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[568] -to "par_ser_lj:dolby_decoder1|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[569] -to "par_ser_lj:dolby_decoder1|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[570] -to "par_ser_lj:dolby_decoder1|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[571] -to "par_ser_lj:dolby_decoder1|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[572] -to "par_ser_lj:dolby_decoder1|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[573] -to "par_ser_lj:dolby_decoder1|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[574] -to "par_ser_lj:dolby_decoder1|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[575] -to "par_ser_lj:dolby_decoder1|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[576] -to "par_ser_lj:dolby_decoder1|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[577] -to "par_ser_lj:dolby_decoder1|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[578] -to "par_ser_lj:dolby_decoder1|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[579] -to "par_ser_lj:dolby_decoder1|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[580] -to "par_ser_lj:dolby_decoder1|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[581] -to "par_ser_lj:dolby_decoder1|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[582] -to "par_ser_lj:dolby_decoder1|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[583] -to "par_ser_lj:dolby_decoder1|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[584] -to "par_ser_lj:dolby_decoder1|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[585] -to "par_ser_lj:dolby_decoder1|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[586] -to "par_ser_lj:dolby_decoder1|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[587] -to "par_ser_lj:dolby_decoder1|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[588] -to "par_ser_lj:dolby_decoder1|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[589] -to "par_ser_lj:dolby_decoder1|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[590] -to "par_ser_lj:dolby_decoder1|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[591] -to "par_ser_lj:dolby_decoder1|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[592] -to "par_ser_lj:dolby_decoder1|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[593] -to "par_ser_lj:dolby_decoder1|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[24] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[25] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[26] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[27] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[28] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[29] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[30] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[31] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[32] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[33] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[34] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[35] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[36] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[37] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[38] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[39] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[40] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[41] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[42] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[43] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[44] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[45] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[46] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[47] -to "Egress:Egress_inst|hd_mux:MUXERS1|HD1_[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[48] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[49] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[50] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[51] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[52] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[53] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[54] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[55] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[56] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[57] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[58] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[59] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[60] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[61] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[62] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[63] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[64] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[65] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[66] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[67] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[68] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[69] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[70] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[71] -to "Egress:Egress_inst|hd_mux:MUXERS1|vc_299m_291mo:inst|ch1x[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[72] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[73] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[74] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[75] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[76] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[77] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[78] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[79] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[80] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[81] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[82] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[83] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[84] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[85] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[86] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[87] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[88] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[89] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[90] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[91] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[92] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[93] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[94] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[95] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[96] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[97] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[98] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[99] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[100] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[101] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[102] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[103] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[104] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[105] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[106] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[107] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[108] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[109] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[110] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[111] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[112] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[113] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[114] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[115] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[116] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[117] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[118] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[119] -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[120] -to "IngressVideo:IngressVideo_inst|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[121] -to "IngressVideo:IngressVideo_inst|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[122] -to "IngressVideo:IngressVideo_inst|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[123] -to "IngressVideo:IngressVideo_inst|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[124] -to "IngressVideo:IngressVideo_inst|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[125] -to "IngressVideo:IngressVideo_inst|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[126] -to "IngressVideo:IngressVideo_inst|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[127] -to "IngressVideo:IngressVideo_inst|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[128] -to "IngressVideo:IngressVideo_inst|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[129] -to "IngressVideo:IngressVideo_inst|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[130] -to "IngressVideo:IngressVideo_inst|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[131] -to "IngressVideo:IngressVideo_inst|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[132] -to "IngressVideo:IngressVideo_inst|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[133] -to "IngressVideo:IngressVideo_inst|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[134] -to "IngressVideo:IngressVideo_inst|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[135] -to "IngressVideo:IngressVideo_inst|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[136] -to "IngressVideo:IngressVideo_inst|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[137] -to "IngressVideo:IngressVideo_inst|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[138] -to "IngressVideo:IngressVideo_inst|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[139] -to "IngressVideo:IngressVideo_inst|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[140] -to "IngressVideo:IngressVideo_inst|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[141] -to "IngressVideo:IngressVideo_inst|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[142] -to "IngressVideo:IngressVideo_inst|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[143] -to "IngressVideo:IngressVideo_inst|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[144] -to "LJ_par:dolby_decoder47|CH1A[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[145] -to "LJ_par:dolby_decoder47|CH1A[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[146] -to "LJ_par:dolby_decoder47|CH1A[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[147] -to "LJ_par:dolby_decoder47|CH1A[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[148] -to "LJ_par:dolby_decoder47|CH1A[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[149] -to "LJ_par:dolby_decoder47|CH1A[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[150] -to "LJ_par:dolby_decoder47|CH1A[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[151] -to "LJ_par:dolby_decoder47|CH1A[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[152] -to "LJ_par:dolby_decoder47|CH1A[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[153] -to "LJ_par:dolby_decoder47|CH1A[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[154] -to "LJ_par:dolby_decoder47|CH1A[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[155] -to "LJ_par:dolby_decoder47|CH1A[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[156] -to "LJ_par:dolby_decoder47|CH1A[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[157] -to "LJ_par:dolby_decoder47|CH1A[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[158] -to "LJ_par:dolby_decoder47|CH1A[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[159] -to "LJ_par:dolby_decoder47|CH1A[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[160] -to "LJ_par:dolby_decoder47|CH1A[24]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[161] -to "LJ_par:dolby_decoder47|CH1A[25]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[162] -to "LJ_par:dolby_decoder47|CH1A[26]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[163] -to "LJ_par:dolby_decoder47|CH1A[27]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[164] -to "LJ_par:dolby_decoder47|CH1A[28]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[165] -to "LJ_par:dolby_decoder47|CH1A[29]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[166] -to "LJ_par:dolby_decoder47|CH1A[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[167] -to "LJ_par:dolby_decoder47|CH1A[30]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[168] -to "LJ_par:dolby_decoder47|CH1A[31]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[169] -to "LJ_par:dolby_decoder47|CH1A[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[170] -to "LJ_par:dolby_decoder47|CH1A[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[171] -to "LJ_par:dolby_decoder47|CH1A[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[172] -to "LJ_par:dolby_decoder47|CH1A[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[173] -to "LJ_par:dolby_decoder47|CH1A[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[174] -to "LJ_par:dolby_decoder47|CH1A[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[175] -to "LJ_par:dolby_decoder47|CH1A[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[176] -to "LJ_par:dolby_decoder47|CH1B[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[177] -to "LJ_par:dolby_decoder47|CH1B[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[178] -to "LJ_par:dolby_decoder47|CH1B[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[179] -to "LJ_par:dolby_decoder47|CH1B[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[180] -to "LJ_par:dolby_decoder47|CH1B[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[181] -to "LJ_par:dolby_decoder47|CH1B[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[182] -to "LJ_par:dolby_decoder47|CH1B[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[183] -to "LJ_par:dolby_decoder47|CH1B[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[184] -to "LJ_par:dolby_decoder47|CH1B[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[185] -to "LJ_par:dolby_decoder47|CH1B[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[186] -to "LJ_par:dolby_decoder47|CH1B[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[187] -to "LJ_par:dolby_decoder47|CH1B[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[188] -to "LJ_par:dolby_decoder47|CH1B[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[189] -to "LJ_par:dolby_decoder47|CH1B[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[190] -to "LJ_par:dolby_decoder47|CH1B[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[191] -to "LJ_par:dolby_decoder47|CH1B[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[192] -to "LJ_par:dolby_decoder47|CH1B[24]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[193] -to "LJ_par:dolby_decoder47|CH1B[25]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[194] -to "LJ_par:dolby_decoder47|CH1B[26]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[195] -to "LJ_par:dolby_decoder47|CH1B[27]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[196] -to "LJ_par:dolby_decoder47|CH1B[28]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[197] -to "LJ_par:dolby_decoder47|CH1B[29]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[198] -to "LJ_par:dolby_decoder47|CH1B[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[199] -to "LJ_par:dolby_decoder47|CH1B[30]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[200] -to "LJ_par:dolby_decoder47|CH1B[31]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[201] -to "LJ_par:dolby_decoder47|CH1B[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[202] -to "LJ_par:dolby_decoder47|CH1B[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[203] -to "LJ_par:dolby_decoder47|CH1B[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[204] -to "LJ_par:dolby_decoder47|CH1B[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[205] -to "LJ_par:dolby_decoder47|CH1B[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[206] -to "LJ_par:dolby_decoder47|CH1B[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[207] -to "LJ_par:dolby_decoder47|CH1B[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[208] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[209] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[210] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[211] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[212] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[213] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[214] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[215] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[216] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[217] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[218] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[219] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[220] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[221] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[222] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[223] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[224] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[225] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[226] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[227] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[228] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[229] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[230] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[231] -to "par_sel_1of2:par_sel_1of2_aesE12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[232] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[233] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[234] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[235] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[236] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[237] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[238] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[239] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[240] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[241] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[242] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[243] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[244] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[245] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[246] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[247] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[248] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[249] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[250] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[251] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[252] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[253] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[254] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[255] -to "par_sel_1of2:par_sel_1of2_aesE12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[256] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[257] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[258] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[259] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[260] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[261] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[262] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[263] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[264] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[265] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[266] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[267] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[268] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[269] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[270] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[271] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[272] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[273] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[274] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[275] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[276] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[277] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[278] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[279] -to "par_sel_1of2:par_sel_1of2_aesE12|audio3[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[280] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[281] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[282] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[283] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[284] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[285] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[286] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[287] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[288] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[289] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[290] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[291] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[292] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[293] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[294] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[295] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[296] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[297] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[298] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[299] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[300] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[301] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[302] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[303] -to "par_sel_1of2:par_sel_1of2_aesE12|audio4[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[304] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[305] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[306] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[307] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[308] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[309] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[310] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[311] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[312] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[313] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[314] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[315] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[316] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[317] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[318] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[319] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[320] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[321] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[322] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[323] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[324] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[325] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[326] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[327] -to "par_sel_1of2:par_sel_1of2_aesE12|audioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[328] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[329] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[330] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[331] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[332] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[333] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[334] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[335] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[336] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[337] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[338] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[339] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[340] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[341] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[342] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[343] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[344] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[345] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[346] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[347] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[348] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[349] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[350] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[351] -to "par_sel_1of2:par_sel_1of2_aesE12|audioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[352] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[353] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[354] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[355] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[356] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[357] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[358] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[359] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[360] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[361] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[362] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[363] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[364] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[365] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[366] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[367] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[368] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[369] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[370] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[371] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[372] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[373] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[374] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[375] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[376] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[377] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[378] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[379] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[380] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[381] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[382] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[383] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[384] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[385] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[386] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[387] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[388] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[389] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[390] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[391] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[392] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[393] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[394] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[395] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[396] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[397] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[398] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[399] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[400] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[401] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[402] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[403] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[404] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[405] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[406] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[407] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[408] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[409] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[410] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[411] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[412] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[413] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[414] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[415] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[416] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[417] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[418] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[419] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[420] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[421] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[422] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[423] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio3[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[424] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[425] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[426] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[427] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[428] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[429] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[430] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[431] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[432] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[433] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[434] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[435] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[436] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[437] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[438] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[439] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[440] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[441] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[442] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[443] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[444] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[445] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[446] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[447] -to "par_sel_1of2:par_sel_1of2_sdiE12|audio4[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[448] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[449] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[450] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[451] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[452] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[453] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[454] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[455] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[456] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[457] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[458] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[459] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[460] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[461] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[462] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[463] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[464] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[465] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[466] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[467] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[468] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[469] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[470] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[471] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[472] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[473] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[474] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[475] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[476] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[477] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[478] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[479] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[480] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[481] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[482] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[483] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[484] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[485] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[486] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[487] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[488] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[489] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[490] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[491] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[492] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[493] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[494] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[495] -to "par_sel_1of2:par_sel_1of2_sdiE12|audioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[496] -to "par_sel_1of2:par_sel_1of2_sdiE12|reset_n" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[497] -to "par_sel_1of2:par_sel_1of2_sdiE12|sel" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[498] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[499] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[500] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[501] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[502] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[503] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[504] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[505] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[506] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[507] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[508] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[509] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[510] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[511] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[512] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[513] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[514] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[515] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[516] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[517] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[518] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[519] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[520] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[521] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioA[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[522] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[523] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[524] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[525] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[526] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[527] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[528] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[529] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[530] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[531] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[532] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[533] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[534] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[535] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[536] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[537] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[538] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[539] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[540] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[541] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[542] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[543] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[544] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[545] -to "par_sel_1of8:par_sel_1of8_dolby1|parAudioB[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[546] -to "par_ser_lj:dolby_decoder1|audio1[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[547] -to "par_ser_lj:dolby_decoder1|audio1[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[548] -to "par_ser_lj:dolby_decoder1|audio1[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[549] -to "par_ser_lj:dolby_decoder1|audio1[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[550] -to "par_ser_lj:dolby_decoder1|audio1[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[551] -to "par_ser_lj:dolby_decoder1|audio1[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[552] -to "par_ser_lj:dolby_decoder1|audio1[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[553] -to "par_ser_lj:dolby_decoder1|audio1[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[554] -to "par_ser_lj:dolby_decoder1|audio1[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[555] -to "par_ser_lj:dolby_decoder1|audio1[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[556] -to "par_ser_lj:dolby_decoder1|audio1[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[557] -to "par_ser_lj:dolby_decoder1|audio1[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[558] -to "par_ser_lj:dolby_decoder1|audio1[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[559] -to "par_ser_lj:dolby_decoder1|audio1[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[560] -to "par_ser_lj:dolby_decoder1|audio1[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[561] -to "par_ser_lj:dolby_decoder1|audio1[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[562] -to "par_ser_lj:dolby_decoder1|audio1[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[563] -to "par_ser_lj:dolby_decoder1|audio1[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[564] -to "par_ser_lj:dolby_decoder1|audio1[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[565] -to "par_ser_lj:dolby_decoder1|audio1[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[566] -to "par_ser_lj:dolby_decoder1|audio1[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[567] -to "par_ser_lj:dolby_decoder1|audio1[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[568] -to "par_ser_lj:dolby_decoder1|audio1[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[569] -to "par_ser_lj:dolby_decoder1|audio1[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[570] -to "par_ser_lj:dolby_decoder1|audio2[0]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[571] -to "par_ser_lj:dolby_decoder1|audio2[10]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[572] -to "par_ser_lj:dolby_decoder1|audio2[11]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[573] -to "par_ser_lj:dolby_decoder1|audio2[12]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[574] -to "par_ser_lj:dolby_decoder1|audio2[13]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[575] -to "par_ser_lj:dolby_decoder1|audio2[14]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[576] -to "par_ser_lj:dolby_decoder1|audio2[15]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[577] -to "par_ser_lj:dolby_decoder1|audio2[16]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[578] -to "par_ser_lj:dolby_decoder1|audio2[17]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[579] -to "par_ser_lj:dolby_decoder1|audio2[18]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[580] -to "par_ser_lj:dolby_decoder1|audio2[19]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[581] -to "par_ser_lj:dolby_decoder1|audio2[1]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[582] -to "par_ser_lj:dolby_decoder1|audio2[20]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[583] -to "par_ser_lj:dolby_decoder1|audio2[21]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[584] -to "par_ser_lj:dolby_decoder1|audio2[22]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[585] -to "par_ser_lj:dolby_decoder1|audio2[23]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[586] -to "par_ser_lj:dolby_decoder1|audio2[2]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[587] -to "par_ser_lj:dolby_decoder1|audio2[3]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[588] -to "par_ser_lj:dolby_decoder1|audio2[4]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[589] -to "par_ser_lj:dolby_decoder1|audio2[5]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[590] -to "par_ser_lj:dolby_decoder1|audio2[6]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[591] -to "par_ser_lj:dolby_decoder1|audio2[7]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[592] -to "par_ser_lj:dolby_decoder1|audio2[8]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[593] -to "par_ser_lj:dolby_decoder1|audio2[9]" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_clk -to "i2sx4_aes:i2sx4_aes_inst|mclk" -section_id aes
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_clk -to "I2S_48_par_ser_reva:I2S_48_par_ser_reva_inst12|lrclk" -section_id audio
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[0] -to "Egress:Egress_inst|h_switch_SD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[1] -to "Egress:Egress_inst|hanc_switch_HD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[2] -to "Egress:Egress_inst|hblanking_HD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[3] -to "Egress:Egress_inst|horizontal" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[4] -to "Egress:Egress_inst|resethd" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[5] -to "Egress:Egress_inst|sd_hd" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[6] -to "Egress:Egress_inst|sd_hd_out_c[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[7] -to "Egress:Egress_inst|sd_hd_out_c[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[8] -to "Egress:Egress_inst|sd_hd_out_c[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[9] -to "Egress:Egress_inst|sd_hd_out_c[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[10] -to "Egress:Egress_inst|sd_hd_out_c[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[11] -to "Egress:Egress_inst|sd_hd_out_c[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[12] -to "Egress:Egress_inst|sd_hd_out_c[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[13] -to "Egress:Egress_inst|sd_hd_out_c[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[14] -to "Egress:Egress_inst|sd_hd_out_c[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[15] -to "Egress:Egress_inst|sd_hd_out_c[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[16] -to "Egress:Egress_inst|sd_hd_out_y[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[17] -to "Egress:Egress_inst|sd_hd_out_y[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[18] -to "Egress:Egress_inst|sd_hd_out_y[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[19] -to "Egress:Egress_inst|sd_hd_out_y[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[20] -to "Egress:Egress_inst|sd_hd_out_y[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[21] -to "Egress:Egress_inst|sd_hd_out_y[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[22] -to "Egress:Egress_inst|sd_hd_out_y[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[23] -to "Egress:Egress_inst|sd_hd_out_y[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[24] -to "Egress:Egress_inst|sd_hd_out_y[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[25] -to "Egress:Egress_inst|sd_hd_out_y[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[26] -to "Egress:Egress_inst|video_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[27] -to "Egress:Egress_inst|video_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[28] -to "Egress:Egress_inst|video_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[29] -to "Egress:Egress_inst|video_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[30] -to "Egress:Egress_inst|video_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[31] -to "Egress:Egress_inst|video_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[32] -to "Egress:Egress_inst|video_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[33] -to "Egress:Egress_inst|video_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[34] -to "Egress:Egress_inst|video_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[35] -to "Egress:Egress_inst|video_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[0] -to "Egress:Egress_inst|h_switch_SD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[1] -to "Egress:Egress_inst|hanc_switch_HD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[2] -to "Egress:Egress_inst|hblanking_HD" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[3] -to "Egress:Egress_inst|horizontal" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[4] -to "Egress:Egress_inst|resethd" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[5] -to "Egress:Egress_inst|sd_hd" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[6] -to "Egress:Egress_inst|sd_hd_out_c[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[7] -to "Egress:Egress_inst|sd_hd_out_c[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[8] -to "Egress:Egress_inst|sd_hd_out_c[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[9] -to "Egress:Egress_inst|sd_hd_out_c[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[10] -to "Egress:Egress_inst|sd_hd_out_c[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[11] -to "Egress:Egress_inst|sd_hd_out_c[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[12] -to "Egress:Egress_inst|sd_hd_out_c[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[13] -to "Egress:Egress_inst|sd_hd_out_c[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[14] -to "Egress:Egress_inst|sd_hd_out_c[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[15] -to "Egress:Egress_inst|sd_hd_out_c[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[16] -to "Egress:Egress_inst|sd_hd_out_y[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[17] -to "Egress:Egress_inst|sd_hd_out_y[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[18] -to "Egress:Egress_inst|sd_hd_out_y[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[19] -to "Egress:Egress_inst|sd_hd_out_y[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[20] -to "Egress:Egress_inst|sd_hd_out_y[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[21] -to "Egress:Egress_inst|sd_hd_out_y[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[22] -to "Egress:Egress_inst|sd_hd_out_y[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[23] -to "Egress:Egress_inst|sd_hd_out_y[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[24] -to "Egress:Egress_inst|sd_hd_out_y[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[25] -to "Egress:Egress_inst|sd_hd_out_y[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[26] -to "Egress:Egress_inst|video_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[27] -to "Egress:Egress_inst|video_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[28] -to "Egress:Egress_inst|video_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[29] -to "Egress:Egress_inst|video_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[30] -to "Egress:Egress_inst|video_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[31] -to "Egress:Egress_inst|video_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[32] -to "Egress:Egress_inst|video_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[33] -to "Egress:Egress_inst|video_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[34] -to "Egress:Egress_inst|video_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[35] -to "Egress:Egress_inst|video_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[36] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[37] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[38] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[39] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[40] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[41] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[42] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[43] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[44] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[45] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[46] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[47] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[48] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[49] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[50] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[51] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[52] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[53] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[54] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[55] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[56] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|h_blank" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[57] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[58] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[59] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[60] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[61] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[62] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[63] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[64] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[65] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[66] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[67] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[68] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[69] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[70] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[71] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[72] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[73] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[74] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[75] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[76] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[77] -to ICS662_SEL3 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[78] -to "IngressVideo:IngressVideo_inst|audio1[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[79] -to "IngressVideo:IngressVideo_inst|audio1[10]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[80] -to "IngressVideo:IngressVideo_inst|audio1[11]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[81] -to "IngressVideo:IngressVideo_inst|audio1[12]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[82] -to "IngressVideo:IngressVideo_inst|audio1[13]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[83] -to "IngressVideo:IngressVideo_inst|audio1[14]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[84] -to "IngressVideo:IngressVideo_inst|audio1[15]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[85] -to "IngressVideo:IngressVideo_inst|audio1[16]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[86] -to "IngressVideo:IngressVideo_inst|audio1[17]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[87] -to "IngressVideo:IngressVideo_inst|audio1[18]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[88] -to "IngressVideo:IngressVideo_inst|audio1[19]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[89] -to "IngressVideo:IngressVideo_inst|audio1[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[90] -to "IngressVideo:IngressVideo_inst|audio1[20]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[91] -to "IngressVideo:IngressVideo_inst|audio1[21]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[92] -to "IngressVideo:IngressVideo_inst|audio1[22]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[93] -to "IngressVideo:IngressVideo_inst|audio1[23]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[94] -to "IngressVideo:IngressVideo_inst|audio1[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[95] -to "IngressVideo:IngressVideo_inst|audio1[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[96] -to "IngressVideo:IngressVideo_inst|audio1[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[97] -to "IngressVideo:IngressVideo_inst|audio1[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[98] -to "IngressVideo:IngressVideo_inst|audio1[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[99] -to "IngressVideo:IngressVideo_inst|audio1[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[100] -to "IngressVideo:IngressVideo_inst|audio1[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[101] -to "IngressVideo:IngressVideo_inst|audio1[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[102] -to RECEIVER_DOUT[0] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[103] -to RECEIVER_DOUT[10] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[104] -to RECEIVER_DOUT[11] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[105] -to RECEIVER_DOUT[12] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[106] -to RECEIVER_DOUT[13] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[107] -to RECEIVER_DOUT[14] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[108] -to RECEIVER_DOUT[15] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[109] -to RECEIVER_DOUT[16] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[110] -to RECEIVER_DOUT[17] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[111] -to RECEIVER_DOUT[18] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[112] -to RECEIVER_DOUT[19] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[113] -to RECEIVER_DOUT[1] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[114] -to RECEIVER_DOUT[2] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[115] -to RECEIVER_DOUT[3] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[116] -to RECEIVER_DOUT[4] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[117] -to RECEIVER_DOUT[5] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[118] -to RECEIVER_DOUT[6] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[119] -to RECEIVER_DOUT[7] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[120] -to RECEIVER_DOUT[8] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[121] -to RECEIVER_DOUT[9] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[122] -to SERIALIZER_DIN[0] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[123] -to SERIALIZER_DIN[10] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[124] -to SERIALIZER_DIN[11] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[125] -to SERIALIZER_DIN[12] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[126] -to SERIALIZER_DIN[13] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[127] -to SERIALIZER_DIN[14] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[128] -to SERIALIZER_DIN[15] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[129] -to SERIALIZER_DIN[16] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[130] -to SERIALIZER_DIN[17] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[131] -to SERIALIZER_DIN[18] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[132] -to SERIALIZER_DIN[19] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[133] -to SERIALIZER_DIN[1] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[134] -to SERIALIZER_DIN[2] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[135] -to SERIALIZER_DIN[3] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[136] -to SERIALIZER_DIN[4] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[137] -to SERIALIZER_DIN[5] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[138] -to SERIALIZER_DIN[6] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[139] -to SERIALIZER_DIN[7] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[140] -to SERIALIZER_DIN[8] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[141] -to SERIALIZER_DIN[9] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[142] -to SERIALIZER_H -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[143] -to TP2 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[144] -to TP4 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[145] -to TP6 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_trigger_in[146] -to "det1001:det1001_inst|out1" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[36] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[37] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[38] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[39] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[40] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[41] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[42] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[43] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[44] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[45] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_in[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[46] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[47] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[48] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[49] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[50] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[51] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[52] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[53] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[54] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[55] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|c_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[56] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|h_blank" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[57] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[58] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[59] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[60] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[61] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[62] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[63] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[64] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[65] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[66] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_in[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[67] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[68] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[69] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[70] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[71] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[72] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[73] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[74] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[75] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[76] -to "EgressVideo_AudioPowerMeter:EgressVideo_AudioPowerMeter_inst|y_data_out[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[77] -to ICS662_SEL3 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[78] -to "IngressVideo:IngressVideo_inst|audio1[0]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[79] -to "IngressVideo:IngressVideo_inst|audio1[10]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[80] -to "IngressVideo:IngressVideo_inst|audio1[11]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[81] -to "IngressVideo:IngressVideo_inst|audio1[12]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[82] -to "IngressVideo:IngressVideo_inst|audio1[13]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[83] -to "IngressVideo:IngressVideo_inst|audio1[14]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[84] -to "IngressVideo:IngressVideo_inst|audio1[15]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[85] -to "IngressVideo:IngressVideo_inst|audio1[16]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[86] -to "IngressVideo:IngressVideo_inst|audio1[17]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[87] -to "IngressVideo:IngressVideo_inst|audio1[18]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[88] -to "IngressVideo:IngressVideo_inst|audio1[19]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[89] -to "IngressVideo:IngressVideo_inst|audio1[1]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[90] -to "IngressVideo:IngressVideo_inst|audio1[20]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[91] -to "IngressVideo:IngressVideo_inst|audio1[21]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[92] -to "IngressVideo:IngressVideo_inst|audio1[22]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[93] -to "IngressVideo:IngressVideo_inst|audio1[23]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[94] -to "IngressVideo:IngressVideo_inst|audio1[2]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[95] -to "IngressVideo:IngressVideo_inst|audio1[3]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[96] -to "IngressVideo:IngressVideo_inst|audio1[4]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[97] -to "IngressVideo:IngressVideo_inst|audio1[5]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[98] -to "IngressVideo:IngressVideo_inst|audio1[6]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[99] -to "IngressVideo:IngressVideo_inst|audio1[7]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[100] -to "IngressVideo:IngressVideo_inst|audio1[8]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[101] -to "IngressVideo:IngressVideo_inst|audio1[9]" -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[102] -to RECEIVER_DOUT[0] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[103] -to RECEIVER_DOUT[10] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[104] -to RECEIVER_DOUT[11] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[105] -to RECEIVER_DOUT[12] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[106] -to RECEIVER_DOUT[13] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[107] -to RECEIVER_DOUT[14] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[108] -to RECEIVER_DOUT[15] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[109] -to RECEIVER_DOUT[16] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[110] -to RECEIVER_DOUT[17] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[111] -to RECEIVER_DOUT[18] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[112] -to RECEIVER_DOUT[19] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[113] -to RECEIVER_DOUT[1] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[114] -to RECEIVER_DOUT[2] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[115] -to RECEIVER_DOUT[3] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[116] -to RECEIVER_DOUT[4] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[117] -to RECEIVER_DOUT[5] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[118] -to RECEIVER_DOUT[6] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[119] -to RECEIVER_DOUT[7] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[120] -to RECEIVER_DOUT[8] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[121] -to RECEIVER_DOUT[9] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[122] -to SERIALIZER_DIN[0] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[123] -to SERIALIZER_DIN[10] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[124] -to SERIALIZER_DIN[11] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[125] -to SERIALIZER_DIN[12] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[126] -to SERIALIZER_DIN[13] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[127] -to SERIALIZER_DIN[14] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[128] -to SERIALIZER_DIN[15] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[129] -to SERIALIZER_DIN[16] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[130] -to SERIALIZER_DIN[17] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[131] -to SERIALIZER_DIN[18] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[132] -to SERIALIZER_DIN[19] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[133] -to SERIALIZER_DIN[1] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[134] -to SERIALIZER_DIN[2] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[135] -to SERIALIZER_DIN[3] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[136] -to SERIALIZER_DIN[4] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[137] -to SERIALIZER_DIN[5] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[138] -to SERIALIZER_DIN[6] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[139] -to SERIALIZER_DIN[7] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[140] -to SERIALIZER_DIN[8] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[141] -to SERIALIZER_DIN[9] -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[142] -to SERIALIZER_H -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[143] -to TP2 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[144] -to TP4 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[145] -to TP6 -section_id receiverpclk
	set_instance_assignment -name CONNECT_TO_SLD_NODE_ENTITY_PORT acq_data_in[146] -to "det1001:det1001_inst|out1" -section_id receiverpclk

	# Commit assignments
	export_assignments

	# Close project
	if {$need_to_close_project} {
		project_close
	}
}
