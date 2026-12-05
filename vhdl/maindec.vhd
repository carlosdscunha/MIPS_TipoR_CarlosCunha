library ieee;
use ieee.std_logic_1164.all;

entity maindec is
	port (
		MemtoReg, MemWrite : out std_logic;
		Branch, ALUSrc     : out std_logic;
		RegDst, RegWrite   : out std_logic
	);
end;

architecture behave of maindec is
begin -- "110000" - TIPO-R
	RegWrite <= '1';
	RegDst   <= '1';
	ALUSrc   <= '0';
	Branch   <= '0';
	MemWrite <= '0';
	MemtoReg <= '0';
end;