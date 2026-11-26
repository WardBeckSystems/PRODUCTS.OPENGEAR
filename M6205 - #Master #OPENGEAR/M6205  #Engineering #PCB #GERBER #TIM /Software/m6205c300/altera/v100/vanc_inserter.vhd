LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY vanc_inserter IS
		
		PORT(
		clock					: in	STD_LOGIC;
		hd_lock					: in	STD_LOGIC;
		reset					: in	STD_LOGIC;--reset error flags
		payload					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		payload2				: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		vanc_space				: in	STD_LOGIC;
		hanc_space				: in	STD_LOGIC;
		line_num_sel			: in	STD_LOGIC_VECTOR(3 DOWNTO 0);--line count in
		line_num				: in	STD_LOGIC_VECTOR(10 DOWNTO 0);--line count in
		anc_data_out			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		read_clk_en				: out	STD_LOGIC;
		read_clk_en2				: out	STD_LOGIC
		
		);
END vanc_inserter;

ARCHITECTURE a OF vanc_inserter IS
		SIGNAL parity1 : STD_LOGIC;--frame count parity
		SIGNAL parity2 : STD_LOGIC;--
		SIGNAL parity3 : STD_LOGIC;--
		
		SIGNAL vanc_line : STD_LOGIC;--signal to insert vanc on current line
		SIGNAL vanc_line_1 : STD_LOGIC;--one clock delay
		SIGNAL vanc_line_2 : STD_LOGIC;--two clock delay
		SIGNAL vanc_line_3 : STD_LOGIC;--three clock delay
		SIGNAL counter1 : STD_LOGIC_VECTOR(8 DOWNTO 0);--
		SIGNAL counter1x : STD_LOGIC_VECTOR(8 DOWNTO 0);--
		SIGNAL anc_data_out_int : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL anc_data_out_int2 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL cs : STD_LOGIC_VECTOR(7 DOWNTO 0);--
		SIGNAL frame_count1 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL frame_count2 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL frame_count3 : STD_LOGIC_VECTOR(9 DOWNTO 0);--
		SIGNAL frame_count			: STD_LOGIC_VECTOR(15 DOWNTO 0);
BEGIN
	process (clock,vanc_space)
	BEGIN
	if falling_edge(vanc_space) THEN
	parity1<=(
		(frame_count(15) xor frame_count(14)) xor (frame_count(13) xor frame_count(12)) 
		);--
	
	parity2<=(
		((frame_count(4) xor frame_count(5)) xor (frame_count(6) xor frame_count(7))) xor
		((frame_count(8) xor frame_count(9)) xor  (frame_count(10) xor frame_count(11)))
		);--
	
	parity3<=(
		(frame_count(3) xor frame_count(2)) xor (frame_count(1) xor frame_count(0)) 
		);--
		
	frame_count<=frame_count+1;
	
	frame_count1(9)<= not parity1;
	frame_count1(8)<=parity1;
	frame_count1(7 downto 4)<="0000";
	frame_count1(3 downto 0)<=frame_count(15 downto 12);
	
	frame_count2(9)<= not parity2;
	frame_count2(8)<=parity2;
	frame_count2(7 downto 0)<=frame_count(11 downto 4);
	
	frame_count3(9)<= not parity3;
	frame_count3(8)<=parity3;
	frame_count3(7 downto 4)<=frame_count(3 downto 0);
	frame_count3(3 downto 0)<=payload(3 downto 0);
	end if;
	
	if falling_edge(hanc_space) THEN
		----detect line for insertion--force line 10 for now
		if (line_num="00000001010") then
			vanc_line<='1';
		else
			vanc_line<='0';
		end if;
	end if;
	
	
	if rising_edge(clock) THEN	--delay for correct position
		vanc_line_1<=vanc_line;
		vanc_line_2<=vanc_line_1;
		vanc_line_3<=vanc_line_2;
	
		if (counter1="000000000") then
			read_clk_en<='0';
			read_clk_en2<='0';
		elsif (counter1="000000001") then  --//was 1000
			read_clk_en<='1';
			
--		elsif (counter1="010001100") then  --//was 1000
--			read_clk_en2<='1';
		end if;
	end if;
	
		if (vanc_line_3='0') THEN
			counter1<="000000000";
			--counter1x<="000000000";
		elsif rising_edge(clock) THEN	
			if counter1<"111111111" then
			counter1<=counter1+1;
			--counter1<=counter1x;
			end if;
	--	end if;
--if rising_edge(clock) THEN	
	
case counter1 is
	when "000000000" =>
		anc_data_out_int<="0001000010";
--first sub frame cffc
	when "000000001" =>-- first vanc line word
		anc_data_out_int<="0000000000";--adf 000
	when "000000010" =>
		anc_data_out_int<="1111111111";	--adf 3ff-1
	when "000000011" =>
		anc_data_out_int<="1111111111";	--adf 3ff-2
	when "000000100" =>
		anc_data_out_int<="0101000101";	--DID 145
	when "000000101" =>
		anc_data_out_int<="0100000001";	--sdid 101
	when "000000110" =>
		anc_data_out_int<="1011111111";	--data count2ff for now (127 byte payload)
	when "000000111" =>
		anc_data_out_int<="0100001000";	--descriptor1 108 method A--"1000001100";	--descriptor1 20c method A
--cs<="01110000";
--	when "000001101" =>
--		anc_data_out_int<=frame_count1;	--13
--	when "000001110" =>
--		anc_data_out_int<=frame_count2;	--13
--	when "000001111" =>
--		anc_data_out_int<=frame_count3;	--13



--when "010000101" =>
--		anc_data_out_int<="1000001010";-- 0a
--when "010000110" =>
--		anc_data_out_int<="1000001010";-- 0a
	
	--when "010000110" =>--262
	--anc_data_out_int(9 downto 0)<="1010101100";--cs;--"1010101100";	--checksum
--	anc_data_out_int(9)<='1';
--	anc_data_out_int(8)<='0';
	
--	anc_data_out_int(8)<=(
--		((cs(7) xor cs(6)) xor (cs(5) xor cs(4))) xor
--		((cs(3) xor cs(2)) xor  (cs(1) xor cs(0)))
--		);--
--	
--	anc_data_out_int(9)<=not (
--		((cs(7) xor cs(6)) xor (cs(5) xor cs(4))) xor
--		((cs(3) xor cs(2)) xor  (cs(1) xor cs(0)))
--		);--
	
	--second subframe 3ff3
--	when "010000111" =>
--		anc_data_out_int<="0000000000";--adf 000
--	when "010001000" =>
--		anc_data_out_int<="1111111111";	--adf 3ff-1
--	when "010001001" =>
--		anc_data_out_int<="1111111111";	--adf 3ff-2
--	when "010001010" =>
--		anc_data_out_int<="0101000101";	--DID 145
--	when "010001011" =>
--		anc_data_out_int<="0100000001";	--sdid 101
--	when "010001100" =>
--		anc_data_out_int<="0101000000";	--data count 140 64 for now (full packet)
--	when "010001101" =>
--		anc_data_out_int<="0100001110";	--descriptor2 10e method A
--		
--	
--	when "010010011" =>
--		anc_data_out_int2<=frame_count1;	--13
--	when "010010100" =>
--		anc_data_out_int2<=frame_count2;	--13
--	when "010010101" =>
--		anc_data_out_int2<=frame_count3;	--13
--
--when "011001010" =>
--		anc_data_out_int2<="1000001010";-- 0a	
--when "011001011" =>
--		anc_data_out_int2<="1000001010";-- 0a
--when "011001100" =>
--		anc_data_out_int2<="1000001010";-- 0a
--when "011001101" =>
--		anc_data_out_int2<="1000001010";-- 0a	
--when "011001110" =>
--		anc_data_out_int2<="0100001010";	--checksum		
--		
when others =>
		anc_data_out_int<=payload;
		--anc_data_out_int2<=payload2;
		--cs<=cs+payload;
end case;    
  end if;	      
--		if counter1="010000110" then
--			anc_data_out<="1010101100";	
--		elsif counter1="011001101" then
--			anc_data_out<="1010101010";		 
		if counter1<"100001111" then--<270
			anc_data_out<=anc_data_out_int;
			            
--		elsif counter1<"011011101" then--<392
--			anc_data_out<=anc_data_out_int2;
		else	
			anc_data_out<="0001000001";
		end if;

	end process;
END a;


		