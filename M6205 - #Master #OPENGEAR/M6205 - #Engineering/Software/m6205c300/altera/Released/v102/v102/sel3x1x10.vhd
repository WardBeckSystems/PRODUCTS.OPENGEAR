LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--note default is 1
ENTITY sel3x1x10 IS
		PORT(
		input1			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		input2			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		input3			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		sel2				: IN	STD_LOGIC;
		sel3				: IN	STD_LOGIC;
		output			: out	STD_LOGIC_VECTOR(9 DOWNTO 0));
		
END sel3x1x10;

ARCHITECTURE a OF sel3x1x10 IS
	

BEGIN
	process (sel2,sel3)
	BEGIN
	
		IF sel2='1' THEN
		output(9 DOWNTO 0)<=input2(9 DOWNTO 0);
		elsif sel3='1' THEN
			output(9 DOWNTO 0)<=input3(9 DOWNTO 0);
		else
		output(9 DOWNTO 0)<=input1(9 DOWNTO 0);
		end if;
	
	end process;
	
END a;
