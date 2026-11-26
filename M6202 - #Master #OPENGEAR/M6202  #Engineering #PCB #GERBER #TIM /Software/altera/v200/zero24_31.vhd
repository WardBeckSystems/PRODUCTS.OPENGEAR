LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

 ENTITY zero24_31 IS

		PORT(
		LRCK			: in	STD_LOGIC;
		SCLK			: in	STD_LOGIC;
		I2S_IN1			: in	STD_LOGIC;
		I2S_IN2			: in	STD_LOGIC;
		I2S_OUT1		: out	STD_LOGIC;
		I2S_OUT2		: out	STD_LOGIC);
END zero24_31;

ARCHITECTURE a OF zero24_31 IS
	

	signal counter1	:STD_LOGIC_VECTOR(4 DOWNTO 0);
	signal counter2	:STD_LOGIC_VECTOR(4 DOWNTO 0);
	signal zero	:STD_LOGIC;
	
BEGIN
	process (sclk)
	BEGIN
	 
		if rising_edge(sclk) THEN
			IF LRCK='0' THEN
			counter1<="00000";
			else  
			counter1<=counter1+1;
			end if;	
		
			IF LRCK='1' THEN
			counter2<="00000";
			else  
			counter2<=counter2+1;
			end if;	
		end if;
		
	--if falling_edge(sclk) THEN
		if 	((counter1<"11001" and counter1>"00000") or (counter2<"11001" and counter2>"00000"))then
		zero<='1';
		else 
		zero<='0';
		end if;
		
		
	--end if;
	
	
	
	end process;
	
	
	I2S_OUT1<=I2S_IN1 and zero;
	I2S_OUT2<= I2S_IN2 and zero;		
END a;	