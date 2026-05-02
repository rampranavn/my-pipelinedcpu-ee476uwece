`timescale 10ps/1fs

module mux2_1 (
	input logic [1:0] in,   // Corrected array declaration
	input logic sel,
	output logic out
);
	logic [2:0] w;

	not #5 notSel (w[0], sel); // inv sel - w0
	and #5 and0 (w[1], w[0], in[0]); // 
	and #5 and1 (w[2], sel, in[1]);
	or #5 orOut (out, w[1], w[2]);

endmodule
