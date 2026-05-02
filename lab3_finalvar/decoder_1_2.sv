`timescale 10ps/1fs
module decoder_1_2 (in, out, en);
	input logic in, en;
	output logic [1:0] out;
	
	wire z;
	
	not #5 not1 (z, in);
	and #5 and_1 (out[0], en, z);
	and #5 and_2 (out[1], en, in);

endmodule
