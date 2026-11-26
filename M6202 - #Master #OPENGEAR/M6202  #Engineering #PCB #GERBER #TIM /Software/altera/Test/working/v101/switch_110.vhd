LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch_110 IS
		PORT(
		AES11			: in	STD_LOGIC;
		AES12			: in	STD_LOGIC;
		AES13			: in	STD_LOGIC;
		AES14			: in	STD_LOGIC;
		AES21			: in	STD_LOGIC;
		AES22			: in	STD_LOGIC;
		AES23			: in	STD_LOGIC;
		AES24			: in	STD_LOGIC;
		sel				: in	STD_LOGIC;
		
		AES_OUT1		: out	STD_LOGIC;
		AES_OUT2		: out	STD_LOGIC;
		AES_OUT3		: out	STD_LOGIC;
		AES_OUT4		: out	STD_LOGIC
		);
		
END switch_110;

ARCHITECTURE a OF switch_110 IS

	
BEGIN
		AES_OUT1<=(AES11 and not sel) or (AES21 and  sel);
		AES_OUT2<=(AES12 and not sel) or (AES22 and  sel);
		AES_OUT3<=(AES13 and not sel) or (AES23 and  sel);
		AES_OUT4<=(AES14 and not sel) or (AES24 and  sel);
		
END a;	