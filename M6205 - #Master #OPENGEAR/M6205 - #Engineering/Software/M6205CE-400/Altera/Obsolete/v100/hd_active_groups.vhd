LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY hd_active_groups IS
		PORT(
		
		group1					: in	STD_LOGIC;
		group2					: in	STD_LOGIC;
		group3					: in	STD_LOGIC;
		group4					: in	STD_LOGIC;
		
		chnl_active				: out	STD_LOGIC_vector(15 downto 0));
		
END hd_active_groups;

ARCHITECTURE a OF hd_active_groups IS
	
	
BEGIN
process(group1)
begin
if group1='1' then
chnl_active(3 downto 0)<="1111";
else
chnl_active(3 downto 0)<="0000";	
end if;

if group2='1' then
chnl_active(7 downto 4)<="1111";
else
chnl_active(7 downto 4)<="0000";	
end if;

if group3='1' then
chnl_active(11 downto 8)<="1111";
else
chnl_active(11 downto 8)<="0000";	
end if;

if group4='1' then
chnl_active(15 downto 12)<="1111";
else
chnl_active(15 downto 12)<="0000";	
end if;

end process;
END a;	