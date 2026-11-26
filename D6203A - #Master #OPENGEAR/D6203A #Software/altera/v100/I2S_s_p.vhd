LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--


ENTITY I2S_s_p IS
		PORT(
		lrclk			: in	STD_LOGIC;--lrclk from adc
		sclk			: in	STD_LOGIC;--sclk
		audio			: in	STD_LOGIC;--data
		
		CHA				: out	STD_LOGIC_vector(23 downto 0);--
		CHB				: out	STD_LOGIC_vector(23 downto 0)
		
				);
END I2S_s_p;

ARCHITECTURE a OF I2S_s_p IS
	
	
	signal shiftinA		:STD_LOGIC_vector(24 downto 0);
	signal counterA		:STD_LOGIC_vector(5 downto 0);
	signal counterB		:STD_LOGIC_vector(5 downto 0);
	signal cha_int		:STD_LOGIC_vector(23 downto 0);
	signal chb_int		:STD_LOGIC_vector(23 downto 0);
	
	
BEGIN
		
	process (lrclk,sclk)
	BEGIN
	if rising_edge(sclk) then
		shiftinA(24 downto 1)<=shiftinA(23 downto 0);
		shiftinA(0)<=audio;
	end if;
	
	if lrclk='1' then
	counterA<="000000";
	elsif rising_edge(sclk) then
	counterA<=counterA+1;
	end if;
	
	if lrclk='0' then
	counterB<="000000";
	elsif rising_edge(sclk) then
	counterB<=counterB+1;
	end if;
	
	
	if counterA="011001" then
		if falling_edge(sclk) then
		cha_int(23 downto 0)<=shiftinA(23 downto 0);
		end if;
	end if;
	
	
	if counterB="011001" then
		if falling_edge(sclk) then
		chb_int(23 downto 0)<=shiftinA(23 downto 0);
		end if;
	end if;
	
	if falling_edge(lrclk) then
	CHA<=cha_int;
	CHB<=chb_int;
	end if;
	
	end process;
END a;	