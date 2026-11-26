LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY test8416out IS

		PORT(
		
		sclk_out				: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		audio_out				: out	STD_LOGIC;
		tcb_out					: out	STD_LOGIC;
		test					: out	STD_LOGIC;
		lrclk_in				: in	STD_LOGIC;
		sclk_in					: in	STD_LOGIC;
		audio_in				: in	STD_LOGIC);
		
END test8416out;

ARCHITECTURE a OF test8416out IS
	signal shiftin		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal audio_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal shiftout		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal outreg		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal count		:STD_LOGIC_VECTOR(5 DOWNTO 0);
	signal reset1 		:STD_LOGIC;
	signal load 		:STD_LOGIC;
	


BEGIN
	process (reset1,load,sclk_in,lrclk_in)
	BEGIN
		
		if rising_edge(lrclk_in) THEN
			
			audio_latch(63 downto 0)<=shiftin(63 downto 0);
			
		--remap for I2S output
		--CHA
			shiftout(63)<='0';
			shiftout(62)<=shiftin(40);
			shiftout(61)<=shiftin(41);
			shiftout(60)<=shiftin(41);
			shiftout(59)<=shiftin(43);
			shiftout(58)<=shiftin(44);
			shiftout(57)<=shiftin(45);
			shiftout(56)<=shiftin(46);
			shiftout(55)<=shiftin(47);
			shiftout(54)<=shiftin(48);
			shiftout(53)<=shiftin(49);
			shiftout(52)<=shiftin(50);
			shiftout(51)<=shiftin(51);
			shiftout(50)<=shiftin(52);
			shiftout(49)<=shiftin(53);
			shiftout(48)<=shiftin(54);
			shiftout(47)<=shiftin(55);
			shiftout(46)<=shiftin(56);
			shiftout(45)<=shiftin(57);
			shiftout(44)<=shiftin(58);
			shiftout(43)<=shiftin(59);
			shiftout(42)<=shiftin(60);
			shiftout(41)<=shiftin(61);
			shiftout(40)<=shiftin(62);
			shiftout(39)<=shiftin(63);
			shiftout(38)<='0';
			shiftout(37)<='0';
			shiftout(36)<='0';
			shiftout(35)<='0';
			shiftout(34)<='0';
			shiftout(33)<='0';
			shiftout(32)<='0';
			
			--CHB
			shiftout(31)<='0';
			shiftout(30 downto 7)<=shiftin(31 downto 8);
			shiftout(30)<=shiftin(8);
			shiftout(29)<=shiftin(9);
			shiftout(28)<=shiftin(10);
			shiftout(27)<=shiftin(11);
			shiftout(26)<=shiftin(12);
			shiftout(25)<=shiftin(13);
			shiftout(24)<=shiftin(14);
			shiftout(23)<=shiftin(15);
			shiftout(22)<=shiftin(16);
			shiftout(21)<=shiftin(17);
			shiftout(20)<=shiftin(18);
			shiftout(19)<=shiftin(19);
			shiftout(18)<=shiftin(20);
			shiftout(17)<=shiftin(21);
			shiftout(16)<=shiftin(22);
			shiftout(15)<=shiftin(23);
			shiftout(14)<=shiftin(24);
			shiftout(13)<=shiftin(25);
			shiftout(12)<=shiftin(26);
			shiftout(11)<=shiftin(27);
			shiftout(10)<=shiftin(28);
			shiftout(9)<=shiftin(29);
			shiftout(8)<=shiftin(30);
			shiftout(7)<=shiftin(31);
			
			shiftout(6)<='0';
			shiftout(5)<='0';
			shiftout(4)<='0';
			shiftout(3)<='0';
			shiftout(2)<='0';
			shiftout(1)<='0';
			shiftout(0)<='0';
			end if;
				
		
		 	if load='1' then
			outreg(63 downto 0)<=shiftout(63 downto 0);--count<="000000";
			elsif rising_edge(sclk_in) THEN
			outreg(63 downto 1)<=outreg(62 downto 0);--count<=count+1;
			audio_out<=outreg(63);
			end if;
	----generate load pulse for outreg	
			if rising_edge(sclk_in) and lrclk_in='1' THEN
		 	load<='1';
			end if;	
		
			if lrclk_in='0' then
			reset1<='0';
			elsif falling_edge(sclk_in) and load='1' THEN
		 	reset1<='1';
			end if;
			
			if reset1='1' then
			load<='0';
			end if;
			
			
			
			
			if rising_edge(sclk_in) THEN
		 	shiftin(63 downto 1)<=shiftin(62 downto 0);
			shiftin(0)<=audio_in;
			end if;			
		
	end process;
	
	lrclk_out<=not lrclk_in;
	tcb_out<=audio_latch( 36);
	sclk_out<= not sclk_in;
	test<=load;
	
	
END a;	