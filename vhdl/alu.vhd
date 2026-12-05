library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity alu is
	port (
		SrcA, SrcB     : in std_logic_vector(31 downto 0);
		ALUControl     : in std_logic_vector(2 downto 0);
		ALUResult      : buffer std_logic_vector(31 downto 0);
		zero, overflow : out std_logic
	);
end;

architecture Behave of alu is
begin
	process (ALUControl, SrcA, SrcB)
	begin
		case ALUControl is
			when "000" => ALUResult  <= std_logic_vector(SrcA and SrcB);
			when "001" => ALUResult  <= std_logic_vector(SrcA or SrcB);
			when "010" => ALUResult  <= std_logic_vector(SrcA + SrcB);
			when "110" => ALUResult  <= std_logic_vector(SrcA - SrcB);
			when others => ALUResult <= (others => '0');
		end case;
	end process;
	zero     <= '1' when ALUResult = X"00000000" else '0';
		
	overflow <= '1' when ALUResult = X"00000000" else '0';
end;