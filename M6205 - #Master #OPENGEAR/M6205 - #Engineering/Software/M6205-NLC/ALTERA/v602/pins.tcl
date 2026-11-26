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
# File: pins.tcl
# Generated on: Wed Oct 06 15:34:57 2010

# Load Quartus II Tcl Project package

	set_global_assignment -name FAMILY "Cyclone II"
	set_global_assignment -name DEVICE EP2C35F484C6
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




