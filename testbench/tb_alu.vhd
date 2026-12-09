-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- ***************************************************************************
-- This file contains a Vhdl test bench template that is freely editable to   
-- suit user's needs .Comments are provided in each section to help the user  
-- fill out necessary details.                                                
-- ***************************************************************************
-- Generated on "12/07/2026 20:14:54"

-- Vhdl Test Bench template for design  :  alu
-- 
-- Simulation tool : ModelSim-Altera (VHDL)
-- 

library ieee;
use ieee.std_logic_1164.all;

entity tb_alu is
end tb_alu;

architecture alu_arch of tb_alu is

	-- constants                                                 
	-- signals                                                   
	signal ALUControl : std_logic_vector(2 downto 0)  := ((others => '0'));
	signal ALUResult  : std_logic_vector(31 downto 0) := ((others => '0'));
	signal overflow   : std_logic                     := '0';
	signal SrcA       : std_logic_vector(31 downto 0) := ((others => '0'));
	signal SrcB       : std_logic_vector(31 downto 0) := ((others => '0'));
	signal Zero       : std_logic                     := '0';

	component alu
		port (
			ALUControl : in std_logic_vector(2 downto 0);
			ALUResult  : buffer std_logic_vector(31 downto 0);
			overflow   : out std_logic;
			SrcA       : in std_logic_vector(31 downto 0);
			SrcB       : in std_logic_vector(31 downto 0);
			Zero       : out std_logic
		);
	end component;

begin
	DUT : alu
	port map(
		-- list connections between master ports and signals
		ALUControl => ALUControl,
		ALUResult  => ALUResult,
		overflow   => overflow,
		SrcA       => SrcA,
		SrcB       => SrcB,
		Zero       => Zero
	);

	ALUControl <= "000", -- and
		"001" after 20 ns,   -- or
		"010" after 40 ns,   -- add normal
		"110" after 60 ns,   -- sub normal
		"010" after 80 ns,   -- add com overflow
		"110" after 100 ns,  -- sub com overflow
		"010" after 120 ns,  -- add sem overflow
		"110" after 140 ns,  -- sub sem overflow
		"010" after 160 ns;  -- add zero

	SrcA <= X"00000004",
		X"00000002" after 20 ns,
		X"00000006" after 40 ns,
		X"00000005" after 60 ns,
		X"7FFFFFFF" after 80 ns,
		X"80000000" after 100 ns,
		X"7FFFFFFF" after 120 ns,
		X"00000000" after 140 ns,
		X"00000005" after 160 ns;

	SrcB <= X"00000001",
		X"00000002" after 20 ns,
		X"00000004" after 40 ns,
		X"0000000A" after 60 ns,
		X"00000001" after 80 ns,
		X"00000001" after 100 ns,
		X"80000000" after 120 ns,
		X"00000001" after 140 ns,
		X"FFFFFFFB" after 160 ns;
end alu_arch;