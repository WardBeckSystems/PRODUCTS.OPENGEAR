library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity D6202A_top is

port( 
	U5_MCLK: in std_logic ;
	U5_LRCLK: in std_logic ;
	U5_SCLK: in std_logic ; 
	out_clk: out std_logic
);

end;

architecture a of D6202A_top is
begin

out_clk <= U5_MCLK AND U5_LRCLK AND U5_SCLK;


end a;

