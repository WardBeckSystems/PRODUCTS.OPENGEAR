LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY OUTPUT_SELECT IS
		PORT(
		MCLK1				: IN	STD_LOGIC;
		LRCLK1				: IN	STD_LOGIC;
		SCLK1				: IN	STD_LOGIC;
		AUD1_1				: IN	STD_LOGIC;
		AUD1_2				: IN	STD_LOGIC;
		
		MCLK2				: IN	STD_LOGIC;
		LRCLK2				: IN	STD_LOGIC;
		SCLK2				: IN	STD_LOGIC;
		AUD2_1				: IN	STD_LOGIC;
		AUD2_2				: IN	STD_LOGIC;
		
		MCLK3				: IN	STD_LOGIC;
		LRCLK3				: IN	STD_LOGIC;
		SCLK3				: IN	STD_LOGIC;
		
		DADA				: IN	STD_LOGIC;
		DADB				: IN	STD_LOGIC;
		DADC				: IN	STD_LOGIC;
		DADD				: IN	STD_LOGIC;
		DADM				: IN	STD_LOGIC;
			
		SEL0				: IN	STD_LOGIC;
		SEL1				: IN	STD_LOGIC;
		cat0				: IN	STD_LOGIC;
		cat1				: IN	STD_LOGIC;
						
		MCLK_out1			: out	STD_LOGIC;
		LRCLK_out1			: out	STD_LOGIC;
		SCLK_out1			: out	STD_LOGIC;
		OUT1_1				: out	STD_LOGIC;
		OUT1_2				: out	STD_LOGIC;
		OUT1_3				: out	STD_LOGIC;
		OUT1_4				: out	STD_LOGIC;
		
		MCLK_out2			: out	STD_LOGIC;
		LRCLK_out2			: out	STD_LOGIC;
		SCLK_out2			: out	STD_LOGIC;
		OUT2_1				: out	STD_LOGIC;
		OUT2_2				: out	STD_LOGIC;
		OUT2_3				: out	STD_LOGIC;
		OUT2_4				: out	STD_LOGIC;
				
		DAFS				: out	STD_LOGIC;
		DABC				: out	STD_LOGIC);
			
END OUTPUT_SELECT;

ARCHITECTURE a OF OUTPUT_SELECT IS
	--output sel 0-3
	-- 0= no dolby card;, 2 group
	-- 1= dolby 6+2(1 dolby + 1 pcm), 1 group
	-- 2= dolby 8+0(1 dolby), 1 group
	-- 3= dolby 6+LT/RT ,1 group
BEGIN
	MCLK_out1<=(MCLK1 and not sel0) or (MCLK3 and  sel0);
	MCLK_out2<=(MCLK2 and not sel0) or (MCLK3 and  sel0);
	
	LRCLK_out1<=(LRCLK1 and not sel0) or (LRCLK3 and  sel0);
	LRCLK_out2<=(LRCLK2 and not sel0) or (LRCLK3 and  sel0);
	
	SCLK_out1<=(SCLK1 and not sel0) or (SCLK3 and  sel0);
	SCLK_out2<=(SCLK2 and not sel0) or (SCLK3 and  sel0);
	
	OUT1_1	<=(AUD1_1 and not sel0 and not sel1) or (DADA and  (sel0 or sel1));
	OUT1_2	<=(AUD1_2 and not sel0 and not sel1) or (DADB and  (sel0 or sel1));
	
	OUT2_1	<=(AUD2_1 and not sel0 and not sel1) or (DADC and  (sel0 or sel1));
	
	OUT2_2	<=(AUD2_2 and not sel0 and not sel1)
				or (AUD1_2 and  sel0 and  not sel1 and not cat0 and not cat1) or (AUD1_1 and  sel0 and not sel1 and cat0  and not cat1)
				or (AUD2_2 and  sel0 and  not sel1 and not cat0 and  cat1) or (AUD2_1 and  sel0 and not sel1 and cat0  and  cat1)
				or (DADD and not sel0 and  sel1)
				 or (DADM and  sel0 and   sel1);
	
	DAFS <= LRCLK3;
	DABC <= SCLK3;
	
END a;