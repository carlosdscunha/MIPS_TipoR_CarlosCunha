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

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY alu_vhd_tst IS
END alu_vhd_tst;
ARCHITECTURE alu_arch OF alu_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL ALUControl : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL ALUResult : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL overflow : STD_LOGIC;
SIGNAL SrcA : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL SrcB : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL Zero : STD_LOGIC;
COMPONENT alu
	PORT (
	ALUControl : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
	ALUResult : BUFFER STD_LOGIC_VECTOR(31 DOWNTO 0);
	overflow : OUT STD_LOGIC;
	SrcA : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	SrcB : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	Zero : OUT STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : alu
	PORT MAP (
-- list connections between master ports and signals
	ALUControl => ALUControl,
	ALUResult => ALUResult,
	overflow => overflow,
	SrcA => SrcA,
	SrcB => SrcB,
	Zero => Zero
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
END alu_arch;
