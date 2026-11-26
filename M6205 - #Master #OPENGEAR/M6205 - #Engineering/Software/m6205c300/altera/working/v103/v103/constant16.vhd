LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--detect IEC61934/smpte337m compressed audio synch
--0x0000/0x0000/0x0000/0x0000/0xf872/0x4e1f
ENTITY constant16 IS
	
	PORT
	(
		
		output2				: OUT	STD_LOGIC_VECTOR(15 DOWNTO 0)
		
		
	);
END constant16;


ARCHITECTURE a OF constant16 IS
	
	constant constant_out	:STD_LOGIC_VECTOR(15 DOWNTO 0):=x"ffff";
	
BEGIN

	
output2<=constant_out;

	
END a;
