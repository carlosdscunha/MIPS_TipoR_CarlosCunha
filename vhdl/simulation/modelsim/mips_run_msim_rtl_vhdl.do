transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/controller.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/imem.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/mips.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/flopr.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/sl2.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/signext.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/adder.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/mux2.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/alu.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/maindec.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/aludec.vhd}
vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/regfile.vhd}

vcom -93 -work work {/home/carlos/projects/MIPS_TipoR_CarlosCunha/vhdl/tb_mips.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneii -L rtl_work -L work -voptargs="+acc"  tb_mips

do wave.do
view waves
view structure
view signals
run 250 ns
wave zoom full
