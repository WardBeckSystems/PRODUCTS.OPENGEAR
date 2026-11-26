LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sw2x2x1x24 IS
		PORT(
			
		input1a				: in	STD_LOGIC_vector(23 downto 0);
		input2a				: in	STD_LOGIC_vector(23 downto 0);
		
		
		input1b				: in	STD_LOGIC_vector(23 downto 0);
		input2b				: in	STD_LOGIC_vector(23 downto 0);
		
		
		
		sel				: in	STD_LOGIC;
	
		
		out1				: out	STD_LOGIC_vector(23 downto 0);
		out2				: out	STD_LOGIC_vector(23 downto 0));
		
		
		
		
END sw2x2x1x24;

ARCHITECTURE a OF sw2x2x1x24 IS


BEGIN
process(sel)
begin
if sel='0' then--hd
out1<=input1a;
out2<=input2a;

else		
out1<=input1b;	
out2<=input2b;

end if;	

end process;

END a;
