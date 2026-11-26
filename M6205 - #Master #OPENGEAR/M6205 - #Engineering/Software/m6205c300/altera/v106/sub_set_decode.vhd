		LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sub_set_decode IS
		PORT(
		fsynch 				: in 	STD_LOGIC;
		clk				: in	STD_LOGIC;
		data				: in	STD_LOGIC;
		
		synch_header		: out	STD_LOGIC;
		E5_1				: out	STD_LOGIC
		
		);
		
END sub_set_decode;

ARCHITECTURE a OF sub_set_decode IS
		signal shift_in_1  		: STD_LOGIC_VECTOR(47 DOWNTO 0);
		signal buffer1  		: STD_LOGIC_VECTOR(47 DOWNTO 0);
		
		
begin
	process (fsynch,clk)
		BEGIN
	
	
	if rising_edge(clk) then
		shift_in_1(0)<=data;
		shift_in_1(47 downto 1)<=shift_in_1(46 downto 0);
	end if;

	if rising_edge(fsynch) then
		buffer1(47 downto 0)<=shift_in_1(47 downto 0);
		
			if buffer1(47 downto 32)="0000001011001111" then
			synch_header<='1';
				
					if (buffer1(4 downto 0)="00000" or buffer1(4 downto 0)="00001" or buffer1(4 downto 0)="01011") then
					E5_1<='1';
				else
					E5_1<='0';	
					
				end if;	
					
					
			else
			synch_header<='0';
			end if;
	
	end if;
	
	


end process;

END a;


