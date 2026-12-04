library ieee; 
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity regfile is
port(
	clk:in STD_LOGIC;
	we3:in STD_LOGIC;
	ra1, ra2, wa3: in STD_LOGIC_VECTOR(4 downto 0);
	wd3:in STD_LOGIC_VECTOR(31 downto 0);
	rd1, rd2:out STD_LOGIC_VECTOR(31 downto 0));
end;

architecture behave of regfile is
	type ramtype is array (31 downto 0) of STD_LOGIC_VECTOR(31 downto 0); -- (31 downto 0)
	signal mem: ramtype;
	begin
		process(clk) 
		begin
			if rising_edge(clk) then
				if we3 = '1' then 
					mem(to_integer(wa3)) <= wd3;
				end if;
			end if;
		end process;
		
		process(all) 
		begin
			if (to_integer(ra1) = 0) then 
				rd1 <= X"00000000";-- register 0 holds 0
			else 
				rd1 <= mem(to_integer(ra1));
			end if;
			
			if (to_integer(ra2) = 0) then 
				rd2 <= X"00000000";
			else 
				rd2 <= mem(to_integer(ra2));
			end if;
		end process;
end;
