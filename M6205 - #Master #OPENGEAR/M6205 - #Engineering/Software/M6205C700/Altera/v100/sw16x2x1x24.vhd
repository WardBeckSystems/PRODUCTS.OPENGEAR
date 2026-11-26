LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sw16x2x1x24 IS
		PORT(
			
		input1a				: in	STD_LOGIC_vector(23 downto 0);
		input2a				: in	STD_LOGIC_vector(23 downto 0);
		input3a				: in	STD_LOGIC_vector(23 downto 0);
		input4a				: in	STD_LOGIC_vector(23 downto 0);
		input5a				: in	STD_LOGIC_vector(23 downto 0);
		input6a				: in	STD_LOGIC_vector(23 downto 0);
		input7a				: in	STD_LOGIC_vector(23 downto 0);
		input8a				: in	STD_LOGIC_vector(23 downto 0);
		input9a				: in	STD_LOGIC_vector(23 downto 0);
		input10a			: in	STD_LOGIC_vector(23 downto 0);
		input11a			: in	STD_LOGIC_vector(23 downto 0);
		input12a			: in	STD_LOGIC_vector(23 downto 0);
		input13a			: in	STD_LOGIC_vector(23 downto 0);
		input14a			: in	STD_LOGIC_vector(23 downto 0);
		input15a			: in	STD_LOGIC_vector(23 downto 0);
		input16a			: in	STD_LOGIC_vector(23 downto 0);
		
		input1b				: in	STD_LOGIC_vector(23 downto 0);
		input2b				: in	STD_LOGIC_vector(23 downto 0);
		input3b				: in	STD_LOGIC_vector(23 downto 0);
		input4b				: in	STD_LOGIC_vector(23 downto 0);
		input5b				: in	STD_LOGIC_vector(23 downto 0);
		input6b				: in	STD_LOGIC_vector(23 downto 0);
		input7b				: in	STD_LOGIC_vector(23 downto 0);
		input8b				: in	STD_LOGIC_vector(23 downto 0);
		input9b				: in	STD_LOGIC_vector(23 downto 0);
		input10b			: in	STD_LOGIC_vector(23 downto 0);
		input11b			: in	STD_LOGIC_vector(23 downto 0);
		input12b			: in	STD_LOGIC_vector(23 downto 0);
		input13b			: in	STD_LOGIC_vector(23 downto 0);
		input14b			: in	STD_LOGIC_vector(23 downto 0);
		input15b			: in	STD_LOGIC_vector(23 downto 0);
		input16b			: in	STD_LOGIC_vector(23 downto 0);
		
		dolby1				: in	STD_LOGIC_vector(23 downto 0);
		dolby2				: in	STD_LOGIC_vector(23 downto 0);
		dolby3				: in	STD_LOGIC_vector(23 downto 0);
		dolby4				: in	STD_LOGIC_vector(23 downto 0);
		dolby5				: in	STD_LOGIC_vector(23 downto 0);
		dolby6				: in	STD_LOGIC_vector(23 downto 0);
		dolby7				: in	STD_LOGIC_vector(23 downto 0);
		dolby8				: in	STD_LOGIC_vector(23 downto 0);
		
		sd_hd				: in	STD_LOGIC;
		dolby_en			: in	STD_LOGIC;
		
		audio1x				: out	STD_LOGIC_vector(23 downto 0);
		audio2x				: out	STD_LOGIC_vector(23 downto 0);
		audio3x				: out	STD_LOGIC_vector(23 downto 0);
		audio4x				: out	STD_LOGIC_vector(23 downto 0);
		audio5x				: out	STD_LOGIC_vector(23 downto 0);
		audio6x				: out	STD_LOGIC_vector(23 downto 0);
		audio7x				: out	STD_LOGIC_vector(23 downto 0);
		audio8x				: out	STD_LOGIC_vector(23 downto 0);
		audio9x				: out	STD_LOGIC_vector(23 downto 0);
		audio10x			: out	STD_LOGIC_vector(23 downto 0);
		audio11x			: out	STD_LOGIC_vector(23 downto 0);
		audio12x			: out	STD_LOGIC_vector(23 downto 0);
		audio13x			: out	STD_LOGIC_vector(23 downto 0);
		audio14x			: out	STD_LOGIC_vector(23 downto 0);
		audio15x			: out	STD_LOGIC_vector(23 downto 0);
		audio16x			: out	STD_LOGIC_vector(23 downto 0);
		
		dmx_audio9x				: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio10x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio11x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio12x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio13x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio14x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio15x			: out	STD_LOGIC_vector(23 downto 0);
		dmx_audio16x			: out	STD_LOGIC_vector(23 downto 0));
		
END sw16x2x1x24;

ARCHITECTURE a OF sw16x2x1x24 IS


BEGIN
process(sd_hd)
begin
if sd_hd='0' then--hd
audio1x<=input1a;
audio2x<=input2a;
audio3x<=input3a;
audio4x<=input4a;
audio5x<=input5a;
audio6x<=input6a;
audio7x<=input7a;
audio8x<=input8a;

dmx_audio9x<=input9a;
dmx_audio10x<=input10a;
dmx_audio11x<=input11a;
dmx_audio12x<=input12a;
dmx_audio13x<=input13a;
dmx_audio14x<=input14a;
dmx_audio15x<=input15a;
dmx_audio16x<=input16a;
else		
audio1x<=input1b;	
audio2x<=input2b;
audio3x<=input3b;
audio4x<=input4b;
audio5x<=input5b;
audio6x<=input6b;
audio7x<=input7b;
audio8x<=input8b;

dmx_audio9x<=input9b;
dmx_audio10x<=input10b;
dmx_audio11x<=input11b;
dmx_audio12x<=input12b;
dmx_audio13x<=input13b;
dmx_audio14x<=input14b;
dmx_audio15x<=input15b;
dmx_audio16x<=input16b;
end if;	

if dolby_en='1' then--dolby in use

audio9x<=dolby1;
audio10x<=dolby2;
audio11x<=dolby3;
audio12x<=dolby4;
audio13x<=dolby5;
audio14x<=dolby6;
audio15x<=dolby7;
audio16x<=dolby8;

elsif sd_hd='0' then--hd

audio9x<=input9a;
audio10x<=input10a;
audio11x<=input11a;
audio12x<=input12a;
audio13x<=input13a;
audio14x<=input14a;
audio15x<=input15a;
audio16x<=input16a;

else		

audio9x<=input9b;
audio10x<=input10b;
audio11x<=input11b;
audio12x<=input12b;
audio13x<=input13b;
audio14x<=input14b;
audio15x<=input15b;
audio16x<=input16b;

end if;	
end process;

END a;
