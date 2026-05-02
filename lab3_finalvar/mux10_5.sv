module mux10_5 (in1, in0, sel, out);
	input logic [4:0] in1, in0;
	input logic sel;
	output logic [4:0] out;

	genvar i;
	
	generate 
		for (i = 0; i < 5; i++) begin : eachRouteMux
			mux2_1 routeMux1 (.in({in1[i], in0[i]}), .sel(sel), .out(out[i]));
		end
	endgenerate 

endmodule