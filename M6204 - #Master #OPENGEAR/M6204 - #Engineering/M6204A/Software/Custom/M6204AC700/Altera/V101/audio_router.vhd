LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY audio_router IS
		PORT(
			
		input1a				: in	STD_LOGIC_vector(23 downto 0);--embedded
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
		
		input1b				: in	STD_LOGIC_vector(23 downto 0);--aes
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
		
		
		input1c				: in	STD_LOGIC_vector(23 downto 0);--src
		input2c				: in	STD_LOGIC_vector(23 downto 0);
		input3c				: in	STD_LOGIC_vector(23 downto 0);
		input4c				: in	STD_LOGIC_vector(23 downto 0);
		input5c				: in	STD_LOGIC_vector(23 downto 0);
		input6c				: in	STD_LOGIC_vector(23 downto 0);
		input7c				: in	STD_LOGIC_vector(23 downto 0);
		input8c				: in	STD_LOGIC_vector(23 downto 0);
		input9c				: in	STD_LOGIC_vector(23 downto 0);
		input10c			: in	STD_LOGIC_vector(23 downto 0);
		input11c			: in	STD_LOGIC_vector(23 downto 0);
		input12c			: in	STD_LOGIC_vector(23 downto 0);
		input13c			: in	STD_LOGIC_vector(23 downto 0);
		input14c			: in	STD_LOGIC_vector(23 downto 0);
		input15c			: in	STD_LOGIC_vector(23 downto 0);
		input16c			: in	STD_LOGIC_vector(23 downto 0);
		
		sel					: in	STD_LOGIC_vector(15 downto 0);
	
		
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
		audio16x			: out	STD_LOGIC_vector(23 downto 0));
		
END audio_router;

ARCHITECTURE a OF audio_router IS


BEGIN
process(sel)
begin
--------------1
case sel(1 downto 0) is
when "00" => audio1x<=input1a;
				audio2x<=input2a;
when "01" => audio1x<=input1b;
				audio2x<=input2b;
when "10" => audio1x<=input1c;
				audio2x<=input2c;
when "11" => audio1x<=x"000000";
				audio2x<=x"000000";
end case;

--------------------2
case sel(3 downto 2) is
when "00" => audio3x<=input3a;
				audio4x<=input4a;
when "01" => audio3x<=input3b;
				audio4x<=input4b;
when "10" => audio3x<=input3c;
				audio4x<=input4c;
when "11" => audio3x<=x"000000";
				audio4x<=x"000000";
end case;

--------------------3
case sel(5 downto 4) is
when "00" => audio5x<=input5a;
				audio6x<=input6a;
when "01" => audio5x<=input5b;
				audio6x<=input6b;
when "10" => audio5x<=input5c;
				audio6x<=input6c;
when "11" => audio5x<=x"000000";
				audio6x<=x"000000";
end case;

--------------------4
case sel(7 downto 6) is
when "00" => audio7x<=input7a;
				audio8x<=input8a;
when "01" => audio7x<=input7b;
				audio8x<=input8b;
when "10" => audio7x<=input7c;
				audio8x<=input8c;
when "11" => audio7x<=x"000000";
				audio8x<=x"000000";
end case;

--------------------5
case sel(9 downto 8) is
when "00" => audio9x<=input9a;
				audio10x<=input10a;
when "01" => audio9x<=input9b;
				audio10x<=input10b;
when "10" => audio9x<=input9c;
				audio10x<=input10c;
when "11" => audio9x<=x"000000";
				audio10x<=x"000000";
end case;

--------------------6
case sel(11 downto 10) is
when "00" => audio11x<=input11a;
				audio12x<=input12a;
when "01" => audio11x<=input11b;
				audio12x<=input12b;
when "10" => audio11x<=input11c;
				audio12x<=input12c;
when "11" => audio11x<=x"000000";
				audio12x<=x"000000";
end case;

--------------------7
case sel(13 downto 12) is
when "00" => audio13x<=input13a;
				audio14x<=input14a;
when "01" => audio13x<=input13b;
				audio14x<=input14b;
when "10" => audio13x<=input13c;
				audio14x<=input14c;
when "11" => audio13x<=x"000000";
				audio14x<=x"000000";
end case;

--------------------8
case sel(15 downto 14) is
when "00" => audio15x<=input15a;
				audio16x<=input16a;
when "01" => audio15x<=input15b;
				audio16x<=input16b;
when "10" => audio15x<=input15c;
				audio16x<=input16c;
when "11" => audio15x<=x"000000";
				audio16x<=x"000000";
end case;
end process;
END a;
