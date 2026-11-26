LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sel4_1 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		in3			: in	STD_LOGIC;
		in4			: in	STD_LOGIC;
		
		sel			: in	STD_LOGIC_vector(1 downto 0);
		
		out1		: out	STD_LOGIC);
		
END sel4_1;

ARCHITECTURE a OF sel4_1 IS

	
BEGIN
	
	with sel select
		out1<=in1 when "00",
				in2 when "01",		
					in3 when "10",		
						in4 when "11";								
				
	
END a;	