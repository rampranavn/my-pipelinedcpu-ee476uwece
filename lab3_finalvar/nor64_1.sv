module nor64_1 (in, out);
	input logic [63:0] in;
	output logic out;
	logic [15:0] or1;
	logic [3:0] or2;
	
	genvar i;
	generate
		for (i = 0; i < 16; i++) begin : eachOr1
			or OR1 (or1[i], in[4*i], in[4*i+1], in[4*i+2], in[4*i+3]);
		end
	endgenerate
	
	generate
		for (i = 0; i < 4; i++) begin: eachOr2
			or OR2 (or2[i], or1[4*i], or1[4*i+1], or1[4*i+2], or1[4*i+3]);
		end
	endgenerate
	
	nor outNor (out, or2[0], or2[1], or2[2], or2[3]);
endmodule 