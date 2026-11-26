-- VHDL model created from schematic d6202a_top.sch -- Aug 30 11:58:37 2007

library IEEE;
use IEEE.std_logic_1164.all;
library xp;
use xp.components.all;

entity D6202A_TOP is
      Port (    mclk : In    std_logic;
               lrclk : In    std_logic;
                sclk : In    std_logic;
                i2s1 : In    std_logic;
                aes1 : Out   std_logic;
                aes2 : Out   std_logic;
                aes3 : Out   std_logic;
                aes4 : Out   std_logic );

end D6202A_TOP;

architecture SCHEMATIC of D6202A_TOP is

   SIGNAL gnd : std_logic := '0';
   SIGNAL vcc : std_logic := '1';


   component I2SX4_AES
      Port (      c1 : In    std_logic;
                i2s1 : In    std_logic;
                i2s2 : In    std_logic;
                i2s3 : In    std_logic;
                i2s4 : In    std_logic;
               lrclk : In    std_logic;
                mclk : In    std_logic;
                sclk : In    std_logic;
                  u1 : In    std_logic;
                  v1 : In    std_logic;
                aes1 : Out   std_logic;
                aes2 : Out   std_logic;
                aes3 : Out   std_logic;
                aes4 : Out   std_logic;
                 tcb : Out   std_logic;
                test : Out   std_logic );
   end component;

begin

   I1 : I2SX4_AES
      Port Map ( c1=>open, i2s1=>i2s1, i2s2=>open, i2s3=>open,
                 i2s4=>open, lrclk=>lrclk, mclk=>mclk, sclk=>sclk,
                 u1=>open, v1=>open, aes1=>aes1, aes2=>aes2, aes3=>aes3,
                 aes4=>aes4, tcb=>open, test=>open );

end SCHEMATIC;
