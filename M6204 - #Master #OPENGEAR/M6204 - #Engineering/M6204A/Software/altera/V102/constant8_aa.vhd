LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY constant8_aa IS
	
	PORT
	(
		
		output1				: OUT	STD_LOGIC_VECTOR(7 DOWNTO 0)
		
		
	);
END constant8_aa;


ARCHITECTURE a OF constant8_aa IS
	
	constant constant_out	:STD_LOGIC_VECTOR(7 DOWNTO 0):=x"aa";
	
BEGIN

	
output1<=constant_out;

	
END a;
