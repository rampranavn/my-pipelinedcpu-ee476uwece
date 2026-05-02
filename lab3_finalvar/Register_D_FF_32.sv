module Register_D_FF_32 (q, d, reset, clk);
	input logic [31:0] d;
	input logic clk, reset;
	output logic [31:0] q;
	
	genvar a;
	
	generate 
		for (a = 0; a < 32; a++) begin : eachFlop
			D_FF oneFlop (.q(q[a]), .d(d[a]), .reset, .clk);
		end
	endgenerate
	
endmodule