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
-- Generated on "12/08/2026 12:57:03"

-- Vhdl Test Bench template for design  :  mips
-- 
-- Simulation tool : ModelSim-Altera (VHDL)
-- 

library ieee;
use ieee.std_logic_1164.all;

entity mips_vhd_tst is
end mips_vhd_tst;

architecture mips_arch of mips_vhd_tst is
	-- constants                                                 
	-- signals                                                   
	signal clk       : std_logic;
	signal overflow  : std_logic;
	signal PC        : std_logic_vector(31 downto 0);
	signal PCBranch  : std_logic_vector(31 downto 0);
	signal Result    : std_logic_vector(31 downto 0);
	signal rst       : std_logic;
	signal WriteData : std_logic_vector(31 downto 0);
	signal zero      : std_logic;
	component mips
		port (
			clk       : in std_logic;
			overflow  : out std_logic;
			PC        : out std_logic_vector(31 downto 0);
			PCBranch  : out std_logic_vector(31 downto 0);
			Result    : out std_logic_vector(31 downto 0);
			rst       : in std_logic;
			WriteData : out std_logic_vector(31 downto 0);
			zero      : out std_logic
		);
	end component;
begin
	i1 : mips
	port map(
		-- list connections between master ports and signals
		clk       => clk,
		overflow  => overflow,
		PC        => PC,
		PCBranch  => PCBranch,
		Result    => Result,
		rst       => rst,
		WriteData => WriteData,
		zero      => zero
	);
	init : process
		-- variable declarations                                     
	begin
		-- code that executes only once                      
		wait;
	end process init;
	always : process
		-- optional sensitivity list                                  
		-- (        )                                                 
		-- variable declarations                                      
	begin
		-- code executes for every event on sensitivity list  
		wait;
	end process always;
end mips_arch;