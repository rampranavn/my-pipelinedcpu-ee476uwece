module decoder_5_32 (
	input logic [4:0] in,
	input logic en,
	output logic [31:0] out
);

	wire [3:0] controls;

	decoder_2_4 dec1 (
		.in(in[4:3]), 
		.out(controls[3:0]), 
		.en(en)
	);
	
	decoder_3_8 dec2 (
		.in(in[2:0]), 
		.out(out[7:0]), 
		.en(controls[0])
	);
	
	decoder_3_8 dec3 (
		.in(in[2:0]), 
		.out(out[15:8]), 
		.en(controls[1])
	);
	
	decoder_3_8 dec4 (
		.in(in[2:0]), 
		.out(out[23:16]), 
		.en(controls[2])
	);
	
	decoder_3_8 dec5 (
		.in(in[2:0]), 
		.out(out[31:24]), 
		.en(controls[3])
	);

endmodule
