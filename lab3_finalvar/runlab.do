# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
# Compile Verilog
# This line will compile all .sv files in the current directory
vlog "./regfile.sv"
vlog "./DFF_en.sv"
vlog "./mux32_1.sv"
vlog "./decoder_5_32.sv"
vlog "./D_FF.sv"
vlog "./mux2_1.sv"
vlog "./regstim.sv"
vlog "./mux4_1.sv"
vlog "./mux16_1.sv"
vlog "./mux32_1.sv"
vlog "./decoder_1_2.sv"
vlog "./decoder_2_4.sv"
vlog "./decoder_3_8.sv"
vlog "./fullAdder_bitslice.sv"
vlog "./alu_bitslice.sv"
vlog "./nor64_1.sv"
vlog "./alu.sv"
vlog "./alustim.sv"
vlog "./mux8_1.sv"



# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work alustim

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
 do alustim_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

 End
