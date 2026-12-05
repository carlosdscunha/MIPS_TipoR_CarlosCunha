library ieee;
use ieee.std_logic_1164.all;

entity aludec is
	port (
		Funct      : in std_logic_vector(5 downto 0);
		ALUControl : out std_logic_vector(2 downto 0)
	);
end;

architecture behave of aludec is
begin
	process (Funct)
	begin
		case Funct is                         -- Instruçoes de Tipo-R
			when "100000" => ALUControl <= "010"; -- add
			when "100010" => ALUControl <= "110"; -- sub
			when "100100" => ALUControl <= "000"; -- and
			when "100101" => ALUControl <= "001"; -- or
			when others   => ALUControl   <= "---";
		end case;
	end process;
end;