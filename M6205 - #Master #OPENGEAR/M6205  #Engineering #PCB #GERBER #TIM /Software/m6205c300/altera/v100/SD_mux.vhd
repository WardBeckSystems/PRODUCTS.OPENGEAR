-- Copyright (C) 1991-2008 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- PROGRAM "Quartus II"
-- VERSION "Version 8.0 Build 231 07/10/2008 Service Pack 1 SJ Web Edition"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY SD_mux IS 
	port
	(
		reset :  IN  STD_LOGIC;
		audio_clock :  IN  STD_LOGIC;
		pclk_in :  IN  STD_LOGIC;
		h_blanking :  IN  STD_LOGIC;
		z :  IN  STD_LOGIC;
		pal_lock :  IN  STD_LOGIC;
		ch1sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch2sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch3sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch4sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch5sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch6sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch7sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		ch8sd :  IN  STD_LOGIC_VECTOR(23 downto 0);
		line :  IN  STD_LOGIC_VECTOR(9 downto 0);
		ancillary_data :  OUT  STD_LOGIC_VECTOR(9 downto 0)
	);
END SD_mux;

ARCHITECTURE bdf_type OF SD_mux IS 

component vc_272m_291mo
	PORT(reset_n : IN STD_LOGIC;
		 audio_clk : IN STD_LOGIC;
		 ch1_V : IN STD_LOGIC;
		 ch1_U : IN STD_LOGIC;
		 ch1_C : IN STD_LOGIC;
		 ch1_Z : IN STD_LOGIC;
		 ch2_V : IN STD_LOGIC;
		 ch2_U : IN STD_LOGIC;
		 ch2_C : IN STD_LOGIC;
		 ch2_Z : IN STD_LOGIC;
		 ch3_V : IN STD_LOGIC;
		 ch3_U : IN STD_LOGIC;
		 ch3_C : IN STD_LOGIC;
		 ch3_Z : IN STD_LOGIC;
		 ch4_V : IN STD_LOGIC;
		 ch4_U : IN STD_LOGIC;
		 ch4_C : IN STD_LOGIC;
		 ch4_Z : IN STD_LOGIC;
		 ch5_V : IN STD_LOGIC;
		 ch5_U : IN STD_LOGIC;
		 ch5_C : IN STD_LOGIC;
		 ch5_Z : IN STD_LOGIC;
		 ch6_V : IN STD_LOGIC;
		 ch6_U : IN STD_LOGIC;
		 ch6_C : IN STD_LOGIC;
		 ch6_Z : IN STD_LOGIC;
		 ch7_V : IN STD_LOGIC;
		 ch7_U : IN STD_LOGIC;
		 ch7_C : IN STD_LOGIC;
		 ch7_Z : IN STD_LOGIC;
		 ch8_V : IN STD_LOGIC;
		 ch8_U : IN STD_LOGIC;
		 ch8_C : IN STD_LOGIC;
		 ch8_Z : IN STD_LOGIC;
		 ch9_V : IN STD_LOGIC;
		 ch9_U : IN STD_LOGIC;
		 ch9_C : IN STD_LOGIC;
		 ch9_Z : IN STD_LOGIC;
		 ch10_V : IN STD_LOGIC;
		 ch10_U : IN STD_LOGIC;
		 ch10_C : IN STD_LOGIC;
		 ch10_Z : IN STD_LOGIC;
		 ch11_V : IN STD_LOGIC;
		 ch11_U : IN STD_LOGIC;
		 ch11_C : IN STD_LOGIC;
		 ch11_Z : IN STD_LOGIC;
		 ch12_V : IN STD_LOGIC;
		 ch12_U : IN STD_LOGIC;
		 ch12_C : IN STD_LOGIC;
		 ch12_Z : IN STD_LOGIC;
		 ch13_V : IN STD_LOGIC;
		 ch13_U : IN STD_LOGIC;
		 ch13_C : IN STD_LOGIC;
		 ch13_Z : IN STD_LOGIC;
		 ch14_V : IN STD_LOGIC;
		 ch14_U : IN STD_LOGIC;
		 ch14_C : IN STD_LOGIC;
		 ch14_Z : IN STD_LOGIC;
		 ch15_V : IN STD_LOGIC;
		 ch15_U : IN STD_LOGIC;
		 ch15_C : IN STD_LOGIC;
		 ch15_Z : IN STD_LOGIC;
		 ch16_V : IN STD_LOGIC;
		 ch16_U : IN STD_LOGIC;
		 ch16_C : IN STD_LOGIC;
		 ch16_Z : IN STD_LOGIC;
		 video_clk : IN STD_LOGIC;
		 p625 : IN STD_LOGIC;
		 p24bit : IN STD_LOGIC;
		 hblanking : IN STD_LOGIC;
		 active_channels : IN STD_LOGIC_VECTOR(4 downto 0);
		 ch10 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch11 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch12 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch13 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch14 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch15 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch16 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch1_ : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch2 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch3 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch4 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch5 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch6 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch7 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch8 : IN STD_LOGIC_VECTOR(23 downto 0);
		 ch9 : IN STD_LOGIC_VECTOR(23 downto 0);
		 line : IN STD_LOGIC_VECTOR(9 downto 0);
		 audio_fifos_or_full : OUT STD_LOGIC;
		 mini_fifos_or_full : OUT STD_LOGIC;
		 audio_fifos_and_empty : OUT STD_LOGIC;
		 mini_fifos_and_empty : OUT STD_LOGIC;
		 output_packet_on_this_line : OUT STD_LOGIC;
		 ancillary_data : OUT STD_LOGIC_VECTOR(9 downto 0);
		 packet_state : OUT STD_LOGIC_VECTOR(4 downto 0)
	);
end component;

component chnls_constant4
	PORT(		 chnls : OUT STD_LOGIC_VECTOR(4 downto 0)
	);
end component;

signal	SYNTHESIZED_WIRE_26 :  STD_LOGIC;
signal	SYNTHESIZED_WIRE_24 :  STD_LOGIC;
signal	SYNTHESIZED_WIRE_25 :  STD_LOGIC_VECTOR(4 downto 0);


BEGIN 
SYNTHESIZED_WIRE_26 <= '0';
SYNTHESIZED_WIRE_24 <= '1';



b2v_inst : vc_272m_291mo
PORT MAP(reset_n => reset,
		 audio_clk => audio_clock,
		 ch1_V => SYNTHESIZED_WIRE_26,
		 ch1_U => SYNTHESIZED_WIRE_26,
		 ch1_C => SYNTHESIZED_WIRE_26,
		 ch1_Z => z,
		 ch2_V => SYNTHESIZED_WIRE_26,
		 ch2_U => SYNTHESIZED_WIRE_26,
		 ch2_C => SYNTHESIZED_WIRE_26,
		 ch2_Z => z,
		 ch3_V => SYNTHESIZED_WIRE_26,
		 ch3_U => SYNTHESIZED_WIRE_26,
		 ch3_C => SYNTHESIZED_WIRE_26,
		 ch3_Z => z,
		 ch4_V => SYNTHESIZED_WIRE_26,
		 ch4_U => SYNTHESIZED_WIRE_26,
		 ch4_C => SYNTHESIZED_WIRE_26,
		 ch4_Z => z,
		 ch5_V => SYNTHESIZED_WIRE_26,
		 ch5_U => SYNTHESIZED_WIRE_26,
		 ch5_C => SYNTHESIZED_WIRE_26,
		 ch5_Z => z,
		 ch6_V => SYNTHESIZED_WIRE_26,
		 ch6_U => SYNTHESIZED_WIRE_26,
		 ch6_C => SYNTHESIZED_WIRE_26,
		 ch6_Z => z,
		 ch7_V => SYNTHESIZED_WIRE_26,
		 ch7_U => SYNTHESIZED_WIRE_26,
		 ch7_C => SYNTHESIZED_WIRE_26,
		 ch7_Z => z,
		 ch8_V => SYNTHESIZED_WIRE_26,
		 ch8_U => SYNTHESIZED_WIRE_26,
		 ch8_C => SYNTHESIZED_WIRE_26,
		 ch8_Z => z,
		 video_clk => pclk_in,
		 p625 => pal_lock,
		 p24bit => SYNTHESIZED_WIRE_24,
		 hblanking => h_blanking,
		 active_channels => SYNTHESIZED_WIRE_25,
		 ch1_ => ch1sd,
		 ch2 => ch2sd,
		 ch3 => ch3sd,
		 ch4 => ch4sd,
		 ch5 => ch5sd,
		 ch6 => ch6sd,
		 ch7 => ch7sd,
		 ch8 => ch8sd,
		 line => line,
		 ancillary_data => ancillary_data);


b2v_inst20 : chnls_constant4
PORT MAP(		 chnls => SYNTHESIZED_WIRE_25);




END; 