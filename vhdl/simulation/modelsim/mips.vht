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
-- Generated on "12/07/2026 18:54:11"
                                                            
-- Vhdl Test Bench template for design  :  mips
-- 
-- Simulation tool : ModelSim-Altera (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY mips_vhd_tst IS
END mips_vhd_tst;
ARCHITECTURE mips_arch OF mips_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL overflow : STD_LOGIC;
SIGNAL PC : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL PCBranch : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL Result : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL rst : STD_LOGIC;
SIGNAL WriteData : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL zero : STD_LOGIC;
COMPONENT mips
	PORT (
	clk : IN STD_LOGIC;
	overflow : BUFFER STD_LOGIC;
	PC : BUFFER STD_LOGIC_VECTOR(31 DOWNTO 0);
	PCBranch : BUFFER STD_LOGIC_VECTOR(31 DOWNTO 0);
	Result : BUFFER STD_LOGIC_VECTOR(31 DOWNTO 0);
	rst : IN STD_LOGIC;
	WriteData : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
	zero : BUFFER STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : mips
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	overflow => overflow,
	PC => PC,
	PCBranch => PCBranch,
	Result => Result,
	rst => rst,
	WriteData => WriteData,
	zero => zero
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                      
WAIT;                                                       
END PROCESS init;                                           
always : PROCESS                                              
-- optional sensitivity list                                  
-- (        )                                                 
-- variable declarations                                      
BEGIN                                                         
        -- code executes for every event on sensitivity list  
WAIT;                                                        
END PROCESS always;                                          
END mips_arch;
