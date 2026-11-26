LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--atmel shifts 10 x 32 bit words through fpga to sharc
--first 6 pass through to sharc, second 4 are picked up in fpga
--sharc outputs data back to atmel, last word is available in fpga (10th word)
--100 x 32 bit words for meta data

ENTITY cntrl_tdm_if IS
		PORT(
		fsin			: in	STD_LOGIC;--from atmel
		sclkin			: in	STD_LOGIC;--from atmel
		datain			: in	STD_LOGIC;--from atmel
		
			
		fsout		: out	STD_LOGIC;--to sharc
		sclkout		: out	STD_LOGIC;--to sharc
		dataout		: out	STD_LOGIC;--to sharc
		test		: out	STD_LOGIC;
		
		datain2			: in	STD_LOGIC;--from sharc
		dataout2		: out	STD_LOGIC;--to atmel from sharc
		
		p1		: in	STD_LOGIC_vector(31 downto 0);
		p2		: in	STD_LOGIC_vector(31 downto 0);
		p3		: in	STD_LOGIC_vector(31 downto 0);
		p4		: in	STD_LOGIC_vector(31 downto 0);
		J1		: out	STD_LOGIC_vector(31 downto 0);
		
		meta_data			: in	STD_LOGIC_vector(7 downto 0);
		fifo_read_en		: out	STD_LOGIC;
		fifo_read_clock		: out	STD_LOGIC
		);
		
END cntrl_tdm_if;

ARCHITECTURE a OF cntrl_tdm_if IS

		SIGNAL counter 				: STD_LOGIC_VECTOR(11 DOWNTO 0);
		SIGNAL shifter 				: STD_LOGIC_VECTOR(127 DOWNTO 0);
		SIGNAL shifter_data			: STD_LOGIC;
		SIGNAL output_latch			: STD_LOGIC_VECTOR(31 DOWNTO 0);
		SIGNAL fifo_read_en_sig		: STD_LOGIC;
		SIGNAL serial_meta			: STD_LOGIC;
		SIGNAL meta_data_reg 		: STD_LOGIC_VECTOR(7 DOWNTO 0);
		
BEGIN
	
	process (fsin,sclkin)--create output fsynch, fsout needs one pos edge of clock while high
		BEGIN
		if fsin='1' then
		fsout<='1';
		elsif falling_edge(sclkin)then
		fsout<='0';
		end if;

		--bit counter and shifter
		if fsin='1' then
		counter<="000000000000";
				
		elsif falling_edge(sclkin)then
				counter<=counter+1;
		end if;

		if fsin='1' then
		--latch data
			shifter(127 downto 96)<=p1(31 downto 0);
			shifter(95 downto 64)<=p2(31 downto 0);
			shifter(63 downto 32)<=p3(31 downto 0);
			shifter(31 downto 0)<=p4(31 downto 0);
			
			j1<=output_latch(31 downto 0);

		elsif falling_edge(sclkin)then

				
				if counter>"000010111110" then 
				shifter(127 downto 1)<=shifter(126 downto 0);
				shifter(0)<='0';
				shifter_data<=shifter(127);
				end if;	
				
				output_latch(0)<=datain2;
				output_latch(31 downto 1)<=	output_latch(30 downto 0);		
		
					
		end if;

					if counter<"000011000000" then --192
						dataout<=datain;
					elsif counter>"000100111111" then --319
						dataout<=serial_meta;
					else
						dataout<=shifter_data;
					end if;			
		
				
		if counter>"000100111110" then --319
			fifo_read_en_sig<='1';
		else
			
			fifo_read_en_sig<='0';
		end if;		
		
		if falling_edge(sclkin)then				
		fifo_read_en<=fifo_read_en_sig;
		end if;
		
		
	--need to create read enable for fifo
	--need to create read clock every 8 sclks
	
	if falling_edge(counter(2))then				
		meta_data_reg<=meta_data;
		end if;
	end process;
	
	with (counter(2 downto 0)) select
			serial_meta<=meta_data_reg(7) when "000",
			meta_data_reg(6) when "001",
			meta_data_reg(5) when "010",
			meta_data_reg(4) when "011",
			meta_data_reg(3) when "100",
			meta_data_reg(2) when "101",
			meta_data_reg(1) when "110",
			meta_data_reg(0) when "111";
		
	
	fifo_read_clock<=counter(2);
	sclkout<=sclkin;			
	dataout2<=datain2;
	
END a;	