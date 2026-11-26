LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY del_rd_ctl IS
		PORT(

		data1				: in	STD_LOGIC_vector(9 downto 0);
		data2				: in	STD_LOGIC_vector(9 downto 0);
		data3				: in	STD_LOGIC_vector(9 downto 0);
		data4				: in	STD_LOGIC_vector(9 downto 0);
		data5				: in	STD_LOGIC_vector(9 downto 0);
		data6				: in	STD_LOGIC_vector(9 downto 0);
		data7				: in	STD_LOGIC_vector(9 downto 0);
		data8				: in	STD_LOGIC_vector(9 downto 0);
		fifo1				: in	STD_LOGIC_vector(8 downto 0);
		fifo2				: in	STD_LOGIC_vector(8 downto 0);
		fifo3				: in	STD_LOGIC_vector(8 downto 0);
		fifo4				: in	STD_LOGIC_vector(8 downto 0);
		fifo5				: in	STD_LOGIC_vector(8 downto 0);
		fifo6				: in	STD_LOGIC_vector(8 downto 0);
		fifo7				: in	STD_LOGIC_vector(8 downto 0);
		fifo8				: in	STD_LOGIC_vector(8 downto 0);
		
		data_out				: out	STD_LOGIC_vector(9 downto 0);
		fifo_out				: out	STD_LOGIC_vector(8 downto 0);
		counter				: in	STD_LOGIC_vector(2 downto 0);
		meta_del			: in	STD_LOGIC_vector(2 downto 0);
		rd_enable			: out	STD_LOGIC_vector(7 downto 0)
		
		);
	
END del_rd_ctl;

ARCHITECTURE a OF del_rd_ctl IS
	
signal counter_int				: STD_LOGIC_vector(2 downto 0);

	

BEGIN
	process (counter)
	BEGIN
	
	counter_int<=counter+meta_del;
	
		case counter_int is
		when "000" =>rd_enable<="00000001";
						data_out<=data1;
						fifo_out<=fifo1;
		when "001" =>rd_enable<="00000010";	
						data_out<=data2;
						fifo_out<=fifo2;
	    when "010" =>rd_enable<="00000100"; 
						data_out<=data3; 
						fifo_out<=fifo3;
	    when "011" =>rd_enable<="00001000"; 
						data_out<=data4; 
						fifo_out<=fifo4;
	    when "100" =>rd_enable<="00010000";  
						data_out<=data5;
						fifo_out<=fifo5;
	    when "101" =>rd_enable<="00100000";  
						data_out<=data6;
						fifo_out<=fifo6;
	    when "110" =>rd_enable<="01000000";  
						data_out<=data7;
						fifo_out<=fifo7;
	    when "111" =>rd_enable<="10000000";  
						data_out<=data8;
						fifo_out<=fifo8;
	  end case;      
	end process;

	
END a;
