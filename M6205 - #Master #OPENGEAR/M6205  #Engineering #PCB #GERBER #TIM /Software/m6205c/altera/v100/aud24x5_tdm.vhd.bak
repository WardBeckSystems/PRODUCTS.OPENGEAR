LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY aud24x5_tdm IS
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
		
END aud24x5_tdm;

ARCHITECTURE a OF aud24x5_tdm IS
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
	process (mclk)--shift in I2S and store in inreg's
	BEGIN
	if rising_edge(mclk) then
		lr_int_1<=lrclk;
		lr_int_2<=lr_int_1;
	end if;
	end process;
	------------------------------------------------------------------
	process (lrclk)--shift in I2S and store in inreg's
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
	--reset6<=reset5 and lrclk;	--tdm frame synch
	tdm_fsynch<=reset2;-- and not lrclk;--reset6;	
	process (mclk)--latch tdm data and shift out
	BEGIN
		--if falling_edge(mclk) then
			if (reset2='1') then
			outreg(239 DOWNTO 192)<=inreg1(47 DOWNTO 0);
			outreg(191 DOWNTO 144)<=inreg2(47 DOWNTO 0);
			outreg(143 DOWNTO 96)<=inreg3(47 DOWNTO 0);
			outreg(95 DOWNTO 48)<=inreg4(47 DOWNTO 0);
			outreg(47 DOWNTO 0)<=inreg5(47 DOWNTO 0);
			
			elsif falling_edge(mclk) then
			
			outreg(239 DOWNTO 1)<=outreg(238 DOWNTO 0);-- sll 1
			
		end if;
		
		if(reset2='1') then
		tdm_data <= inreg1(47);
		else
		tdm_data <= outreg(238);
		end if;
	end process;
		----------------------------------------------------------------
	sync <=reset4;--sync used as test probe 
	
	
	
	
END a;
