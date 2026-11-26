LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--
--Master clock from CS8416 is 24576 at 96K and 49152 at 192K
--For the ak4396 divide mclk by 2 at when 192K is detected
--set ak4396 for normal for 48K double for 96K and quad for 192K


ENTITY SR_DETECT_192 IS
		PORT(
		mclk_in			: in	STD_LOGIC;--from cs8416
		ref				: in	STD_LOGIC;--500 Hz square wave from atmel
	
		
			
		mclk_out		: out STD_LOGIC;
		det_96			: buffer STD_LOGIC;--sample rate greater than 60k	
		det_192			: buffer STD_LOGIC;--sample rate greater than 125k
		
		test1		: out STD_LOGIC;
		test2		: out STD_LOGIC;
		test3		: out STD_LOGIC;
		test4		: out STD_LOGIC
		
		
		);
		
END SR_DETECT_192;

ARCHITECTURE a OF SR_DETECT_192 IS
	signal counter1	:STD_LOGIC_VECTOR(16 DOWNTO 0);--used to detect 96 and 192k
	signal counter2	:STD_LOGIC_VECTOR(2 DOWNTO 0);--used to latch 192
	signal counter3	:STD_LOGIC_VECTOR(2 DOWNTO 0);--used to latch 96K
	signal counter4	:STD_LOGIC_VECTOR(2 DOWNTO 0);--ref input divider
	signal mclk_int_2	:STD_LOGIC;--mclkin/2
	signal mclk_int_4	:STD_LOGIC;--mclkin/4
	
	signal det_192_int	:STD_LOGIC;--active at 125K
	signal det_96_int	:STD_LOGIC;--active at 60K
	signal det_192_int2	:STD_LOGIC;--active at 135K
	signal det_96_int2	:STD_LOGIC;--active at 70K
	signal det_192_int_latch	:STD_LOGIC;
	signal det_96_int_latch	:STD_LOGIC;
	
	signal det_192_out	:STD_LOGIC;--
	signal det_96_out	:STD_LOGIC;--
	
BEGIN
		
	process (mclk_in,ref)
	BEGIN
	
	if rising_edge(ref) then
	counter4<=counter4+1;
	end if;
	
	
	if ref='0' then
	counter1<="00000000000000000";
	elsif rising_edge(mclk_in) then
	counter1<=counter1+1;
	end if;
	
	if rising_edge(mclk_in) then
	mclk_int_2<=not mclk_int_2;
	end if;
	
	if rising_edge(mclk_int_2) then
	mclk_int_4<=not mclk_int_4;
	end if;
	
	if falling_edge(mclk_in) then
		if (counter1 > "00111110100000000") then	--	125K threshold
			det_192_int<='1';
			else 
			det_192_int<='0';
		end if;	
		
		if (counter1 > "00011110000000000") then	--	60K threshold
			det_96_int<='1';
			else 
			det_96_int<='0';
		end if;	
		
		if (counter1 > "01000011100000000") then	--	135K use 2 detectors for hysterysis
			det_192_int2<='1';
			else 
			det_192_int2<='0';
		end if;	
		
		if (counter1 > "00100011000000000") then	--	70K use 2 detectors for hysterysis
			det_96_int2<='1';
			else 
			det_96_int2<='0';
		end if;	
		
		
	end if;
------------------------------------------	
-------det 96
	if counter4(2)='0' then
		counter3<="000";
		elsif (rising_edge(det_96_int))  then
		counter3<=counter3+1;
	end if;
	
	if counter4(2)='0' then
		det_96_int_latch<='0';
	elsif rising_edge (counter3(1)) then
		det_96_int_latch<='1';
	end if;
	
	
	if counter4(2)='1' then
		if rising_edge (counter4(1)) then
			det_96_out<=det_96_int_latch;
		end if;
	end if;
	
-----------------------------------	
-----detect 192
	if counter4(2)='0' then
		counter2<="000";
		elsif rising_edge(det_192_int)  then
		counter2<=counter2+1;
	end if;
	
	if counter4(2)='0' then
		det_192_int_latch<='0';
	elsif rising_edge (counter2(1)) then
		det_192_int_latch<='1';
	end if;
	
	if counter4(2)='1' then
		if rising_edge (counter4(1)) then
		det_192_out<=det_192_int_latch;
		end if;
	end if;	
------------------------------------------------	

--add hysterysis

	if det_96_out='0' then
	det_96<='0';
	elsif rising_edge(det_96_int2) then
	det_96<='1';
	end if;
	
	if det_192_out='0' then
	det_192<='0';
	elsif rising_edge(det_192_int2) then
	det_192<='1';
	end if;
	
	end process;
		
	mclk_out<=(mclk_in and not det_96 and not det_192) or (mclk_int_2 and det_96 and not det_192) 
				or (mclk_int_4  and  det_192);
	
	test1<=det_96_out;
	test2<=det_192_out;
	test3<=counter4(2);
	test4<=det_192_int_latch;
END a;	