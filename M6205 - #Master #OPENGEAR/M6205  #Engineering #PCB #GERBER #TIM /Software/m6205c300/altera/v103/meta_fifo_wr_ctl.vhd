LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY meta_fifo_wr_ctl IS
		
		PORT(
		wr						: in	STD_LOGIC;--write clock from uart
		data					: in	STD_LOGIC_VECTOR(7 DOWNTO 0);--parallel data from uart
		reset					: in	STD_LOGIC;--gaurd band detect
--		test1					: out	STD_LOGIC_VECTOR(7 DOWNTO 0);--;
--		test2					: out	STD_LOGIC;--;
--		test3					: out STD_LOGIC;--;
--		test4					: out	STD_LOGIC;--;
--		test5					: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
--		test6					: out	STD_LOGIC;
		data_out				: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		wr_enable				: out STD_LOGIC;--for cffc fifo
		wr_enable2				: out STD_LOGIC;--for 3ff3 fifo
		fif0_aclr				: out STD_LOGIC;
		gaurd_det				: in STD_LOGIC
		
		
		);
END meta_fifo_wr_ctl;

ARCHITECTURE a OF meta_fifo_wr_ctl IS
		SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);--	
		SIGNAL parity : STD_LOGIC;
		SIGNAL counter1 : STD_LOGIC_VECTOR(3 DOWNTO 0);--	
		SIGNAL wr_enable_int : STD_LOGIC;
		
BEGIN
	process (wr)
	BEGIN
		
		parity<=(
		((data(0) xor data(1)) xor (data(2) xor data(3))) xor
		((data(4) xor data(5)) xor  (data(6) xor data(7)))
		);--add to bit 8 for even parity and NOT for bit 9
		
		if rising_edge(wr) then
			x1(7 downto 0)<=data;
			x1(8)<=parity;
			x1(9)<=not parity;
			x2<=x1;
			X3<=x2;
			X4<=x3;
			
			end if;
				
			if (x2(7 downto 0)=x"cf" and x1(7 downto 0)=x"fc") then
			fif0_aclr<='1';--clear fifo for new meta data
			else
			fif0_aclr<='0';
			end if;
			
			if (gaurd_det='1') then
				wr_enable<='0';
				wr_enable2<='0';
			elsif falling_edge(wr) then
				
				if (x4(7 downto 0)=x"cf" and x3(7 downto 0)=x"fc") then
				wr_enable<='1';	
				end if;	
		
				if (x4(7 downto 0)=x"3f" and x3(7 downto 0)=x"f3") then
				wr_enable2<='1';	
				end if;	
			end if;	
			
				
				
			
			
	end process;
	
	data_out(7 downto 0)<=data;
	data_out(8)<=parity;
	data_out(9)<=not parity;
	--data_out<=x4;
--test1<=counter2;
--test2<=start;
--test3<=stop;
--test4<=not counter1(3);	
--test5(7 downto 0)<=shifter(8 downto 1);
--test5(9)<='0';
--test5(8)<='0';
END a;


		