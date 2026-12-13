onerror {resume}
view -undock wave
catch {wm state .main_pane.wave zoomed}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider MIPS
add wave -noupdate -color {Medium Spring Green} -label clk -radix binary /tb_mips/clk
add wave -noupdate -color {Spring Green} -label rst -radix binary /tb_mips/rst
add wave -noupdate -color Yellow -label PC -radix hexadecimal /tb_mips/PC
add wave -noupdate -color Gold -label PCBranch -radix hexadecimal /tb_mips/PCBranch
add wave -noupdate -color {Green Yellow} -label Result -radix hexadecimal /tb_mips/Result
add wave -noupdate -color Khaki -label WriteData -radix hexadecimal /tb_mips/WriteData
add wave -noupdate -color Magenta -label overflow -radix unsigned /tb_mips/overflow
add wave -noupdate -color White -label zero -radix binary /tb_mips/zero
add wave -noupdate -divider ULA
add wave -noupdate -color Yellow -label ALUControl -radix binary /tb_mips/DUT/mainalu/ALUControl
add wave -noupdate -color Salmon -label SrcA -radix hexadecimal /tb_mips/DUT/mainalu/SrcA
add wave -noupdate -color Cyan -label SrcB -radix hexadecimal /tb_mips/DUT/mainalu/SrcB
add wave -noupdate -color {Green Yellow} -label ALUResult -radix hexadecimal /tb_mips/DUT/mainalu/ALUResult
add wave -noupdate -divider RegFile
add wave -noupdate -color Green -label WE3 -radix binary /tb_mips/DUT/rf/WE3
add wave -noupdate -color Salmon -label rA1 -radix hexadecimal /tb_mips/DUT/rf/rA1
add wave -noupdate -color Cyan -label rA2 -radix hexadecimal /tb_mips/DUT/rf/rA2
add wave -noupdate -color Red -label RD1 -radix hexadecimal /tb_mips/DUT/rf/RD1
add wave -noupdate -color Blue -label RD2 -radix hexadecimal /tb_mips/DUT/rf/RD2
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {160 ns}
