LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY sel2x1x10 IS
		PORT(
		input1			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		input2			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		sel				: IN	STD_LOGIC;
		output			: out	STD_LOGIC_VECTOR(9 DOWNTO 0));
		
END sel2x1x10;

ARCHITECTURE a OF sel2x1x10 IS
	

BEGIN
	process (sel)
	BEGIN
	
		IF sel='1' THEN
		output(9 DOWNTO 0)<=input2(9 DOWNTO 0);
		else
		output(9 DOWNTO 0)<=input1(9 DOWNTO 0);
		end if;
	
	end process;
	
END a;
