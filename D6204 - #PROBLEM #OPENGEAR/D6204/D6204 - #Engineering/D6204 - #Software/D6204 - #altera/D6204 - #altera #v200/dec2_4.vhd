LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY dec2_4 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		mute			: in	STD_LOGIC;
		out1		: out	STD_LOGIC;	
		out2		: out	STD_LOGIC;
		out3		: out	STD_LOGIC;
		out4		: out	STD_LOGIC);
		
END dec2_4;

ARCHITECTURE a OF dec2_4 IS

	--decoder for analog switch
	--00=reserved not used
	--01=-12 out3 is low
	--10=-18 out2 is low
	--11=-20 out1 is low to turn on switch
	--mute= no lock input, when high mute outputs by making them all high
BEGIN

		out1<=not( in1 and  in2) or  mute;---20
		out2<=not( not in1 and  in2) or  mute;
		out3<=not( in1 and not in2) or  mute;		
		out4<= not(not in1 and not in2) or mute;			
	
END a;	