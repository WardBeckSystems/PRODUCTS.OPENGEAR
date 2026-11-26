LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY hanc_delete IS

		PORT(
		clock					: in	STD_LOGIC;
		data_in					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		hanc_in					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		data_out				: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		line_number				: out	STD_LOGIC_VECTOR(9 DOWNTO 0);--1 to 525
		f_out					: out	STD_LOGIC;
		hanc_pug				: out	STD_LOGIC;
		hanc_switch				: out	STD_LOGIC;
		v_out					: out	STD_LOGIC;
		test1					: out	STD_LOGIC);
		
END hanc_delete;

ARCHITECTURE a OF hanc_delete IS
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
	
	signal hanc	 			:STD_LOGIC;	
	signal hcount_reset	 	:STD_LOGIC;	
	signal hcount	 		:STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal horizontal	 	:STD_LOGIC;	
	signal vertical			:STD_LOGIC;	
	signal pre_vertical		:STD_LOGIC;
	signal field			:STD_LOGIC;	
	
BEGIN
	process (clock)
	BEGIN
	IF falling_edge(clock) THEN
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
	X<=data_in ;
		--x14<=data_in ;
	if hanc='1' then
	data_out<="0000000000" ;
	else
		data_out<=x20;
	end if;
	end if;

IF rising_edge(clock) THEN
	
	if(x23 = "1111111111" and x22 = "0000000000" and x21 = "0000000000") or (x23 = "1111111100" and x22 = "0000000000" and x21 = "0000000000")then
		
		vertical<=  x20(7);--vertical space flag(7 is fieldx20(8) and
		field<=  x20(8);
			if x20(6)='1' then
			horizontal<= x20(6);--
			end if;
				
		if(x22 = "1111111111" and x21 = "0000000000" and x20 = "0000000000") or (x22 = "1111111100" and x21 = "0000000000" and x20 = "0000000000")then
		pre_vertical<=  x19(7);--vertical space flag(7 is fieldx20(8) and
		end if;	--for 8 or 10 bit
	 end if;
	
	if(x19 = "1111111111" and x18 = "0000000000" and x17 = "0000000000") or (x19 = "1111111100" and x18 = "0000000000" and x17 = "0000000000")then
			if x16(6)='0' then
			horizontal<= x20(6);--
			end if;
			
			if x16(6)='1' then
			horizontal<= x20(6);--
			end if;
			
	end if;	--for 8 or 10 bit
	
end if;

end process;
	hanc<='1';
--process (pre_vertical)
--	BEGIN
--	IF rising_edge(pre_vertical) THEN
--	hcount_reset<='1';	
--	end if;
	
--end process;

process (horizontal,pre_vertical)
	BEGIN
	
	
IF rising_edge(pre_vertical)  THEN
	if field='1' then
	hcount_reset<='1';	
	end if;
	end if;
	
	
	
IF rising_edge(horizontal) THEN

	if hcount_reset='1' then
		hcount<="0000000001";
		hcount_reset<='0';
		else
		hcount<=hcount+1;
				
				
		end if;
end if;		
end process;
	test1<=horizontal;
	hanc_pug<=hanc;--for pug core 268 clocks starting at beginning of EAV ending 4 clocks before SAV
	hanc_switch<=horizontal;--horizontal Ancillary space, 268 clocks long between EAV and SAV
	v_out<=vertical;
	f_out<=field;
	line_number(9 DOWNTO 0)<=hcount(9 DOWNTO 0);
END a;