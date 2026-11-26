LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY constant10 IS
	
	PORT
	(
		
		output10				: OUT	STD_LOGIC_VECTOR(9 DOWNTO 0)
		
		
	);
END constant10;


ARCHITECTURE a OF constant10 IS
	
	constant constant_out	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0001000000";
	
BEGIN

	
output10<=constant_out;

	
END a;
