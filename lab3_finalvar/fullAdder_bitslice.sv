`timescale 10ps/1fs
module fullAdder_bitslice(a, b, out, Cin, Cout);
	input logic a, b, Cin;
	output logic out, Cout;
	logic [3:0] w;
	
	// Gate level logic for the adder. 
	xor #5 xor1 (out, b, a, Cin);
	//logic temp_xor;  // Temporary variable for intermediate XOR

    // Gate level logic for the adder. 
   // xor #5 xor1 (temp_xor, a, b);    // First XOR gate
   // xor #5 xor2 (out, temp_xor, Cin); // Second XOR gate
	and #5 and1 (w[1], a, b);
	and #5 and2 (w[2], a, Cin);
	and #5 and3 (w[3], b, Cin);
	or  #5 or1  (Cout, w[1], w[2], w[3]);
endmodule 

`timescale 1ns/1ps
module fullAdder_bitslice_tb();

    // Test signals
    logic a, b, Cin;
    logic out, Cout;

    // Instantiate the DUT (Device Under Test)
    fullAdder_bitslice dut (
        .a(a),
        .b(b),
        .Cin(Cin),
        .out(out),
        .Cout(Cout)
    );

    // Test stimulus
    initial begin
        // Apply different input combinations for a, b, and Cin
        a = 0; b = 0; Cin = 0; #10;
        a = 0; b = 0; Cin = 1; #10;
        a = 0; b = 1; Cin = 0; #10;
        a = 0; b = 1; Cin = 1; #10;
        a = 1; b = 0; Cin = 0; #10;
        a = 1; b = 0; Cin = 1; #10;
        a = 1; b = 1; Cin = 0; #10;
        a = 1; b = 1; Cin = 1; #10;

        // End simulation
        $stop;
    end

endmodule
