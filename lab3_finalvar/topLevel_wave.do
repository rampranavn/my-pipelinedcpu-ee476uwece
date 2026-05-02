onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /cpustim/clk
add wave -noupdate /cpustim/reset
add wave -noupdate -radix hexadecimal -childformat {{{/cpustim/dut/registerFile/ffQ[31]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[30]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[29]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[28]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[27]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[26]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[25]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[24]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[23]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[22]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[21]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[20]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[19]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[18]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[17]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[16]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[15]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[14]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[13]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[12]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[11]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[10]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[9]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[8]} -radix hexadecimal} {{/cpustim/dut/registerFile/ffQ[7]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[6]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[5]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[4]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[3]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[2]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[1]} -radix decimal} {{/cpustim/dut/registerFile/ffQ[0]} -radix decimal}} -expand -subitemconfig {{/cpustim/dut/registerFile/ffQ[31]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[30]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[29]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[28]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[27]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[26]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[25]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[24]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[23]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[22]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[21]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[20]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[19]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[18]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[17]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[16]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[15]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[14]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[13]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[12]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[11]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[10]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[9]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[8]} {-height 15 -radix hexadecimal} {/cpustim/dut/registerFile/ffQ[7]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[6]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[5]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[4]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[3]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[2]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[1]} {-height 15 -radix decimal} {/cpustim/dut/registerFile/ffQ[0]} {-height 15 -radix decimal}} /cpustim/dut/registerFile/ffQ
add wave -noupdate /cpustim/dut/dataMemory/mem
add wave -noupdate /cpustim/dut/zero
add wave -noupdate /cpustim/dut/negative
add wave -noupdate /cpustim/dut/overflow
add wave -noupdate /cpustim/dut/carry_out
add wave -noupdate /cpustim/dut/pcCalc/memAddr
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {250932 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 213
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
WaveRestoreZoom {20012159 ps} {20051992 ps}
