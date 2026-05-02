module Register_D_FF (q, d, reset, clk);
	input logic [63:0] d;
	input logic clk, reset;
	output logic [63:0] q;
	
	genvar a;
	
	generate 
		for (a = 0; a < 64; a++) begin : eachFlop
			D_FF oneFlop (.q(q[a]), .d(d[a]), .reset, .clk);
		end
	endgenerate
	
endmodule 