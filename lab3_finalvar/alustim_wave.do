onerror {resume}
quietly WaveActivateNextPane {} 0

# Add the new signals for your ALU testbench
add wave -noupdate /alustim/clk            ;# Clock signal (if applicable)
add wave -noupdate /alustim/cntrl          ;# ALU operation control
add wave -noupdate /alustim/A              ;# Input A
add wave -noupdate /alustim/B              ;# Input B
add wave -noupdate /alustim/result         ;# ALU result
add wave -noupdate /alustim/negative       ;# Negative flag
add wave -noupdate /alustim/zero           ;# Zero flag
add wave -noupdate /alustim/overflow       ;# Overflow flag
add wave -noupdate /alustim/carry_out      ;# Carry out flag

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
