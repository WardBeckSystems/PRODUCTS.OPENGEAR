LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY aud24x5_tdm_new IS
		PORT(
		sclk				: IN	STD_LOGIC;
		lrclk				: IN	STD_LOGIC;
		mclk				: IN	STD_LOGIC;
		
		audio1				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio2				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio3				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio4				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio5				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio6				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio7				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio8				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio9				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio10				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		
		tdm_fsynch			: out	STD_LOGIC;
		tdm_data			: out	STD_LOGIC;
		sync				: out	STD_LOGIC);
		
END aud24x5_tdm_new;

ARCHITECTURE a OF aud24x5_tdm_new IS
	SIGNAL counter 			: STD_LOGIC_VECTOR(7 DOWNTO 0);
	--SIGNAL tdm_counter		: STD_LOGIC_VECTOR(7 DOWNTO 0);---don't need???
	SIGNAL inreg1 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg2 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg3 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg4 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg5 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg 			: STD_LOGIC_VECTOR(239 DOWNTO 0);
	signal shiftin_en		:STD_LOGIC;
	SIGNAL	reset1			:STD_LOGIC;
	SIGNAL	reset2			:STD_LOGIC;
	SIGNAL	reset3			:STD_LOGIC;
	SIGNAL	reset4			:STD_LOGIC;
	SIGNAL	reset5			:STD_LOGIC;
	SIGNAL	lr_int_1			:STD_LOGIC;
	SIGNAL	lr_int_2			:STD_LOGIC;
BEGIN

------------------------------------------------------------------
--use reset signals to creat counter reset and tdm fsynch generation
	process (lr_int_2,mclk)
	BEGIN
				
		IF falling_edge(lr_int_2) THEN
		reset1<='1';
		end if;
		IF falling_edge(mclk) THEN
		reset2<=reset1;--reset2 is tdm fsynch
		--reset3<=reset1;--reset3 is load pulse for output shift register 
		end if;
			
		if reset2='1' then
		reset1<='0';
		end if;
	end process;
	
------------------------------------------------------------------			
	process (mclk)--
	BEGIN
	if rising_edge(mclk) then
		lr_int_1<=lrclk;
		lr_int_2<=lr_int_1;
	end if;
	end process;
	------------------------------------------------------------------
	process (lrclk)--latch data in inreg's
	BEGIN
	if falling_edge(lrclk) then
		
		inreg1(47 DOWNTO 24)<=audio1(23 DOWNTO 0);
		inreg1(23 DOWNTO 0)<=audio2(23 DOWNTO 0);
		
		inreg2(47 DOWNTO 24)<=audio3(23 DOWNTO 0);
		inreg2(23 DOWNTO 0)<=audio4(23 DOWNTO 0);
		
		inreg3(47 DOWNTO 24)<=audio5(23 DOWNTO 0);
		inreg3(23 DOWNTO 0)<=audio6(23 DOWNTO 0);
		
		
		inreg4(47 DOWNTO 24)<=audio7(23 DOWNTO 0);
		inreg4(23 DOWNTO 0)<=audio8(23 DOWNTO 0);
		
		inreg5(47 DOWNTO 24)<=audio9(23 DOWNTO 0);
		inreg5(23 DOWNTO 0)<=audio10(23 DOWNTO 0);
		
		end if;
	end process;
	------------------------------------------------------------------
	-----------------------------------------------------------
	
	tdm_fsynch<=reset2;-- 
	process (mclk)--latch tdm data and shift out
	BEGIN
		--if falling_edge(mclk) then
			if (reset1='1') then
			outreg(239 DOWNTO 192)<=inreg1(47 DOWNTO 0);
			outreg(191 DOWNTO 144)<=inreg2(47 DOWNTO 0);
			outreg(143 DOWNTO 96)<=inreg3(47 DOWNTO 0);
			outreg(95 DOWNTO 48)<=inreg4(47 DOWNTO 0);
			outreg(47 DOWNTO 0)<=inreg5(47 DOWNTO 0);
			counter<="00000000";
			elsif falling_edge(mclk) then
			counter<=counter+1;
			
			
			--outreg(239 DOWNTO 1)<=outreg(238 DOWNTO 0);-- sll 1
			
		end if;
			end process;
			
		with counter select
			tdm_data<=outreg(239) when "00000000",
				outreg(238) when "00000001",
				outreg(237) when "00000010",
				outreg(236) when "00000011",
				outreg(235) when "00000100",
				outreg(234) when "00000101",
				outreg(233) when "00000110",
				outreg(232) when "00000111",
				
				outreg(231) when "00001000",
				outreg(230) when "00001001",
				outreg(229) when "00001010",
				outreg(228) when "00001011",
				outreg(227) when "00001100",
				outreg(226) when "00001101",
				outreg(225) when "00001110",
				outreg(224) when "00001111",
				
				outreg(223) when "00010000",
				outreg(222) when "00010001",
				outreg(221) when "00010010",
				outreg(220) when "00010011",
				outreg(219) when "00010100",
				outreg(218) when "00010101",
				outreg(217) when "00010110",
				outreg(216) when "00010111",
				
				outreg(215) when "00011000",
				outreg(214) when x"19",
				outreg(213) when x"1a",
				outreg(212) when x"1b",
				outreg(211) when x"1c",
				outreg(210) when x"1d",
				outreg(209) when x"1e",
				outreg(208) when x"1f",
				
				outreg(207) when x"20",
				outreg(206) when x"21",
				outreg(205) when x"22",
				outreg(204) when x"23",
				outreg(203) when x"24",
				outreg(202) when x"25",
				outreg(201) when x"26",
				outreg(200) when x"27",
				
				outreg(199) when x"28",
				outreg(198) when x"29",
				outreg(197) when x"2a",
				outreg(196) when x"2b",
				outreg(195) when x"2c",
				outreg(194) when x"2d",
				outreg(193) when x"2e",
				outreg(192) when x"2f",
				
				outreg(191) when x"30",
				outreg(190) when x"31",
				outreg(189) when x"32",
				outreg(188) when x"33",
				outreg(187) when x"34",
				outreg(186) when x"35",
				outreg(185) when x"36",
				outreg(184) when x"37",
				
				outreg(183) when x"38",
				outreg(182) when x"39",
				outreg(181) when x"3a",
				outreg(180) when x"3b",
				outreg(179) when x"3c",
				outreg(178) when x"3d",
				outreg(177) when x"3e",
				outreg(176) when x"3f",
				
				outreg(175) when x"40",
				outreg(174) when x"41",
				outreg(173) when x"42",
				outreg(172) when x"43",
					
				outreg(171) when x"44",
				outreg(170) when x"45",
				outreg(169) when x"46",
				outreg(168) when x"47",
						
				outreg(167) when x"48",
				outreg(166) when x"49",
				outreg(165) when x"4a",
				outreg(164) when x"4b",
			
			
				outreg(163) when x"4c",
				outreg(162) when x"4d",
				outreg(161) when x"4e",
				outreg(160) when x"4f",
			
				outreg(159) when x"50",
				outreg(158) when x"51",
				outreg(157) when x"52",
				outreg(156) when x"53",
			
				outreg(155) when x"54",
				outreg(154) when x"55",
				outreg(153) when x"56",
				outreg(152) when x"57",
			
				outreg(151) when x"58",
				outreg(150) when x"59",
				outreg(149) when x"5a",
				outreg(148) when x"5b",
			
			
			outreg(147) when x"5c",
				outreg(146) when x"5d",
				outreg(145) when x"5e",
				outreg(144) when x"5f",
			
				outreg(143) when x"60",
				outreg(142) when x"61",
				outreg(141) when x"62",
				outreg(140) when x"63",
			
				outreg(139) when x"64",
				outreg(138) when x"65",
				outreg(137) when x"66",
				outreg(136) when x"67",
			
				outreg(135) when x"68",
				outreg(134) when x"69",
				outreg(133) when x"6a",
				outreg(132) when x"6b",
			
			
			outreg(131) when x"6c",
				outreg(130) when x"6d",
				outreg(129) when x"6e",
				outreg(128) when x"6f",
			
				outreg(127) when x"70",
				outreg(126) when x"71",
				outreg(125) when x"72",
				outreg(124) when x"73",
				
				
				outreg(123) when x"74",
				outreg(122) when x"75",
				outreg(121) when x"76",
				outreg(120) when x"77",
			
				outreg(119) when x"78",
				outreg(118) when x"79",
				outreg(117) when x"7a",
				outreg(116) when x"7b",
				
				outreg(115) when x"7c",
				outreg(114) when x"7d",
				outreg(113) when x"7e",
				outreg(112) when x"7f",
			
				outreg(111) when x"80",
				outreg(110) when x"81",
				outreg(109) when x"82",
				outreg(108) when x"83",
				
				outreg(107) when x"84",
				outreg(106) when x"85",
				outreg(105) when x"86",
				outreg(104) when x"87",
			
				outreg(103) when x"88",
				outreg(102) when x"89",
				outreg(101) when x"8a",
				outreg(100) when x"8b",
				
				outreg(99) when x"8c",
				outreg(98) when x"8d",
				outreg(97) when x"8e",
				outreg(96) when x"8f",
			
				outreg(95) when x"90",
				outreg(94) when x"91",
				outreg(93) when x"92",
				outreg(92) when x"93",
				
				outreg(91) when x"94",
				outreg(90) when x"95",
				outreg(89) when x"96",
				outreg(88) when x"97",
			
				outreg(87) when x"98",
				outreg(86) when x"99",
				outreg(85) when x"9a",
				outreg(84) when x"9b",
				
			outreg(83) when x"9c",
				outreg(82) when x"9d",
				outreg(81) when x"9e",
				outreg(80) when x"9f",
			
				outreg(79) when x"a0",
				outreg(78) when x"a1",
				outreg(77) when x"a2",
				outreg(76) when x"a3",
				
				outreg(75) when x"a4",
				outreg(74) when x"a5",
				outreg(73) when x"a6",
				outreg(72) when x"a7",
			
				outreg(71) when x"a8",
				outreg(70) when x"a9",
				outreg(69) when x"aa",
				outreg(68) when x"ab",
				
				outreg(67) when x"ac",
				outreg(66) when x"ad",
				outreg(65) when x"ae",
				outreg(64) when x"af",
			
				outreg(63) when x"b0",
				outreg(62) when x"b1",
				outreg(61) when x"b2",
				outreg(60) when x"b3",
				
				outreg(59) when x"b4",
				outreg(58) when x"b5",
				outreg(57) when x"b6",
				outreg(56) when x"b7",
			
				outreg(55) when x"b8",
				outreg(54) when x"b9",
				outreg(53) when x"ba",
				outreg(52) when x"bb",
				
				outreg(51) when x"bc",
				outreg(50) when x"bd",
				outreg(49) when x"be",
				outreg(48) when x"bf",
			
				outreg(47) when x"c0",
				outreg(46) when x"c1",
				outreg(45) when x"c2",
				outreg(44) when x"c3",
				
				
				outreg(43) when x"c4",
				outreg(42) when x"c5",
				outreg(41) when x"c6",
				outreg(40) when x"c7",
			
				outreg(39) when x"c8",
				outreg(38) when x"c9",
				outreg(37) when x"ca",
				outreg(36) when x"cb",
				
				outreg(35) when x"cc",
				outreg(34) when x"cd",
				outreg(33) when x"ce",
				outreg(32) when x"cf",
			
				outreg(31) when x"d0",
				outreg(30) when x"d1",
				outreg(29) when x"d2",
				outreg(28) when x"d3",
				
				
				outreg(27) when x"d4",
				outreg(26) when x"d5",
				outreg(25) when x"d6",
				outreg(24) when x"d7",
			
				outreg(23) when x"d8",
				outreg(22) when x"d9",
				outreg(21) when x"da",
				outreg(20) when x"db",
				
				outreg(19) when x"dc",
				outreg(18) when x"dd",
				outreg(17) when x"de",
				outreg(16) when x"df",
			
				outreg(15) when x"e0",
				outreg(14) when x"e1",
				outreg(13) when x"e2",
				outreg(12) when x"e3",
				
				
				outreg(11) when x"e4",
				outreg(10) when x"e5",
				outreg(9) when x"e6",
				outreg(8) when x"e7",
			
				outreg(7) when x"e8",
				outreg(6) when x"e9",
				outreg(5) when x"ea",
				outreg(4) when x"eb",
				
				outreg(3) when x"ec",
				outreg(2) when x"ed",
				outreg(1) when x"ee",
				outreg(0) when x"ef",
							
				
			outreg(0) when others;
			
			
--		if(reset2='1') then
--		tdm_data <= inreg1(47);
--		else
--		tdm_data <= outreg(238);
--		end if;
--	end process;
		----------------------------------------------------------------
	sync <=reset4;--sync used as test probe 
	
	
	
	
END a;
