// Rampranav, Aakash
// 10/06/2024
// Lab1-469
// This module includes the logic of a DFF with an enable that dictates
// when the new value is fed into the system. 

module DFF_en (q, d, en, clk);
    input logic d, en, clk;
    output logic q;
    logic muxOut;
    logic [1:0] in;

    // Assign values to input lines for the mux
    assign in[1] = d;
    assign in[0] = q;

    // Mux instantiation
    mux2_1 mux1 (.in(in[1:0]), .sel(en), .out(muxOut)); // muxOut now holds the output

    // D Flip-Flop instantiation
    D_FF D_base (.q(q), .d(muxOut), .reset(1'b0), .clk(clk));

endmodule
