LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY aud24x5_tdm_original IS
		PORT(
		sclk				: IN	STD_LOGIC;
		lrclk				: IN	STD_LOGIC;
		mclk				: IN	STD_LOGIC;
		
		audio1_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio2_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio3_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio4_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio5_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio6_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio7_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio8_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio9_x				: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		audio10_x			: IN	STD_LOGIC_VECTOR(23 DOWNTO 0);
		
		tdm_fsynch			: out	STD_LOGIC;
		tdm_data			: out	STD_LOGIC;
		tdm_sclk				: out	STD_LOGIC);
		
END aud24x5_tdm_original;

ARCHITECTURE a OF aud24x5_tdm_original IS
	SIGNAL counter 			: STD_LOGIC_VECTOR(4 DOWNTO 0);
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
	process (lrclk,mclk)
	BEGIN
				
--		IF falling_edge(lrclk) THEN
--		reset1<='1';
--		end if;
		
		IF falling_edge(mclk) THEN
		reset2<=reset1;--reset2 is tdm fsynch
		end if;
			
		if reset2='1' then
		reset1<='0';
		--end if;
		
		elsif falling_edge(lrclk) then
		
		inreg1(47 DOWNTO 24)<=audio1_x(23 DOWNTO 0);
		inreg1(23 DOWNTO 0)<=audio2_x(23 DOWNTO 0);
		
		inreg2(47 DOWNTO 24)<=audio3_x(23 DOWNTO 0);
		inreg2(23 DOWNTO 0)<=audio4_x(23 DOWNTO 0);
		
		inreg3(47 DOWNTO 24)<=audio5_x(23 DOWNTO 0);
		inreg3(23 DOWNTO 0)<=audio6_x(23 DOWNTO 0);
		
		
		inreg4(47 DOWNTO 24)<=audio7_x(23 DOWNTO 0);
		inreg4(23 DOWNTO 0)<=audio8_x(23 DOWNTO 0);
		
		inreg5(47 DOWNTO 24)<=audio9_x(23 DOWNTO 0);
		inreg5(23 DOWNTO 0)<=audio10_x(23 DOWNTO 0);
		reset1<='1';
		
		end if;
		
		
		if (reset2='1' and lrclk='0') then
			outreg(239 DOWNTO 192)<=inreg1(47 DOWNTO 0);
			outreg(191 DOWNTO 144)<=inreg2(47 DOWNTO 0);
			outreg(143 DOWNTO 96)<=inreg3(47 DOWNTO 0);
			outreg(95 DOWNTO 48)<=inreg4(47 DOWNTO 0);
			outreg(47 DOWNTO 0)<=inreg5(47 DOWNTO 0);
			tdm_data <= inreg1(47);
			elsif rising_edge(mclk) then
			outreg(239 DOWNTO 1)<=outreg(238 DOWNTO 0);-- sll 1
			tdm_data <= outreg(238);
			end if;
		
		if rising_edge(mclk) then
			tdm_fsynch<=reset2 and not lrclk;-- 
		end if;
	end process;
	tdm_sclk<=not mclk;	
------------------------------------------------------------------			
--	process (mclk)--shift in I2S and store in inreg's
--	BEGIN
--	if falling_edge(mclk) then
--		lr_int_1<=lrclk;
--		lr_int_2<=lr_int_1;
--	end if;
--	end process;
	------------------------------------------------------------------
--	process (lrclk)--shift in I2S and store in inreg's
--	BEGIN
--	if falling_edge(lrclk) then
--		
--		inreg1(47 DOWNTO 24)<=audio1(23 DOWNTO 0);
--		inreg1(23 DOWNTO 0)<=audio2(23 DOWNTO 0);
--		
--		inreg2(47 DOWNTO 24)<=audio3(23 DOWNTO 0);
--		inreg2(23 DOWNTO 0)<=audio4(23 DOWNTO 0);
--		
--		inreg3(47 DOWNTO 24)<=audio5(23 DOWNTO 0);
--		inreg3(23 DOWNTO 0)<=audio6(23 DOWNTO 0);
--		
--		
--		inreg4(47 DOWNTO 24)<=audio7(23 DOWNTO 0);
--		inreg4(23 DOWNTO 0)<=audio8(23 DOWNTO 0);
--		
--		inreg5(47 DOWNTO 24)<=audio9(23 DOWNTO 0);
--		inreg5(23 DOWNTO 0)<=audio10(23 DOWNTO 0);
--		
--		end if;
--	end process;
	------------------------------------------------------------------
	-----------------------------------------------------------
	--reset6<=reset5 and lrclk;	--tdm frame synch
	
--	process (mclk)--latch tdm data and shift out
--	BEGIN
--		--if falling_edge(mclk) then
--			if (reset2='1') then
--			outreg(239 DOWNTO 192)<=inreg1(47 DOWNTO 0);
--			outreg(191 DOWNTO 144)<=inreg2(47 DOWNTO 0);
--			outreg(143 DOWNTO 96)<=inreg3(47 DOWNTO 0);
--			outreg(95 DOWNTO 48)<=inreg4(47 DOWNTO 0);
--			outreg(47 DOWNTO 0)<=inreg5(47 DOWNTO 0);
--			tdm_data <= inreg1(47);
--			elsif rising_edge(mclk) then
--			outreg(239 DOWNTO 1)<=outreg(238 DOWNTO 0);-- sll 1
--			tdm_data <= outreg(238);
--			end if;
--		
--		if rising_edge(mclk) then
--			tdm_fsynch<=reset2;-- 
--		end if;
--		tdm_sclk<=not mclk;	
----		if(reset2='1') then
----		tdm_data <= inreg1(47);
----		else
----		tdm_data <= outreg(238);
----		end if;
--
--	end process;
		----------------------------------------------------------------
	
	
	
	
	
END a;
