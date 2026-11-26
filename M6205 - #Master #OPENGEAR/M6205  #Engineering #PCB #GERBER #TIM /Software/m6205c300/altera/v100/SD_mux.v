// Copyright (C) 1991-2008 Altera Corporation
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, Altera MegaCore Function License 
// Agreement, or other applicable license agreement, including, 
// without limitation, that your use is for the sole purpose of 
// programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the 
// applicable agreement for further details.

// PROGRAM "Quartus II"
// VERSION "Version 8.0 Build 231 07/10/2008 Service Pack 1 SJ Web Edition"

module SD_mux(
	reset,
	audio_clock,
	pclk_in,
	h_blanking,
	z,
	pal_lock,
	ch1sd,
	ch2sd,
	ch3sd,
	ch4sd,
	ch5sd,
	ch6sd,
	ch7sd,
	ch8sd,
	line,
	ancillary_data
);

input	reset;
input	audio_clock;
input	pclk_in;
input	h_blanking;
input	z;
input	pal_lock;
input	[23:0] ch1sd;
input	[23:0] ch2sd;
input	[23:0] ch3sd;
input	[23:0] ch4sd;
input	[23:0] ch5sd;
input	[23:0] ch6sd;
input	[23:0] ch7sd;
input	[23:0] ch8sd;
input	[9:0] line;
output	[9:0] ancillary_data;

wire	SYNTHESIZED_WIRE_26;
wire	SYNTHESIZED_WIRE_24;
wire	[4:0] SYNTHESIZED_WIRE_25;

assign	SYNTHESIZED_WIRE_26 = 0;
assign	SYNTHESIZED_WIRE_24 = 1;




vc_272m_291mo	b2v_inst(.reset_n(reset),
.audio_clk(audio_clock),.ch1_V(SYNTHESIZED_WIRE_26),.ch1_U(SYNTHESIZED_WIRE_26),.ch1_C(SYNTHESIZED_WIRE_26),.ch1_Z(z),.ch2_V(SYNTHESIZED_WIRE_26),.ch2_U(SYNTHESIZED_WIRE_26),.ch2_C(SYNTHESIZED_WIRE_26),.ch2_Z(z),.ch3_V(SYNTHESIZED_WIRE_26),.ch3_U(SYNTHESIZED_WIRE_26),.ch3_C(SYNTHESIZED_WIRE_26),.ch3_Z(z),.ch4_V(SYNTHESIZED_WIRE_26),.ch4_U(SYNTHESIZED_WIRE_26),.ch4_C(SYNTHESIZED_WIRE_26),.ch4_Z(z),.ch5_V(SYNTHESIZED_WIRE_26),.ch5_U(SYNTHESIZED_WIRE_26),.ch5_C(SYNTHESIZED_WIRE_26),.ch5_Z(z),.ch6_V(SYNTHESIZED_WIRE_26),.ch6_U(SYNTHESIZED_WIRE_26),.ch6_C(SYNTHESIZED_WIRE_26),.ch6_Z(z),.ch7_V(SYNTHESIZED_WIRE_26),.ch7_U(SYNTHESIZED_WIRE_26),.ch7_C(SYNTHESIZED_WIRE_26),.ch7_Z(z),.ch8_V(SYNTHESIZED_WIRE_26),.ch8_U(SYNTHESIZED_WIRE_26),.ch8_C(SYNTHESIZED_WIRE_26),.ch8_Z(z),.video_clk(pclk_in),.p625(pal_lock),.p24bit(SYNTHESIZED_WIRE_24),.hblanking(h_blanking),.active_channels(SYNTHESIZED_WIRE_25),.ch1_(ch1sd),.ch2(ch2sd),.ch3(ch3sd),.ch4(ch4sd),.ch5(ch5sd),.ch6(ch6sd),.ch7(ch7sd),.ch8(ch8sd),.line(line),.ancillary_data(ancillary_data));


chnls_constant4	b2v_inst20(.chnls(SYNTHESIZED_WIRE_25));





endmodule
