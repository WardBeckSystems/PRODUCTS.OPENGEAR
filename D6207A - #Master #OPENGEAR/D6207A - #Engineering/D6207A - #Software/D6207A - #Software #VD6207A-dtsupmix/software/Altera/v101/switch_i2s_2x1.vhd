LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch_i2s_2x1 IS
		PORT(
		lrck1			: in	STD_LOGIC;
		sclk1			: in	STD_LOGIC;
		data1		: in	STD_LOGIC;
		lrck2			: in	STD_LOGIC;
		sclk2			: in	STD_LOGIC;
		data2		: in	STD_LOGIC;
		sel			: in	STD_LOGIC;
		lrck			: out	STD_LOGIC;
		sclk			: out	STD_LOGIC;
		data		: out	STD_LOGIC);
		
END switch_i2s_2x1;

ARCHITECTURE a OF switch_i2s_2x1 IS

	
BEGIN
		
	lrck<=(lrck1 and not sel) or (lrck2 and sel);							
	sclk<=(sclk1 and not sel) or (sclk2 and sel);	
	data<=(data1 and not sel) or (data2 and sel);				
	
END a;	