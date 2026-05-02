module mux8_1 (in, sel, out);
	input logic [7:0] in;
	input logic [2:0] sel;
	output logic out;
	
	logic [1:0] mout;

   mux4_1 mux1 (.in(in[3:0]), .sel(sel[1:0]), .out(mout[0]));
	mux4_1 mux2 (.in(in[7:4]), .sel(sel[1:0]), .out(mout[1]));
	mux2_1 mux3 (.in(mout[1:0]), .sel(sel[2]), .out(out));

endmodule
