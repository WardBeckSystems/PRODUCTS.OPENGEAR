LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY leftjustified_to_par_audio IS
		PORT(
		LJAUDIO_1 			: in STD_LOGIC;
		LRCK_IN				: in	STD_LOGIC;
		SCLK				: in	STD_LOGIC;
		LRCK_OUT			: in	STD_LOGIC;
		CH1A				: out	STD_LOGIC_VECTOR(23 DOWNTO 0);
		CH1B				: out	STD_LOGIC_VECTOR(23 DOWNTO 0);
		zero				: out	STD_LOGIC
		);
		
END leftjustified_to_par_audio;

ARCHITECTURE inst OF leftjustified_to_par_audio IS
		signal shift_in_1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal buffer1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		
begin
	process (LRCK_IN,sclk)
	BEGIN
			
		if rising_edge(sclk) then
			shift_in_1(0)<=LJAUDIO_1;
			shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
		end if;
	
		if rising_edge(LRCK_IN) then
			buffer1(63 downto 0)<=shift_in_1(63 downto 0);
		end if;
	
		if falling_edge(LRCK_out) then
			CH1A(23 downto 0)<=buffer1(63 downto 40);
			CH1B(23 downto 0)<=buffer1(31 downto 8);
	
	
			if buffer1(63 downto 40)="0000000000000000" 
			and buffer1(31 downto 8)="0000000000000000" then
				zero<='1';
				else
				zero<='0';
			end if;
	
		end if;


	end process;

END inst;


