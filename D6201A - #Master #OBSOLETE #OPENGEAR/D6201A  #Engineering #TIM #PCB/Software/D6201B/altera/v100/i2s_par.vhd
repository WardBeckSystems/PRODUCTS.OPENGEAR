LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2s_par IS
		PORT(
		I2S_1 				: in STD_LOGIC;
		LRCK_IN				: in	STD_LOGIC;
		SCLK				: in	STD_LOGIC;
		--LRCK_OUT			: in	STD_LOGIC;
		CH1A				: out	STD_LOGIC_VECTOR(23 DOWNTO 0);
		CH1B				: out	STD_LOGIC_VECTOR(23 DOWNTO 0)
	
		);
		
END i2s_par;

ARCHITECTURE a OF i2s_par IS
		signal shift_in_1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal buffer1  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		
		
	begin
	process (LRCK_IN,sclk)
		BEGIN
			
	if rising_edge(sclk) then
		shift_in_1(0)<=I2S_1;
		shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
	end if;
	
	if falling_edge(LRCK_IN) then
	buffer1(63 downto 0)<=shift_in_1(63 downto 0);
	end if;
	
	if falling_edge(LRCK_in) then
		CH1A(23 downto 0)<=buffer1(62 downto 39);
		CH1B(23 downto 0)<=buffer1(30 downto 7);
	
	end if;


end process;

END a;


