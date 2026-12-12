library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity alu is
	port (
		SrcA, SrcB     : in std_logic_vector(31 downto 0);
		ALUControl     : in std_logic_vector(2 downto 0);
		ALUResult      : buffer std_logic_vector(31 downto 0);
		Zero, overflow : out std_logic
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

	-- process (ALUControl, ALUResult, SrcA, SrcB)
	-- begin
	-- 	if ALUControl = "010" then
	-- 		if (SrcA(31) = '0' or SrcB(31) = '0') then
	-- 			overflow <= '1' when (ALUResult(31) /= '0') else '0';
	-- 		elsif (SrcA(31) /= '0' or SrcB(31) /= '0') then
	-- 			overflow <= '1' when (ALUResult(31) = '0') else '0';
	-- 		end if;

	-- 	elsif ALUControl = "110" then
	-- 		if (SrcA(31) = '0' or SrcB(31) /= '0') then
	-- 			overflow <= '1' when (ALUResult(31) /= '0') else '0';
	-- 		elsif (SrcA(31) /= '0' or SrcB(31) = '0') then
	-- 			overflow <= '1' when (ALUResult(31) = '0') else '0';
	-- 		end if;

	-- 	else overflow <= '0';
	-- 	end if;

	-- end process;

	overflow <= '1' when
		((ALUControl = "010") and
		(((SrcA(31) = '0' and SrcB(31) = '0') and (ALUResult(31) /= '0'))
		or
		((SrcA(31) /= '0' and SrcB(31) /= '0') and (ALUResult(31) = '0'))))
		or
		((ALUControl = "110") and
		(((SrcA(31) = '0' and SrcB(31) /= '0') and (ALUResult(31) /= '0'))
		or
		((SrcA(31) /= '0' and SrcB(31) = '0') and (ALUResult(31) = '0'))))
		else '0';
	Zero <= '1' when ALUResult = X"00000000" else '0';
end;