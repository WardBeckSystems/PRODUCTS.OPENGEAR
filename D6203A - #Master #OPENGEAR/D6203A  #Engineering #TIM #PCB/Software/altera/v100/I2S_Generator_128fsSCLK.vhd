LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_Generator_128fsSCLK IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		FSYNCH				: out	STD_LOGIC;
		SCLK_128fs			: out	STD_LOGIC);
		
END I2S_Generator_128fsSCLK;

ARCHITECTURE a OF I2S_Generator_128fsSCLK IS
	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (FS256X,reset)
	BEGIN
	
	IF rising_edge(FS256X) THEN
		if reset='0' then
		counter<="00000000";
		else
			 counter<=counter+1;
			if counter(7)='1' then
			FSYNCH<='1';
			else
			FSYNCH<='0';
		end if;
	end if;
		if counter(0)='1' then
		SCLK_128fs<='1';
		else
		SCLK_128fs<='0';
		end if;
	end if;
	end process;
	
END a;
