LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY constant24_aaaaaa IS
	
	PORT
	(
		
		output24				: OUT	STD_LOGIC_VECTOR(23 DOWNTO 0)
		
		
	);
END constant24_aaaaaa;


ARCHITECTURE a OF constant24_aaaaaa IS
	
	constant constant_out	:STD_LOGIC_VECTOR(23 DOWNTO 0):=x"aaaaaa";
	
BEGIN

	
output24<=constant_out;

	
END a;
