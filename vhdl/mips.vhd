library ieee;
use ieee.std_logic_1164.all;

entity mips is
	port (
		clk, rst          : in std_logic;
		Result, WriteData : buffer std_logic_vector(31 downto 0);
		zero, overflow    : out std_logic;
		PC, PCBranch      : buffer std_logic_vector(31 downto 0)
	);

end mips;

architecture struct of mips is

	component mux2 is
		generic (width : integer := 8);
		port (
			d0, d1 : in std_logic_vector(width - 1 downto 0);
			s      : in std_logic;
			y      : out std_logic_vector(width - 1 downto 0)
		);
	end component;

	component flopr is
		generic (width : integer);
		port (
			clk, rst : in std_logic;
			d        : in std_logic_vector(width - 1 downto 0);
			q        : out std_logic_vector(width - 1 downto 0)
		);
	end component;

	component imem is
		port (
			addr : in std_logic_vector(7 downto 0);
			RD   : out std_logic_vector(31 downto 0)
		);
	end component;

	component adder is
		port (
			a, b : in std_logic_vector(31 downto 0);
			y    : out std_logic_vector(31 downto 0)
		);
	end component;

	component controller is
		port (
			Op, Funct          : in std_logic_vector(5 downto 0);
			MemtoReg, MemWrite : out std_logic;
			Branch, ALUSrc     : out std_logic;
			RegDst, RegWrite   : out std_logic;
			ALUControl         : out std_logic_vector(2 downto 0)
		);
	end component;

	component regfile is
		port (
			clk           : in std_logic;
			WE3           : in std_logic;
			rA1, rA2, wa3 : in std_logic_vector(4 downto 0);
			WD3           : in std_logic_vector(31 downto 0);
			RD1, RD2      : out std_logic_vector(31 downto 0)
		);
	end component;

	component signext is
		port (
			a : in std_logic_vector(15 downto 0);
			y : out std_logic_vector(31 downto 0)
		);
	end component;

	-- component alu is
	-- 	port (
	-- 		SrcA, SrcB     : in std_logic_vector(31 downto 0);
	-- 		ALUControl     : in std_logic_vector(2 downto 0);
	-- 		ALUResult      : buffer std_logic_vector(31 downto 0);
	-- 		zero, overflow : out std_logic
	-- 	);
	-- end component;

	-- component sl2 is
	-- 	port (
	-- 		a : in std_logic_vector(31 downto 0);
	-- 		y : out std_logic_vector(31 downto 0)
	-- 	);
	-- end component;

	signal PCPlus4, PCNext, Instr, RD1, RD2 : std_logic_vector(31 downto 0);
	signal SrcA, SrcB, ALUResult, SignImm   : std_logic_vector(31 downto 0);
	signal WriteReg                         : std_logic_vector(4 downto 0);
	signal ALUControl                       : std_logic_vector(2 downto 0);
	signal PCSrc, MemtoReg, MemWrite        : std_logic;
	signal ALUSrc, RegWrite, RegDst         : std_logic;
	signal Branch                           : std_logic := '0';
begin
	pcmux : mux2
	generic map(width => 32)
	port map(
		d0 => PCPlus4,
		d1 => PCBranch,
		s  => PCSrc,
		y  => PCNext
	);

	pcreg : flopr
	generic map(
		width => 32
	)
	port map(
		clk => clk,
		rst => rst,
		d   => PCNext,
		q   => PC
	);

	imem1 : imem
	port map(
		addr => PC(9 downto 2),
		RD   => Instr
	);

	pcadd1 : adder
	port map(
		a => PC,
		b => X"00000004",
		y => PCPlus4
	);

	cont : controller
	port map(
		Op         => Instr(31 downto 26),
		Funct      => Instr(5 downto 0),
		MemtoReg   => MemtoReg,
		MemWrite   => MemWrite,
		Branch     => Branch,
		ALUSrc     => ALUSrc,
		RegDst     => RegDst,
		RegWrite   => RegWrite,
		ALUControl => ALUControl
	);

	rf : regfile
	port map(
		clk => clk,
		WE3 => RegWrite,
		rA1 => Instr(25 downto 21),
		rA2 => Instr(20 downto 16),
		wa3 => WriteReg,
		WD3 => Result,
		RD1 => RD1,
		RD2 => RD2
	);

	wrmux : mux2
	generic map(
		width => 5
	)
	port map(
		d0 => Instr(20 downto 16),
		d1 => Instr(15 downto 11),
		s  => RegDst,
		y  => WriteReg
	);

	se : signext
	port map(
		a => Instr(15 downto 0),
		y => SignImm
	);

	srcbmux : mux2
	generic map(
		width => 32
	)
	port map(
		d0 => WriteData,
		d1 => SignImm,
		s  => ALUSrc,
		y  => SrcB
	);

	-- mainalu : alu
	-- port map(
	-- 	SrcA       => SrcA,
	-- 	SrcB       => SrcB,
	-- 	ALUControl => ALUControl,
	-- 	ALUResult  => ALUResult,
	-- 	zero       => Zero,
	-- 	overflow   => Overflow
	-- );

	-- wrmux : mux2
	-- generic map(
	-- 	width => 5
	-- )
	-- port map(
	-- 	d0 => Instr(20 downto 16),
	-- 	d1 => Instr(15 downto 11),
	-- 	s  => RegDst,
	-- 	y  => WriteReg
	-- );

end struct;