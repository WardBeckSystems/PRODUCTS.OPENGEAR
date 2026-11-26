LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--
--Master clock from CS8416 is 24576 at 96K and 49152 at 192K
--For the ak4396 divide mclk by 2 at when 192K is detected
--set ak4396 for normal for 48K double for 96K and quad for 192K


ENTITY mclk_sel IS
		PORT(
		mclk_in_ext		: in	STD_LOGIC;--from cs8416 scaled for adc
		ref_mclk		: in	STD_LOGIC;--from cs8416 unscaled for aes
		int_mclk_33		: in	STD_LOGIC;--local osc 33.868
		int_mclk_24		: in	STD_LOGIC;--local osc 24.576
		int_mclk_49		: in	STD_LOGIC;--local osc  for 192	
		det_96			: in	STD_LOGIC;--
		det_192			: in	STD_LOGIC;--
		
		ref				: in	STD_LOGIC_vector(1 downto 0);--ref source
		sr				: in	STD_LOGIC_vector(2 downto 0);--int sample rate 44.1,48,96,192
		mclk_11			: in	STD_LOGIC;--
		mclk_8			: in	STD_LOGIC;--
		dfs				:out	STD_LOGIC_vector(1 downto 0);--adc sample speed <48=00,96=01,192=10
		mclk_out_5394		: out STD_LOGIC	;	
		mclk_out_aes		: out STD_LOGIC
				);
END mclk_sel;

ARCHITECTURE a OF mclk_sel IS
	
	signal int_mclk_24_2	:STD_LOGIC;--int_mclk_24/2
	signal int_mclk_8	:STD_LOGIC;--int_mclk_24/3
	signal int_mclk_11	:STD_LOGIC;--int_mclk_33/3
--	signal counter1		:STD_LOGIC_vector(1 downto 0);
--	signal latch1_3	:STD_LOGIC;--latches divide by 3 pulse
--	
--	signal counter2		:STD_LOGIC_vector(1 downto 0);
--	signal latch2_3	:STD_LOGIC;--latches divide by 3 pulse
	
	
BEGIN
		
	process (ref,int_mclk_24,int_mclk_33)
	BEGIN
	---------------------------------
	if rising_edge(int_mclk_24) then
	int_mclk_24_2<=not int_mclk_24_2;
	end if;
	
	if ref="11" then --internal
		
		if sr="000" then--32
			mclk_out_5394<=mclk_8;
			mclk_out_aes<=mclk_8;
			dfs(1 downto 0)<="00";
		elsif sr="001" then--44.1
			mclk_out_5394<=mclk_11;--11M for 44.1
			mclk_out_aes<=mclk_11;
			dfs(1 downto 0)<="00";
		elsif sr="010" then--48
			mclk_out_5394<=int_mclk_24_2;
			mclk_out_aes<=int_mclk_24_2;
			dfs(1 downto 0)<="00";
		elsif sr="011" then--96
			mclk_out_5394<=int_mclk_24_2;
			mclk_out_aes<=int_mclk_24;
			dfs(1 downto 0)<="01";
		else-- sr="011" then--192
			mclk_out_5394<=int_mclk_24_2;
			mclk_out_aes<=int_mclk_49;
			dfs(1 downto 0)<="10";
		end if;
	else
		mclk_out_5394<=mclk_in_ext;
		mclk_out_aes<=ref_mclk;
		
		if det_96='0' and det_192='0' then
		dfs(1 downto 0)<="00";
		elsif det_96='1' and det_192='0' then
		dfs(1 downto 0)<="01";
		else 
		dfs(1 downto 0)<="10";
		end if;
		
	end if;	
	end process;
	
END a;	