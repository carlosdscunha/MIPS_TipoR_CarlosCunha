library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use ieee.std_logic_textio.all;

entity regfile is
	port (
		clk, rst      : in std_logic;
		WE3           : in std_logic;
		rA1, rA2, wa3 : in std_logic_vector(4 downto 0);
		WD3           : in std_logic_vector(31 downto 0);
		RD1, RD2      : out std_logic_vector(31 downto 0)
	);
end;

architecture behave of regfile is
	type ram_type is array (0 to 31) of std_logic_vector(31 downto 0);

	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	-- CARREGAR REGISTROS DO DAT PELO MODELSIM
	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	-- impure function init_mem(file_name : in string) return ram_type is
	-- 	file text_file                     : text open read_mode is file_name;
	-- 	variable text_line                 : line;
	-- 	variable mem_content               : ram_type := (others => (others => '0'));
	-- 	variable hex_val                   : std_logic_vector(31 downto 0);
	-- begin
	-- 	for i in 0 to 31 loop
	-- 		if not endfile(text_file) then
	-- 			readline(text_file, text_line);
	-- 			hread(text_line, hex_val);
	-- 			mem_content(i) := hex_val;
	-- 		end if;
	-- 	end loop;
	-- 	return mem_content;
	-- end function;

	-- signal mem : ram_type := init_mem("regvalor.dat");

	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	-- CARREGAR REGISTROS DO MIF PELO SINTETIZADOR DO QUARTUS
	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	signal mem                     : ram_type;
	attribute ram_init_file        : string;
	attribute ram_init_file of mem : signal is "memfile.mif";

	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	-- Cteste
	-- == == == == == == == == == == == == == == == == == == == == == == == == == == == ==
	-- signal mem : ram_type := (
	-- 	16     => X"00000001",
	-- 	17     => X"00000001",
	-- 	18     => X"80000000",
	-- 	19     => X"FFFFFFFF",
	-- 	others => X"00000000"
	-- );

begin
	process (clk, rst, WE3)
	begin
		if (rising_edge(clk)) then
			if rst = '0' and WE3 = '1' and (to_integer(unsigned(wa3)) /= 0) then
				mem(to_integer(unsigned(wa3))) <= WD3;
			end if;
		end if;
	end process;

	-- process (rst,rA1, rA2, mem) begin
	-- 	if (to_integer(unsigned(rA1)) = 0 and rst = '1') then
	-- 		RD1 <= X"00000000";
	-- 	else RD1 <= mem(to_integer(unsigned(rA1)));
	-- 	end if;

	-- 	if (to_integer(unsigned(rA2)) = 0 and rst = '1') then
	-- 		RD2      <= X"00000000";
	-- 	else RD2 <= mem(to_integer(unsigned(rA2)));
	-- 	end if;
	-- end process;

	RD1 <= X"00000000" when (to_integer(unsigned(rA1)) = 0) else mem(to_integer(unsigned(rA1)));
	RD2 <= X"00000000" when (to_integer(unsigned(rA2)) = 0) else mem(to_integer(unsigned(rA2)));

end architecture behave;