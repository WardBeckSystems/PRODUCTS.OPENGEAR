LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY uart_rx IS
		
		PORT(
		clock					: in	STD_LOGIC;--clock115
		data					: in	STD_LOGIC;
		
--		test1					: out	STD_LOGIC_VECTOR(7 DOWNTO 0);--;
--		test2					: out	STD_LOGIC;--;
--		test3					: out STD_LOGIC;--;
--		test4					: out	STD_LOGIC;--;
--		test5					: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
--		test6					: out	STD_LOGIC;
		data_out				: out	STD_LOGIC_VECTOR(7 DOWNTO 0);
		wr						: out STD_LOGIC;
		gaurd_det				: out STD_LOGIC
		);
END uart_rx;

ARCHITECTURE a OF uart_rx IS
	
		SIGNAL start : STD_LOGIC;
		SIGNAL stop : STD_LOGIC;
--		SIGNAL load : STD_LOGIC;--baud clock
--		SIGNAL start_bit : STD_LOGIC;--
		SIGNAL counter1 : STD_LOGIC_VECTOR(7 DOWNTO 0);--
		SIGNAL counter2 : STD_LOGIC_VECTOR(8 DOWNTO 0);--
--		SIGNAL counter3 : STD_LOGIC_VECTOR(7 DOWNTO 0);--
--		SIGNAL shift_data : STD_LOGIC_VECTOR(7 DOWNTO 0);--
		SIGNAL shifter : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		
BEGIN
	process (clock,data)
	BEGIN
		
		if data='0' then
			counter2<="000000000";
			gaurd_det<='0';
		elsif rising_edge(clock) THEN
					if counter2="111111110" then
						gaurd_det<='1';
					end if;
					
					if (counter2/="111111111") then
						counter2<=counter2+1;
					end if;
		end if;
		if stop='1' then
		start<='0';	
		elsif falling_edge(data) THEN	
		start<='1';	
		end if;
		
		if start='0' then
		counter1<="00001000";
		elsif rising_edge(clock) THEN	
			counter1<=counter1+1;
		end if;
	
		if counter1="10100011" then
			stop<='1';
			wr<='0';
		elsif rising_edge(clock) THEN	
			stop<='0';
			wr<='1';
		end if;
		
		if start='1' then
				if falling_edge(counter1(3)) then
				shifter(9)<=data;
				shifter(8 downto 0)<=shifter(9 downto 1);
				end if;
		end if;
		if rising_edge(stop) then
			data_out<=shifter(8 downto 1);
			
		end if;
		
		
		
	end process;
--test1<=counter2;
--test2<=start;
--test3<=stop;
--test4<=not counter1(3);	
--test5(7 downto 0)<=shifter(8 downto 1);
--test5(9)<='0';
--test5(8)<='0';
END a;


		