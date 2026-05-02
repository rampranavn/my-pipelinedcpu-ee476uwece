module decoder_3_8 (in, out, en);
	input logic [2:0] in;
	input logic en;
	output logic [7:0] out;
	
	wire [1:0] controls;
	
	decoder_1_2 submodule1 (.in(in[2]), .out(controls[1:0]), .en(en));
	decoder_2_4 submodule2 (.in(in[1:0]), .out(out[3:0]), .en(controls[0]));
	decoder_2_4 submodule3 (.in(in[1:0]), .out(out[7:4]), .en(controls[1]));	
	
endmodule