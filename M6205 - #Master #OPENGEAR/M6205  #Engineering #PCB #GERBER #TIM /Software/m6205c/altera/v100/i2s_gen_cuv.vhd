LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2s_gen_cuv IS
-- generates i2s with cuvz in the same structure as 8416
--created for D6203
		PORT(
		
		
		i2s_out					: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		sclk_out				: out	STD_LOGIC;
		mclk_out				: out	STD_LOGIC;
		ref_lrck				: in	STD_LOGIC;
		ref_sclk				: in	STD_LOGIC;
		ref_data				: in	STD_LOGIC;
		ref_mclk				: in	STD_LOGIC;
		ref_sel					: in	STD_LOGIC_vector(1 downto 0);
		mclk_int					: in	STD_LOGIC);
		
END i2s_gen_cuv;

ARCHITECTURE a OF i2s_gen_cuv IS
	--signal sample_countA	:STD_LOGIC_VECTOR(5 DOWNTO 0);
	--signal sample_countA_r	:STD_LOGIC_VECTOR(5 DOWNTO 0);
	signal i2s_counter	:STD_LOGIC_VECTOR(7 DOWNTO 0);
	signal tcb_counter	:STD_LOGIC_VECTOR(7 DOWNTO 0);
	signal tcb_flag		:STD_LOGIC;
		signal shiftout		:STD_LOGIC_VECTOR(63 DOWNTO 0);
	--signal outregA		:STD_LOGIC_VECTOR(23 DOWNTO 0);
	--signal outregB		:STD_LOGIC_VECTOR(23 DOWNTO 0);
	signal reset1 		:STD_LOGIC;
	signal load 		:STD_LOGIC;
	signal internal 		:STD_LOGIC;
	signal cs 		:STD_LOGIC;--channel status bit
	
--  -20dBFS at 48 K sample rate
CONSTANT sd0 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000011010101110110101";--01ABB5
CONSTANT sd1 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000110101000000011001";--035019
CONSTANT sd2 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001001110010111111010";--04e5fa
CONSTANT sd3 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=x"066666";--b"000001100110011001100110";--066666

CONSTANT sd4 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001111100101011001010";--07caca
CONSTANT sd5 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010010000110100001100";--090d0c
CONSTANT sd6 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010100010011110101001";--0A27a9
CONSTANT sd7 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010110001010111001011";--0B15cb

CONSTANT sd8 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010111101001101011110";--0Bd35e
CONSTANT sd9 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011000101110100100101";--0C5d25
CONSTANT sd10 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001011000011000100";--0Cb0c4
CONSTANT sd11 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001100110011001101";--0Ccccd

CONSTANT sd12 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011001011000011000100";--CB0C4
CONSTANT sd13 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000011000101110100100101";--C5D25
CONSTANT sd14 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010111101001101011110";--BD35E
CONSTANT sd15 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010110001010111001011";--B15CB

CONSTANT sd16 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010100010011110101001";--A27A9
CONSTANT sd17 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000010010000110100001100";--90D0C
CONSTANT sd18 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001111100101011001010";--7CACA
CONSTANT sd19 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001100110011001100110";--66666

CONSTANT sd20 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000001001110010111111010";--4E5FA
CONSTANT sd21 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000110101000000011001";--35019
CONSTANT sd22 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000011010101110110101";--1ABB5
CONSTANT sd23 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000000000000000000000";

CONSTANT sd24 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111100101010001001011";--FE544B
CONSTANT sd25 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111001010111111100111";--FCAFE7
CONSTANT sd26 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110110001101000000110";--FB1A06
CONSTANT sd27 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110011001100110011010";--F9999A

CONSTANT sd28 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110000011010100110110";--F83536
CONSTANT sd29 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101101111001011110100";--F6F2F4
CONSTANT sd30 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101011101100001010111";--F5D857
CONSTANT sd31 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101001110101000110101";--F4EA35

CONSTANT sd32 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101000010110010100010";--F42CA2
CONSTANT sd33 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100111010001011011011";--F3A2DB
CONSTANT sd34 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110100111100111100";--F34F3C
CONSTANT sd35 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110011001100110011";--F33333

CONSTANT sd36 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100110100111100111100";--F34F3C
CONSTANT sd37 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111100111010001011011011";--F3A2DB
CONSTANT sd38 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101000010110010100010";--F42CA2
CONSTANT sd39 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101001110101000110101";--F4EA35

CONSTANT sd40 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101011101100001010111";--F5D857
CONSTANT sd41 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111101101111001011110100";--F6F2F4
CONSTANT sd42 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110000011010100110110";--F83536
CONSTANT sd43 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110011001100110011010";--F9999A

CONSTANT sd44 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111110110001101000000110";--FB1A06
CONSTANT sd45 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111001010111111100111";--FCAFE7
CONSTANT sd46 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"111111100101010001001011";--FE544B
CONSTANT sd47 : STD_LOGIC_VECTOR(23 DOWNTO 0) :=b"000000000000000000000000";--0
-----------------------------------------




BEGIN
	
process(mclk_int,ref_mclk,ref_sel)
begin


	if rising_edge(mclk_int) then
		i2s_counter<=i2s_counter+1;--i2s_counter(7)=lrck,i2s_counter(1)=sclk,for internal
	end if;	
		
		
	if ref_sel="11" then ----internal reference
		internal<='1';	
	
--		i2s_out<=shiftout(63);			
--		lrclk_out<=	not i2s_counter(7);			
--		sclk_out<=i2s_counter(1);	--CHANGE BACK TO 1		
--		mclk_out<=mclk_int;		
		
--	elsif	ref_sel="00" then--external reference
--		i2s_out<=ref_data;			
--		lrclk_out<=ref_lrck;			
--		sclk_out<=ref_sclk;			
--		mclk_out<=ref_mclk;				
	else	
	internal<='0';		
--	i2s_out<='0';			
--		lrclk_out<='0';			
--		sclk_out<='0';			
--		mclk_out<='0';	
	end if;
				
						
						
	
---generate load pulse for outreg	
			if falling_edge(i2s_counter(7)) THEN
		 	load<='1';
			end if;	
		
			if i2s_counter(7)='1' then
			reset1<='0';
			elsif rising_edge(i2s_counter(1)) and load='1' THEN
		 	reset1<='1';
			end if;
			
			if reset1='1' then
			load<='0';
			end if;
-----------------------------------------

	if rising_edge(load) then
				if tcb_counter="10111111" then --if 191 
				tcb_counter<="00000000";
				tcb_flag<='1';
				elsif (tcb_counter="00010010" or tcb_counter="00010011" or tcb_counter="00010101") then --if 18,19,21 
				cs<='1';
				else
				tcb_counter<=tcb_counter+1;
				tcb_flag<='0';
				cs<='0';
				end if;
			end if;



		if load='1' then
		shiftout(63)<='0';
		shiftout(62 downto 39)<=sd47;--outregA;--CHA
		shiftout(38)<='0';
		shiftout(37)<=cs;--'0';
		shiftout(36)<=tcb_flag;
		shiftout(35)<=tcb_flag;--'0';
		shiftout(34)<='0';
		shiftout(33)<='0';
		shiftout(32)<='0';
		
		shiftout(31)<='0';
		shiftout(30 downto 7) <=sd47;--outregB;--CHB
		shiftout(6)<='0';
		shiftout(5)<='0';
		shiftout(4)<='0';
		shiftout(3)<='0';
		shiftout(2)<='0';
		shiftout(1)<='0';
		shiftout(0)<='0';
	
		elsif falling_edge(i2s_counter(1)) then
		shiftout(63 downto 1)<=shiftout(62 downto 0);
		
		end if;
		--I2S_out	<=shiftout(63);--(shiftout(63) and not A_off and not lrclk) or
					-- (shiftout(63) and not B_off and  lrclk);
		
end process;

		i2s_out<=(shiftout(63) and internal) or (ref_data and not internal);			
		lrclk_out<=	(not i2s_counter(7)and internal) or (ref_lrck and not internal);			
		sclk_out<=(i2s_counter(1)and internal) or (ref_sclk and not internal);	
		mclk_out<=(mclk_int and internal) or (ref_mclk and not internal);		
		

end;

		
			
			