LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--sift out 200 bits, 192 external status inputs and 8 for ID'10101010'
ENTITY shifter_out_192bit IS
		PORT(
		shift_data			: in STD_LOGIC_VECTOR(191 DOWNTO 0);
		data_out			: out	STD_LOGIC;
		strobe			  	: in STD_LOGIC;
		SCLK				: in	STD_LOGIC);
		
END shifter_out_192bit;

ARCHITECTURE a OF shifter_out_192bit IS
		signal shifter  : STD_LOGIC_VECTOR(199 DOWNTO 0);
				
		begin
		
	process (SCLK,strobe)
		BEGIN
		if strobe='1' then
		
		shifter(191 DOWNTO 0)<=shift_data(191 DOWNTO 0);
		shifter(199 DOWNTO 192)<="10101010";
		
		elsif rising_edge(SCLK) THEN
		shifter(199 DOWNTO 1)<=shifter(198 DOWNTO 0);
		data_out<=shifter(199);
		end if; 
		
	end process;
END a;
