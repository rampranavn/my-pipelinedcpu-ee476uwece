module mux16_1 (
    input logic [15:0] in,    // 16-bit input array
    input logic [3:0] sel,    // 4-bit select signal
    output logic out          // Output signal
);
    logic [3:0] w;            // Intermediate wires for outputs of the 4-to-1 multiplexers

    genvar i;
    generate
        // Generate four 4-to-1 multiplexers to handle 16 input lines
        for (i = 0; i < 4; i++) begin : eachMux
            mux4_1 currMux (
                .in(in[(4*i) +: 4]),  // Extract 4-bit segment from the 16-bit input
                .sel(sel[1:0]),       // Lower 2 bits of the select line
                .out(w[i])            // Connect to the intermediate output wire
            );
        end
    endgenerate

    // Final 4-to-1 multiplexer to produce the output
    mux4_1 outMux (
        .in(w),               // 4-bit input from the intermediate mux outputs
        .sel(sel[3:2]),       // Upper 2 bits of the select line for final selection
        .out(out)             // Connect to the output signal
    );

endmodule
