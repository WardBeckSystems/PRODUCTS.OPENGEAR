LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY AES_enable IS
		PORT(
		AES1			: in	STD_LOGIC;
		AES2			: in	STD_LOGIC;
		AES3			: in	STD_LOGIC;
		AES4			: in	STD_LOGIC;
		AES5			: in	STD_LOGIC;
		AES6			: in	STD_LOGIC;
		AES7			: in	STD_LOGIC;
		AES8			: in	STD_LOGIC;
		aes_on			: in	STD_LOGIC_vector(8 downto 1);
		
		AES_OUT1		: out	STD_LOGIC;
		AES_OUT2		: out	STD_LOGIC;
		AES_OUT3		: out	STD_LOGIC;
		AES_OUT4		: out	STD_LOGIC;
		AES_OUT5		: out	STD_LOGIC;
		AES_OUT6		: out	STD_LOGIC;
		AES_OUT7		: out	STD_LOGIC;
		AES_OUT8		: out	STD_LOGIC);
		
END AES_enable;

ARCHITECTURE a OF AES_enable IS

	
BEGIN
		AES_OUT1<=(AES1 and aes_on(1));
		AES_OUT2<=(AES2 and aes_on(2));
		
		AES_OUT3<=(AES3 and aes_on(3));
		AES_OUT4<=(AES4 and aes_on(4));
		
		AES_OUT5<=(AES5 and aes_on(5));
		AES_OUT6<=(AES6 and aes_on(6));
		
		AES_OUT7<=(AES7 and aes_on(7));
		AES_OUT8<=(AES8 and aes_on(8));
END a;	