LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;



ENTITY div_3_50 IS
		PORT(
		mclk_in		: in	STD_LOGIC;--33M868
		mclk_out	: out STD_LOGIC;
		test		: out STD_LOGIC
				);
END div_3_50;

ARCHITECTURE a OF div_3_50 IS
	
	signal counter		:STD_LOGIC_vector(1 downto 0);--
	signal counter_r	:STD_LOGIC_vector(1 downto 0);--
	signal latch		:STD_LOGIC;--
	
BEGIN
		
	process (mclk_in)
	BEGIN
--	if counter_r="11" then
--	counter<="00";
--	counter_r<="00";
--	elsif rising_edge(mclk_in) then
--	counter<=counter+1;
--	counter_r<=counter;
--	end if;
	
	if rising_edge(mclk_in) then
		if latch='1' then
		counter<="00";
		else
		counter<=counter+1;
		end if;
	end if;
	
	if falling_edge(mclk_in) then
	latch<=counter(1);
	end if;
			
	end process;
	test<=counter(1) or latch;--
	mclk_out<=counter(1) or latch;--
END a;	