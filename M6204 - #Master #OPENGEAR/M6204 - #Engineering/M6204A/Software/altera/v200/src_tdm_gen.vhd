LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY src_tdm_gen IS
		PORT(
		mclk				: IN	STD_LOGIC;
		tdm_in1				: IN	STD_LOGIC;
		tdm_in2				: IN	STD_LOGIC;
		tdm_sclk			: OUT	STD_LOGIC;
		tdm_fsynch			: buffer	STD_LOGIC;
		
		audio_out1x			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out2			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out3			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out4			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out5			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out6			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out7			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out8			: OUT	STD_LOGIC_vector(23 downto 0);
		
		audio_out9			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out10			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out11			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out12			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out13			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out14			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out15			: OUT	STD_LOGIC_vector(23 downto 0);
		audio_out16			: OUT	STD_LOGIC_vector(23 downto 0);
		count_out			: OUT	STD_LOGIC_vector(7 downto 0)		
		);
END src_tdm_gen;

ARCHITECTURE a OF src_tdm_gen IS
	SIGNAL counter 			: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL shifter1			: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL shifter2			: STD_LOGIC_VECTOR(255 DOWNTO 0);
	--	SIGNAL mclk_2 			: STD_LOGIC;
BEGIN

------------------------------------------------------------------
process (mclk)
	BEGIN
	if tdm_fsynch='1' then
				
		audio_out7<=shifter1(254 DOWNTO 231);	
		audio_out8<=shifter1(222 DOWNTO 199);	
		audio_out5<=shifter1(190 DOWNTO 167);	
		audio_out6<=shifter1(158 DOWNTO 135);	
		audio_out3<=shifter1(126 DOWNTO 103);	
		audio_out4<=shifter1(94 DOWNTO 71);	
		audio_out1x<=shifter1(62 DOWNTO 39);	
		audio_out2<=shifter1(30 DOWNTO 7);	
		
		audio_out15 <=shifter2(254 DOWNTO 231);	
		audio_out16<=shifter2(222 DOWNTO 199);	
		audio_out13<=shifter2(190 DOWNTO 167);	
		audio_out14<=shifter2(158 DOWNTO 135);	
		audio_out11<=shifter2(126 DOWNTO 103);	
		audio_out12<=shifter2(94 DOWNTO 71);		
		audio_out9<=shifter2(62 DOWNTO 39);		
		audio_out10<=shifter2(30 DOWNTO 7);		
				            
	elsif falling_edge(mclk) THEN
	shifter1(0)<=tdm_in1;
	shifter1(255 downto 1)<=shifter1(254 downto 0);
	shifter2(0)<=tdm_in2;
	shifter2(255 downto 1)<=shifter2(254 downto 0);
	end if;
	
	
	
		
	IF rising_edge(mclk) THEN
		counter<=counter+1;
			
		if counter="00000000" then
		tdm_fsynch<='1';
		else
		tdm_fsynch<='0';
		end if;
		
	end if;
	
	end process;
	tdm_sclk<= mclk;
	count_out<=counter;
------------------------------------------------------------------			
	
END a;