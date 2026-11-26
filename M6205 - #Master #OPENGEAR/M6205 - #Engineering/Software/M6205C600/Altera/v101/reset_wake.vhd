LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--atmel shifts 10 x 32 bit words through fpga to sharc
--first 6 pass through to sharc, second 4 are picked up in fpga
--sharc outputs data back to atmel, last word is available in fpga (10th word)
--100 x 32 bit words for meta data

ENTITY reset_wake IS
		PORT(
		pclk			: in	STD_LOGIC;-- from gs1559
		reset_in		: in 	STD_LOGIC;
			
		reset_out		: out	STD_LOGIC
		);
		
END reset_wake;
	

ARCHITECTURE a OF reset_wake IS
	
		signal count : STD_LOGIC_VECTOR(3 DOWNTO 0);


BEGIN
	
	process (reset_in,pclk)
		BEGIN
		if reset_in = '0'  then
			reset_out<='0';
			count <= "0000";
		elsif count = "1111" then
			reset_out <= reset_in;
		elsif rising_edge(pclk)then
			count <= count+1;
		else
		  -- do nothing
		end if;
	
	end process;
END a;	