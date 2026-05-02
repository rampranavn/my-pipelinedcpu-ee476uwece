onerror {resume}
quietly WaveActivateNextPane {} 0

# Add the new signals for your ALU testbench
add wave -noupdate /alu_bitslice_tb/a            ;# Clock signal (if applicable)
add wave -noupdate /alu_bitslice_tb/b        ;# ALU operation control
add wave -noupdate /alu_bitslice_tb/Cin          ;# Input A
add wave -noupdate /alu_bitslice_tb/en       ;# Input B
add wave -noupdate /alu_bitslice_tb/Cout     ;# ALU result
add wave -noupdate /alu_bitslice_tb/out   ;# ALU result

# Tree and wave settings
TreeUpdate [SetDefaultTree]
configure wave -namecolwidth 150
configure wave -valuecolwidth 62
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 300
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
