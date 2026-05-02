`timescale 10ps/1fs
module alu_bitslice (a, b, out, Cin, Cout, en);
	input logic [2:0] en;
	input logic  a, b, Cin;
	output logic out, Cout;
	logic [3:0] option;
	logic notB, B;
	
	
	and #5 and1 (option[0], b, a);
	or  #5 or1  (option[1], b, a);
	xor #5 xor1 (option[2], b, a);
	not #5 not1 (notB, b);
	
	mux2_1 mux1 (.in({notB, b}), .sel(en[0]), .out(B));
	
	fullAdder_bitslice submodule1 (.a(a), .b(B), .out(option[3]), .Cin, .Cout);
		
	

	mux8_1  selector (.in({1'b0, option[2:0], option[3], option[3], 1'b0, b}), .sel(en[2:0]), .out);		
endmodule

`timescale 1ns/1ps
module alu_bitslice_tb();

    // Test signals
    logic a, b, Cin;
    logic [2:0] en;  // Control signal for ALU operations
    logic out, Cout;

    // Instantiate the DUT (Device Under Test)
    alu_bitslice dut (
        .a(a),
        .b(b),
        .Cin(Cin),
        .en(en),
        .out(out),
        .Cout(Cout)
    );

    // Test stimulus
    initial begin
        // Test AND operation (en = 3'b100)
        en = 3'b100;
        a = 1; b = 1; Cin = 0; #10; // Expect AND result: 1
        a = 1; b = 0; Cin = 0; #10; // Expect AND result: 0
			a = 0; b = 0; Cin = 0; #10; // Expect OR result: 1
        a = 0; b = 1; Cin = 0; #10; //
        // Test OR operation (en = 3'b101)
        en = 3'b101;
        a = 1; b = 1; Cin = 0; #10; // Expect OR result: 1
        a = 0; b = 1; Cin = 0; #10; // Expect OR result: 1
		   a = 0; b = 0; Cin = 0; #10; // Expect OR result: 1
        a = 1; b = 0; Cin = 0; #10; // Expect OR result: 1
        // Test XOR operation (en = 3'b110)
        en = 3'b110;
        a = 1; b = 1; Cin = 0; #10; // Expect XOR result: 0
        a = 1; b = 0; Cin = 0; #10;
		 a = 0; b = 0; Cin = 0; #10; // Expect XOR result: 0
        a = 0; b = 1; Cin = 0; #10; // Expect XOR result: 1

        // Test Addition (en = 3'b010)
        en = 3'b010;
        a = 1; b = 1; Cin = 0; #10; // Expect result: 2 (Cout = 1, sum = 0)
        a = 1; b = 0; Cin = 1; #10; // Expect result: 2 (Cout = 1, sum = 0)
			a = 0; b = 0; Cin = 0; #10; // Expect OR result: 1
        a = 0; b = 1; Cin = 0; #10; //
        // Test Subtraction (en = 3'b011) -> Same as Addition but using Cin for carry-in
        en = 3'b011;
        a = 1; b = 1; Cin = 0; #10; // Expect result: 0
        a = 1; b = 0; Cin = 1; #10; // Expect result: 1
			a = 0; b = 0; Cin = 0; #10; // Expect OR result: 1
        a = 0; b = 1; Cin = 0; #10; //
        // End simulation
        $stop;
    end

endmodule
