onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider MIPS
add wave -noupdate -label clk -radix binary /tb_mips/clk
add wave -noupdate -label rst -radix binary /tb_mips/rst
add wave -noupdate -label PC -radix hexadecimal /tb_mips/PC
add wave -noupdate -label PCBranch -radix hexadecimal /tb_mips/PCBranch
add wave -noupdate -label Result -radix hexadecimal /tb_mips/Result
add wave -noupdate -label WriteData -radix hexadecimal /tb_mips/WriteData
add wave -noupdate -radix unsigned /tb_mips/overflow
add wave -noupdate -label zero -radix binary /tb_mips/zero
add wave -noupdate -divider ULA
add wave -noupdate -color Yellow -label ALUControl -radix binary /tb_mips/BUT/mainalu/ALUControl
add wave -noupdate -color Yellow -label SrcA -radix hexadecimal /tb_mips/BUT/mainalu/SrcA
add wave -noupdate -color Yellow -label SrcB -radix hexadecimal /tb_mips/BUT/mainalu/SrcB
add wave -noupdate -color Yellow -label ALUResult -radix hexadecimal /tb_mips/BUT/mainalu/ALUResult
add wave -noupdate -divider RegFile
add wave -noupdate -color Red -label WE3 -radix binary /tb_mips/BUT/rf/WE3
add wave -noupdate -color Red -label rA1 -radix hexadecimal /tb_mips/BUT/rf/rA1
add wave -noupdate -color Red -label rA2 -radix hexadecimal /tb_mips/BUT/rf/rA2
add wave -noupdate -color Red -label RD1 -radix hexadecimal /tb_mips/BUT/rf/RD1
add wave -noupdate -color Red -label RD2 -radix hexadecimal /tb_mips/BUT/rf/RD2
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {152964 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 272
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {262500 ps}
