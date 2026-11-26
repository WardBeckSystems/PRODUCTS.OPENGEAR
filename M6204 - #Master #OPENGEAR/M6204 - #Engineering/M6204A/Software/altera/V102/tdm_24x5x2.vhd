LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY tdm_24x5x2 IS
		PORT(
		mclk				: IN	STD_LOGIC;
		tdm_fsynch			: in	STD_LOGIC;
		tdm_data1			: in	STD_LOGIC;
		tdm_data2			: in	STD_LOGIC;
		
		audio1x				: out	STD_LOGIC_vector(23 downto 0);
		audio2x				: out	STD_LOGIC_vector(23 downto 0);
		audio3x				: out	STD_LOGIC_vector(23 downto 0);
		audio4x			: out	STD_LOGIC_vector(23 downto 0);
		audio5x			: out	STD_LOGIC_vector(23 downto 0);
		audio6x				: out	STD_LOGIC_vector(23 downto 0);
		audio7x				: out	STD_LOGIC_vector(23 downto 0);
		audio8x				: out	STD_LOGIC_vector(23 downto 0);
		audio9x				: out	STD_LOGIC_vector(23 downto 0);
		audio10x			: out	STD_LOGIC_vector(23 downto 0);
		audio11x				: out	STD_LOGIC_vector(23 downto 0);
		audio12x				: out	STD_LOGIC_vector(23 downto 0);
		audio13x				: out	STD_LOGIC_vector(23 downto 0);
		audio14x				: out	STD_LOGIC_vector(23 downto 0);
		audio15x				: out	STD_LOGIC_vector(23 downto 0);
		audio16x				: out	STD_LOGIC_vector(23 downto 0);
		audio17x				: out	STD_LOGIC_vector(23 downto 0);
		audio18x				: out	STD_LOGIC_vector(23 downto 0);
		
		sync1				: out	STD_LOGIC;		
		sync2				: out	STD_LOGIC);
		
END tdm_24x5x2;

ARCHITECTURE a OF tdm_24x5x2 IS


	SIGNAL inreg1 			: STD_LOGIC_VECTOR(239 DOWNTO 0);
	SIGNAL inreg2 			: STD_LOGIC_VECTOR(239 DOWNTO 0);
	SIGNAL dummy1 			: STD_LOGIC_VECTOR(15 DOWNTO 0);
	SIGNAL dummy2 			: STD_LOGIC_VECTOR(15 DOWNTO 0);

BEGIN

------------------------------------------------------------------

	process (mclk)
	BEGIN
		IF rising_edge(mclk) THEN
	
			IF tdm_fsynch='1' then
			
				dummy1(0)<=tdm_data1;--latch first tdm bit
				dummy2(0)<=tdm_data2;--latch first tdm bit
				
				---latch parallel data
				if inreg1(239 DOWNTO 216)=x"123456" then
				sync1<='1';
				else 
				sync1<='0';
				end if;
				
				audio1x(23 downto 0)<=inreg1(215 DOWNTO 192);				
				audio2x(23 downto 0)<=inreg1(191 DOWNTO 168);					
				audio3x(23 downto 0)<=inreg1(167 DOWNTO 144);	
				audio4x(23 downto 0)<=inreg1(143 DOWNTO 120);	
				audio5x(23 downto 0)<=inreg1(119 DOWNTO 96);					
				audio6x(23 downto 0)<=inreg1(95 DOWNTO 72);						
				audio7x(23 downto 0)<=inreg1(71 DOWNTO 48);						
				audio8x(23 downto 0)<=inreg1(47 DOWNTO 24);
				audio9x(23 downto 0)<=inreg1(23 DOWNTO 0);		
						
				audio10x(23 downto 0)<=inreg2(239 DOWNTO 216);				
				audio11x(23 downto 0)<=inreg2(215 DOWNTO 192);				
				audio12x(23 downto 0)<=inreg2(191 DOWNTO 168);				
				audio13x(23 downto 0)<=inreg2(167 DOWNTO 144);				
				audio14x(23 downto 0)<=inreg2(143 DOWNTO 120);				
				audio15x(23 downto 0)<=inreg2(119 DOWNTO 96);			
				audio16x(23 downto 0)<=inreg2(95 DOWNTO 72);			
				audio17x(23 downto 0)<=inreg2(71 DOWNTO 48);				
				audio18x(23 downto 0)<=inreg2(47 DOWNTO 24);
				
				if inreg2(23 DOWNTO 0)=x"abcdef" then--test for synch pattern
				sync2<='1';
				else 
				sync2<='0';
				end if;
			
			else
				dummy1(0)<=tdm_data1;
				inreg1(0)<=dummy1(15);
				inreg1(239 downto 1)<=inreg1(238 downto 0);
				dummy1(15 downto 1)<=dummy1(14 downto 0);
				
				dummy2(0)<=tdm_data2;
				inreg2(0)<=dummy2(15);
				inreg2(239 downto 1)<=inreg2(238 downto 0);
				dummy2(15 downto 1)<=dummy2(14 downto 0);
				
				
			end if;
		
		end if;	
		end process;
		
		
END a;
