LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY uart_clock_gen IS
		
		PORT(
		clock					: in	STD_LOGIC;
		--data					: in	STD_LOGIC;
		--hd_lock					: in	STD_LOGIC;
		clock_out				: out	STD_LOGIC
		
		);
END uart_clock_gen;

ARCHITECTURE a OF uart_clock_gen IS
	
		
		SIGNAL counter1 : STD_LOGIC_VECTOR(3 DOWNTO 0);--
		
BEGIN
	process (clock)
	BEGIN
	
		
		if rising_edge(clock) THEN	
			counter1<=counter1+1;
			
		end if;
		
	end process;
	clock_out<=counter1(2);
END a;


		