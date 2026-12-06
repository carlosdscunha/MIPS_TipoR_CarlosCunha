library ieee;
use ieee.std_logic_1164.all;

entity controller is
    port (
        Op, Funct          : in std_logic_vector(5 downto 0);
        MemtoReg, MemWrite : out std_logic;
        Branch, ALUSrc     : out std_logic;
        RegDst, RegWrite   : out std_logic;
        ALUControl         : out std_logic_vector(2 downto 0)
    );
end entity;

architecture struct of controller is
    component maindec is
        port (
            MemtoReg, MemWrite : out std_logic;
            Branch, ALUSrc     : out std_logic;
            RegDst, RegWrite   : out std_logic
        );
    end component;

    component aludec is
        port (
            Funct      : in std_logic_vector(5 downto 0);
            ALUControl : out std_logic_vector(2 downto 0)
        );
    end component;

begin
    md : maindec
    port map(
        MemtoReg => MemtoReg,
        MemWrite => MemWrite,
        Branch   => Branch,
        ALUSrc   => ALUSrc,
        RegDst   => RegDst,
        RegWrite => RegWrite
    );
    ad : aludec
    port map(
        Funct      => Funct,
        ALUControl => ALUControl
    );
end struct;