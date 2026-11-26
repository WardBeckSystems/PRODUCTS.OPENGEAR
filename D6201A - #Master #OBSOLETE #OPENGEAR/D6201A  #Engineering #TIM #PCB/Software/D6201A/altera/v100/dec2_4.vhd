LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY dec2_4 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		out1		: out	STD_LOGIC;	
		out2		: out	STD_LOGIC;
		out3		: out	STD_LOGIC;
		out4		: out	STD_LOGIC);
		
END dec2_4;

ARCHITECTURE a OF dec2_4 IS

	
BEGIN

		out1<=not( in1 and  in2);---20
		out2<=not( not in1 and  in2);
		out3<=not( in1 and not in2);		
		out4<= not(not in1 and not in2);			
	
END a;	