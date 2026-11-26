LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY del_uart_out IS
		PORT(

		data_in				: in	STD_LOGIC_vector(9 downto 0);
		fifo_count			: in	STD_LOGIC_vector(8 downto 0);
		line20				: in	STD_LOGIC;
		clock115			: in	STD_LOGIC;--16 x clock
		meta_out			: out	STD_LOGIC;--115k shift clock
		rd_clock			: out	STD_LOGIC;
		test1 : out STD_LOGIC;
		 test2 : out  STD_LOGIC;
		 test3 : out  STD_LOGIC_VECTOR(3 DOWNTO 0);
		 test4 :  out STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
	
END del_uart_out;

ARCHITECTURE a OF del_uart_out IS
		
		SIGNAL counter1 : STD_LOGIC_VECTOR(3 DOWNTO 0);
		SIGNAL counter2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
		SIGNAL counter2_r : STD_LOGIC_VECTOR(3 DOWNTO 0);
		SIGNAL shifter : STD_LOGIC_VECTOR(9 DOWNTO 0);
		SIGNAL shift_clk : STD_LOGIC;
		
		SIGNAL start : STD_LOGIC;
		SIGNAL start_1 : STD_LOGIC;
		SIGNAL stop : STD_LOGIC;
		
BEGIN
	process (clock115)
	BEGIN
	
	
	if rising_edge (clock115) then--sync line 20 to clock 115 for start signal
		
		start_1<=line20;
	
			if counter2<="0000" then
				if fifo_count="000000000" then--use to clear start when done
				stop<='1';
				else
				stop<='0';
				end if;
		end if;
	end if;
	
	 --if stop='1' then
	-- start<='0';
		if rising_edge (start_1) then
	 start<='1';
	end if;
	
	if start='0' then
	counter1<="0000";
	shift_clk<='0';
	elsif rising_edge (clock115) then
	counter1<=counter1+1;
	shift_clk<=counter1(3);
	end if;
	
	if start='0' then
		counter2<="0000";
	elsif rising_edge (shift_clk) then
		if counter2="1001" then
		counter2<="0000";
		else
		counter2<=counter2+1;
		end if;
	
	end if;
	
	
if rising_edge (shift_clk) then	
	
	if ((counter2="0000") or (stop='1') )then
		meta_out<='1';
		else
		meta_out<=shifter(0);
	end if;
	
	
	if (counter2="0000")then
					
			shifter(9 downto 0)<=data_in(9 downto 0);--load
					
	else
		shifter(8 downto 0)<=shifter(9 downto 1);
	end if;
	
	if counter2="0011" then
		rd_clock<='1';
	
	else
		rd_clock<='0';
	end if;


end if;



	
	end process;

test1<=stop;
test2<=shift_clk;
test3<=counter1;
test4<=counter2;

	
END a;
