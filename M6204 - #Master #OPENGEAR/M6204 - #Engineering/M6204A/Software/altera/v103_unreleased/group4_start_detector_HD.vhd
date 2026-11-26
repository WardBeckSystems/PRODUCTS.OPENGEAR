LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group4_start_detector_HD IS
		PORT(
		clock					: in	STD_LOGIC;
		data					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		lrclk					: in	STD_LOGIC;
		reset					: in	STD_LOGIC;
		chnl16_a			: out	STD_LOGIC
		
		);
END group4_start_detector_HD;

ARCHITECTURE a OF group4_start_detector_HD IS
	SIGNAL x : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x5 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x6 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x7 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x8 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x9 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x10 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x11 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x12 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x13 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x14 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x15 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x16 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x17 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x18 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x19 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x20 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x21 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x22 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x23 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	
		signal count :STD_LOGIC_VECTOR(7 DOWNTO 0);
	signal audio2 :STD_LOGIC_VECTOR(30 DOWNTO 0);
signal chnl16_a_int :STD_LOGIC;
	
	constant group1_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111";
	constant group2_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110";
	constant group3_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101";
	constant group4_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100";

	
BEGIN
	process (clock,lrclk)
	BEGIN
if rising_edge(clock) THEN
	x23<=x22;
	x22<=x21;
	x21<=x20;
	x20<=x19;
	x19<=x18;
	x18<=x17;
	x17<=x16;
	x16<=x15;
	x15<=x14;
	x14<=x13;
	x13<=x12;
	x12<=x11;
	x11<=x10;
	x10<=x9;
	x9<=x8;
	x8<=x7;
	x7<=x6;
	x6<=x5;
	x5<=x4;
	x4<=x3;
	x3<=x2;
	x2<=x1;
	x1<=x;
	X<=DATA ;
	
	
	--Group 4 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group4_ID) then --"1011100111"
			
			audio2(30 downto 27)<=x(3 downto 0);
			audio2(26 downto 19)<=x1(7 downto 0);
			audio2(18 downto 11)<=x2(7 downto 0);
			audio2(10 downto 7)<=x3(7 downto 4);
							
			else
	
				if audio2(30 DOWNTO 7)=x"aaaaaa" then
				chnl16_a_int<='1';
				else
				chnl16_a_int<='0';
				end if;	
	
			end if;
	
end if;


------
if ((reset='0') or (chnl16_a_int='0')) then
count<="00000000";
elsif rising_edge(lrclk) then
	if count<x"f0" then
	count<=count+1;
	end if;
end if;
if count>200 then
chnl16_a<='1';
else
chnl16_a<='0';
end if;
end process;

END a;

	
	
	
	