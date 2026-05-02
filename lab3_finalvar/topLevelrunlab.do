# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./cpustim.sv"
vlog "./cpu.sv"
vlog "./controlLogic.sv"
vlog "./mult.sv"
vlog "./shifter.sv"
vlog "./PC.sv"
vlog "./alu.sv"
vlog "./alu_bitslice.sv"
vlog "./fullAdder_64bit.sv"
vlog "./fullAdder_bitslice.sv"
vlog "./instructmem.sv"
vlog "./datamem.sv"
vlog "./regfile.sv"
vlog "./nor64_1.sv"
vlog "./mux2_1.sv"
vlog "./mux4_1.sv"
vlog "./mux8_1.sv"
vlog "./mux16_1.sv"
vlog "./mux32_1.sv"
vlog "./mux10_5.sv"
vlog "./mux128_64.sv"
vlog "./decoder_1_2.sv"
vlog "./decoder_2_4.sv"
vlog "./decoder_3_8.sv"
vlog "./decoder_5_32.sv"
vlog "./D_FF.sv"
vlog "./DFF_en.sv"
vlog "./instructionControl.sv"
vlog "./regstim.sv"
vlog "./Register_D_FF.sv"
vlog "./Register_D_FF_32.sv"
vlog "./Register_D_FF_5.sv"
vlog "./mux256_64.sv"
vlog "./forwardingMod.sv"




# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work cpustim

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do topLevel_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End