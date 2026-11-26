LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY meta_data_detector IS
		PORT(
		
		clock					: IN	STD_LOGIC;
		y_vanc_data_in			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		Video_line				: in	STD_LOGIC_VECTOR(10 DOWNTO 0);--line count
		meta_flag				: in STD_LOGIC;--use to grab data
		
		
		sdi_lock				: in STD_LOGIC;--
		sd_lock					: in STD_LOGIC;--
		hd_lock					: in STD_LOGIC;--
		
		fr50_lock				: in STD_LOGIC;--
		fr60_lock				: in STD_LOGIC;--
		lock_1080				: in STD_LOGIC;--
		lock_720				: in STD_LOGIC;--
		vanc_meta_detect		: in STD_LOGIC;--
		lock_525				:IN	STD_LOGIC;
		lock_625				:IN	STD_LOGIC;
		
		det1001					:IN	STD_LOGIC;
		fr30_lock				:IN	STD_LOGIC;
		fr25_lock				:IN	STD_LOGIC;
		fr24_lock				:IN	STD_LOGIC;
		
		
		reset					:IN	STD_LOGIC;--reset error flags
		
		meta_data_out			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);--line count
		status					: out	STD_LOGIC_VECTOR(31 DOWNTO 0);
		write_flag				:out	STD_LOGIC;
		test					:out	STD_LOGIC
		);
END meta_data_detector;
--
ARCHITECTURE a OF meta_data_detector IS
	
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x5 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x6 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x7 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x8: STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL data_counter: STD_LOGIC_VECTOR(8 DOWNTO 0);
	
	SIGNAL clockx : STD_LOGIC;
	
	
	
BEGIN
clockx<=clock and meta_flag;
	process (clock)
	BEGIN
	
	--latch outputs on rising edge
		--if (rising_edge(clock) and meta_flag='1') THEN
		if rising_edge(clockx) THEN
			x8<=x7;
			x7<=x6;
			x6<=x5;
			x5<=x4;
		
			x4<=x3;
			x3<=x2;
			x2<=x1;
			x1<=y_vanc_data_in ;
				
			
			meta_data_out<=x8;--y_data_in ;--y1;--delay video by 4 pclks 
			
			
			
				
			if (x8(9 DOWNTO 0) = "0000000000" and x7(9 DOWNTO 0) = "1111111111" and x6(9 DOWNTO 0) = "1111111111" and x5(9 DOWNTO 0) = x"145") then
				test<='1';
				data_counter(8 downto 0)<=(x3(7 downto 0)+"000000110");
				write_flag<='1';
			elsif data_counter="000000000" then
				write_flag<='0';
			else
				test<='0';
				data_counter<=data_counter-1;
			end if;
			
		end if;	--for 8 and 10 bit
			
			if rising_edge(meta_flag) THEN
				status(10 DOWNTO 0)<=Video_line(10 DOWNTO 0);
							
			end if;
			

				status(15)<=vanc_meta_detect and hd_lock;
				status(14 DOWNTO 11)<="0000";
				
				status(31)<=sdi_lock;
				status(30)<=sd_lock;
				status(29)<=hd_lock;
				status(28)<=fr50_lock;
				status(27)<=fr60_lock;
				status(26)<=lock_1080;
				status(25)<=lock_720;
				status(24)<=lock_525;
				status(23)<=lock_625;
				status(22)<=det1001;
				status(21)<=fr30_lock;
				status(20)<=fr25_lock;
				status(19)<=fr24_lock;
				
				status(18 DOWNTO 16)<="000";

end process;
END a;


		