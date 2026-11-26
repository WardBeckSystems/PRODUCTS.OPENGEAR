LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sim656 IS

		PORT(
		clock					: in	STD_LOGIC;
		data_out				: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		test1					: out	STD_LOGIC);
		
END sim656;

ARCHITECTURE a OF sim656 IS
	signal line_count	 			:STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal pix_count			 	:STD_LOGIC_VECTOR(10 DOWNTO 0);
	
	
BEGIN
	process (clock)
	BEGIN
	IF falling_edge(clock) THEN
	
		if pix_count="11010110011" then
			pix_count<="00000000000";
		else
			pix_count<=pix_count+1;
		end if;
		
		case pix_count is
		--1440
		when "10110100000"=>
		data_out<= "0001000000";--eav
		--1443
		when "10110100011"=>
		data_out<= "1111111111";--0x3ff
		--1712
		when "11010110000"=>
		data_out<= "0000000000";--sav
		--1715
		when "11010110011"=>
		data_out<= "1111111111";--0x3ff
		
		when others=>
		data_out<= "0011110000";--
		
		end case;
	end if;


end process;
	
END a;