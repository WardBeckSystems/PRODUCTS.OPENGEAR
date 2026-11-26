LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_in_128 IS
		PORT(
		data_in				: IN	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		data_out					: out	STD_LOGIC_vector(127 downto 0);
		
		shift_out			: out	STD_LOGIC);
END shift_in_128;

ARCHITECTURE a OF shift_in_128 IS
	
	SIGNAL data : STD_LOGIC_VECTOR(127 DOWNTO 0);
begin
process (clock,strobe)
	BEGIN
	IF strobe='1'  THEN
			
			data_out<=data;
						
	elsIF rising_edge(clock)  THEN
						
			data(127)<=data_in;
			data(126 downto 0)<=data(127 downto 1);	
							
			
			
			end if;
	end process;
	shift_out<=data(0);
END a;