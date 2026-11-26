LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sclk128_64 IS
		PORT(
		data_in				: IN	STD_LOGIC;
		sclk_in				: in	STD_LOGIC;
		lrclk_in			: in	STD_LOGIC;
		
		data_out			: out	STD_LOGIC;
		sclk_out			: out	STD_LOGIC;
		lrclk_out			: out	STD_LOGIC;
		tp1			: out	STD_LOGIC)
		;
END sclk128_64;

ARCHITECTURE a OF sclk128_64 IS
	
	SIGNAL shiftin : STD_LOGIC_VECTOR(127 DOWNTO 0);
	SIGNAL buffer1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shiftout : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL counter : STD_LOGIC_VECTOR(6 DOWNTO 0);
	SIGNAL load : STD_LOGIC;
	SIGNAL load_reset : STD_LOGIC;
	
begin
	
process (sclk_in,lrclk_in,load)
	BEGIN

	if rising_edge(sclk_in) THEN
	shiftin(127 DOWNTO 1)<=shiftin(126 DOWNTO 0);
	shiftin(0)<=data_in;
	end if;
	
	
	if falling_edge(lrclk_in) THEN
	buffer1(63 DOWNTO 32)<=shiftin(127 DOWNTO 96);
	buffer1(31 DOWNTO 0)<=shiftin(63 DOWNTO 32);
	end if;
	
	if falling_edge (sclk_in) THEN
	counter<=counter+1;
	end if;
	
	if load='1' THEN
	shiftout(63 DOWNTO 0)<=buffer1(63 DOWNTO 0);
	elsif falling_edge(counter(0)) THEN
	shiftout(62 DOWNTO 1)<=shiftout(61 DOWNTO 0);
	data_out<=shiftout(62);
	end if;
	
	---generate load pulse 
			if falling_edge(counter(6)) THEN
		 	load<='1';
			end if;	
		
			if counter(6)='1' then
			load_reset<='0';
			elsif rising_edge(sclk_in) and load='1' THEN
		 	load_reset<='1';
			end if;
			
			if load_reset='1' then
			load<='0';
			end if;
	
	end process;
	sclk_out<=counter(0);
	lrclk_out<=counter(6);
	tp1<=load;
END a;