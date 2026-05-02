`timescale 10ps/1fs

module mux128_64 (in1, in0, sel, out);
	input logic [63:0] in1, in0;
	input logic sel;
	output logic [63:0] out;

	genvar i;
	
	generate 
		for (i = 0; i < 64; i++) begin : eachMux
			mux2_1 Mux2_1 (.in({in1[i], in0[i]}), .sel(sel), .out(out[i]));
		end
	endgenerate 

endmodule

