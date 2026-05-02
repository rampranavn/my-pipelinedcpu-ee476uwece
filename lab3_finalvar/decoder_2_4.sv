module decoder_2_4(
	input logic [1:0] in,
	input logic en,
	output logic [3:0] out
	);

	wire [1:0] dec1to23;
	
	decoder_1_2 first_dec (
		.in(in[1]), .en(en), .out(dec1to23));
		
	decoder_1_2 second_dec (.in(in[0]), .en(dec1to23[0]), .out(out[1:0]));
	
	decoder_1_2 third_dec (.in(in[0]), .en(dec1to23[1]), .out(out[3:2]));
	
endmodule

