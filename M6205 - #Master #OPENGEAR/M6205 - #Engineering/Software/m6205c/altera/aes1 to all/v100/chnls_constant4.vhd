LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--detect IEC61934/smpte337m compressed audio synch
--0x0000/0x0000/0x0000/0x0000/0xf872/0x4e1f
ENTITY chnls_constant4 IS
	
	PORT
	(
		
		chnls				: OUT	STD_LOGIC_VECTOR(4 DOWNTO 0)
		
		
	);
END chnls_constant4;


ARCHITECTURE a OF chnls_constant4 IS
	
	constant constant_out	:STD_LOGIC_VECTOR(4 DOWNTO 0):="01000";--"01100";
	
BEGIN

	
chnls<=constant_out;

	
END a;
