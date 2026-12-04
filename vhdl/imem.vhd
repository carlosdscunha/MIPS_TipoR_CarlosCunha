library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity imem is

    port (
        addr : in  std_logic_vector(7 downto 0);
        rd   : out std_logic_vector(31 downto 0)
    );
end entity;

architecture behavioral of imem is

    type ram_type is array (0 to 63) of std_logic_vector(31 downto 0);
    signal RAM : ram_type;

    -- ========================================================
    -- AVALIAÇÃO DO MIF PELO SINTETIZADOR DO QUARTUS
    -- ========================================================
    attribute ram_init_file : string;
    attribute ram_init_file of RAM : signal is "memfile.mif";

begin

    rd <= RAM(to_integer(unsigned(addr)));
end architecture;
