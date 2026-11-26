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
		uout		:out STD_LOGIC_VECTOR(191 downto 0);
		lrclk_in				: in	STD_LOGIC;
		sclk_in					: in	STD_LOGIC;
		audio_in				: in	STD_LOGIC);
		
END test8416out;

ARCHITECTURE a OF test8416out IS
	signal shiftin		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal shiftout		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal outreg		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal ureg		:STD_LOGIC_VECTOR(191 downto 0);
	signal reset1 		:STD_LOGIC;
	signal load 		:STD_LOGIC;
	
BEGIN
	process (reset1,load,sclk_in,lrclk_in)
	BEGIN
		
		-- shift data on	
			if rising_edge(sclk_in) THEN
		 	shiftin(63 downto 1)<=shiftin(62 downto 0);
			shiftin(0)<=audio_in;
			lrclk_out<= not lrclk_in;--delay lrclk out by half cycle
			end if;			
		
		--remap for I2S output latching shiftin
		if rising_edge(lrclk_in) THEN
				--audio_latch(63 downto 0)<=shiftin(63 downto 0);
		--CHA
			shiftout(63)<=shiftin(40);
			shiftout(62)<=shiftin(41);
			shiftout(61)<=shiftin(42);
			shiftout(60)<=shiftin(43);
			shiftout(59)<=shiftin(44);
			shiftout(58)<=shiftin(45);
			shiftout(57)<=shiftin(46);
			shiftout(56)<=shiftin(47);
			shiftout(55)<=shiftin(48);
			shiftout(54)<=shiftin(49);
			shiftout(53)<=shiftin(50);
			shiftout(52)<=shiftin(51);
			shiftout(51)<=shiftin(52);
			shiftout(50)<=shiftin(53);
			shiftout(49)<=shiftin(54);
			shiftout(48)<=shiftin(55);
			shiftout(47)<=shiftin(56);
			shiftout(46)<=shiftin(57);
			shiftout(45)<=shiftin(58);
			shiftout(44)<=shiftin(59);
			shiftout(43)<=shiftin(60);
			shiftout(42)<=shiftin(61);
			shiftout(41)<=shiftin(62);
			shiftout(40)<=shiftin(63);
			shiftout(39)<=shiftin(39);--V bit
			shiftout(38)<=shiftin(38);--U bit
			shiftout(37)<=shiftin(37);--C bit
			shiftout(36)<=shiftin(36);--Z bit for preamble
			shiftout(35)<='0';
			shiftout(34)<='0';
			shiftout(33)<='0';
			shiftout(32)<='0';
			
			--CHB
			
			--shiftout(30 downto 7)<=shiftin(31 downto 8);
			shiftout(31)<=shiftin(8);
			shiftout(30)<=shiftin(9);
			shiftout(29)<=shiftin(10);
			shiftout(28)<=shiftin(11);
			shiftout(27)<=shiftin(12);
			shiftout(26)<=shiftin(13);
			shiftout(25)<=shiftin(14);
			shiftout(24)<=shiftin(15);
			shiftout(23)<=shiftin(16);
			shiftout(22)<=shiftin(17);
			shiftout(21)<=shiftin(18);
			shiftout(20)<=shiftin(19);
			shiftout(19)<=shiftin(20);
			shiftout(18)<=shiftin(21);
			shiftout(17)<=shiftin(22);
			shiftout(16)<=shiftin(23);
			shiftout(15)<=shiftin(24);
			shiftout(14)<=shiftin(25);
			shiftout(13)<=shiftin(26);
			shiftout(12)<=shiftin(27);
			shiftout(11)<=shiftin(28);
			shiftout(10)<=shiftin(29);
			shiftout(9)<=shiftin(30);
			shiftout(8)<=shiftin(31);
			shiftout(7)<=shiftin(7);--V;
			shiftout(6)<=shiftin(6);--U;
			shiftout(5)<=shiftin(5);--C;
			shiftout(4)<='0';--shiftin(4);--'Z';send 0 in B
			shiftout(3)<='0';
			shiftout(2)<='0';
			shiftout(1)<='0';
			shiftout(0)<='0';
			
			--ureg(191 downto 1)<=ureg(190 downto 0);
			--ureg(0)<=shiftin(5);--C;
			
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
					
	--load and shift data out	
		 	if load='1' then
			outreg(63 downto 0)<=shiftout(63 downto 0);
			tcb_out<=shiftout(36);
		--	uout(191 downto 0)<=ureg(191 downto 0);
			elsif rising_edge(sclk_in) THEN
			outreg(63 downto 1)<=outreg(62 downto 0);
			audio_out<=outreg(63);
			end if;
	
		
	end process;
	
	--lrclk_out<=not lrclk_in;
	sclk_out<= not sclk_in;
	test<=load;
	
	
END a;	