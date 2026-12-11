onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider ULA
add wave -noupdate -color Yellow -label ALUControl -radix binary /tb_alu/ALUControl
add wave -noupdate -color Salmon -label SrcA -radix hexadecimal /tb_alu/SrcA
add wave -noupdate -color Cyan -label SrcB -radix hexadecimal /tb_alu/SrcB
add wave -noupdate -color {Green Yellow} -label ALUResult -radix hexadecimal /tb_alu/ALUResult
add wave -noupdate -color Magenta -label overflow -radix binary /tb_alu/overflow
add wave -noupdate -color White -label Zero -radix binary /tb_alu/Zero
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 111
configure wave -valuecolwidth 62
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
WaveRestoreZoom {0 ps} {157500 ps}
