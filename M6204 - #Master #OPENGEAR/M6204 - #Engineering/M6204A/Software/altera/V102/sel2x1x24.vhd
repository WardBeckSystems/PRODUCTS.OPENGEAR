LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY sel2x1x24 IS
		PORT(
		input1			: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		input2			: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		sel				: IN	STD_LOGIC;
		output			: out	STD_LOGIC_VECTOR(23 DOWNTO 0));
		
END sel2x1x24;

ARCHITECTURE a OF sel2x1x24 IS
	

BEGIN
	process (sel)
	BEGIN
	
		IF sel='1' THEN
		output(23 DOWNTO 0)<=input2(23 DOWNTO 0);
		else
		output(23 DOWNTO 0)<=input1(23 DOWNTO 0);
		end if;
	
	end process;
	
END a;
