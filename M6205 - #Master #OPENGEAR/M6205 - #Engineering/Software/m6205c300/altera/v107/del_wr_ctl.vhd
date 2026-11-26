LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY del_wr_ctl IS
		PORT(

		frame				: IN	STD_LOGIC;--frame signal (line12) advance to next fifo during vertical
		wr_enable			: out	STD_LOGIC_vector(7 downto 0);
		counter_out			: out	STD_LOGIC_vector(2 downto 0)

		);
	
END del_wr_ctl;

ARCHITECTURE a OF del_wr_ctl IS
	SIGNAL counter : STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN
	process (frame)
	BEGIN
	if rising_edge(frame) then
	counter<=counter+1;
	end if;
	
	case counter is
		when "000" =>wr_enable<="00000001";
		when "001" =>wr_enable<="00000010";	
	    when "010" =>wr_enable<="00000100";   
	    when "011" =>wr_enable<="00001000";   
	    when "100" =>wr_enable<="00010000";    
	    when "101" =>wr_enable<="00100000";   
	    when "110" =>wr_enable<="01000000";   
	    when "111" =>wr_enable<="10000000";  
	        
	  end case;      
	end process;
	counter_out<=counter;
	
END a;
