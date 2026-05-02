`timescale 10ps/1fs

module mux4_1 (out, in, sel);

	input logic [3:0] in;
	input logic [1:0] sel;
	output logic out;
	
	logic [1:0] w;

	mux2_1 mux1   (.out(w[0]), .in(in[1:0]), .sel(sel[0]));
	mux2_1 mux2   (.out(w[1]), .in(in[3:2]), .sel(sel[0]));
	mux2_1 mux3   (.out(out), .in(w[1:0]), .sel(sel[1]));

endmodule
