`timescale 10ps/1fs

module mux256_64 (in3, in2, in1, in0, sel, out);
	input logic [63:0] in3, in2, in1, in0;
	input logic [1:0] sel;
	output logic [63:0] out;

	genvar i;
	
	generate 
		for (i = 0; i < 64; i++) begin : eachRouteMux
			mux4_1 routeMux1 (.in({in3[i], in2[i], in1[i], in0[i]}), .sel(sel), .out(out[i]));
		end
	endgenerate 

endmodule
