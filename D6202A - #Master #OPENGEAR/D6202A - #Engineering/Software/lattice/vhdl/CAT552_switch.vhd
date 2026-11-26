LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY CAT552_switch IS
		PORT(
		LRCLK1				: IN	STD_LOGIC;
		SCLK1				: IN	STD_LOGIC;
		AUD1_1				: IN	STD_LOGIC;
		AUD1_2				: IN	STD_LOGIC;
		
		LRCLK2				: IN	STD_LOGIC;
		SCLK2				: IN	STD_LOGIC;
		AUD2_1				: IN	STD_LOGIC;
		AUD2_2				: IN	STD_LOGIC;
		
		mclk1		: IN	STD_LOGIC;
		mclk2		: IN	STD_LOGIC;
		
		sel0				: IN	STD_LOGIC;
		sel1				: IN	STD_LOGIC;				
		LRCLK				: out	STD_LOGIC;
		SCLK				: out	STD_LOGIC;
		AUD1				: out	STD_LOGIC;
		mclk_out			: out	STD_LOGIC);
		
END CAT552_switch;

ARCHITECTURE a OF CAT552_switch IS
	
BEGIN
	
	SCLK<= (SCLK1 and not sel1) or (SCLK2 and  sel1);
	LRCLK<= (LRCLK1 and not sel1) or (LRCLK2 and  sel1);
	AUD1<= (AUD1_1 and not sel1 and not sel0) 
			or (AUD1_2 and not sel1 and  sel0)
			or (AUD2_1 and  sel1 and not sel0)
			or (AUD2_2 and  sel1 and  sel0);	
	mclk_out<=	(mCLK1 and not sel1) or (mCLK2 and  sel1);	
			
END a;
