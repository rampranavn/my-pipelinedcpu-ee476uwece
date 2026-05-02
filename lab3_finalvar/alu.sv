`timescale 10ps/1fs
module alu (A, B, cntrl, result, negative, zero, overflow, carry_out);
	input logic [63:0] A, B;
	input logic [2:0]  cntrl;
	output logic [63:0] result;
	output logic negative, zero, overflow, carry_out;
   logic [62:0] carrys;
	
	alu_bitslice Alu1 (.a(A[0]), .b(B[0]), .out(result[0]), .Cin(cntrl[0]), .Cout(carrys[0]), .en(cntrl[2:0]));
	
	genvar i;
	generate 
		for (i = 1; i < 63; i++) begin: makeAlu
			alu_bitslice AluBit (.a(A[i]), .b(B[i]), .out(result[i]), .Cin(carrys[i - 1]), .Cout(carrys[i]), .en(cntrl[2:0]));
		end
	endgenerate
	
	alu_bitslice Alu64 (.a(A[63]), .b(B[63]), .out(result[63]), .Cin(carrys[62]), .Cout(carry_out), .en(cntrl[2:0]));
	
	nor64_1 zero_flag (.in(result), .out(zero));
	
	xor #5 overflow_check (overflow, carry_out, carrys[62]);
	
	assign negative = result[63]; 
endmodule 

`timescale 1ns/1ps
module alu_tb();

    // Test signals
    logic [63:0] A, B;
    logic [2:0] cntrl;  // Control signal for ALU operations
    logic [63:0] result;
    logic negative, zero, overflow, carry_out;

    // Instantiate the DUT (Device Under Test)
    alu dut (
        .A(A),
        .B(B),
        .cntrl(cntrl),
        .result(result),
        .negative(negative),
        .zero(zero),
        .overflow(overflow),
        .carry_out(carry_out)
    );

    // Test stimulus
    initial begin
        // Test ADD operation (cntrl = 3'b010)
        cntrl = 3'b010;
        A = 64'h0000000000000001;
        B = 64'h0000000000000001; #10;  // Expect result: 2

        // Test SUBTRACT operation (cntrl = 3'b011)
        cntrl = 3'b011;
        A = 64'h0000000000000002;
        B = 64'h0000000000000001; #10;  // Expect result: 1

        // Test AND operation (cntrl = 3'b100)
        cntrl = 3'b100;
        A = 64'hFFFFFFFFFFFFFFFF;
        B = 64'h000000000000000F; #10;  // Expect result: 0x000000000000000F

        // Test OR operation (cntrl = 3'b101)
        cntrl = 3'b101;
        A = 64'h00000000000000F0;
        B = 64'h000000000000000F; #10;  // Expect result: 0x00000000000000FF

        // Test XOR operation (cntrl = 3'b110)
        cntrl = 3'b110;
        A = 64'h00000000000000FF;
        B = 64'h00000000000000FF; #10;  // Expect result: 0x0000000000000000

        // End simulation
        $stop;
    end

endmodule
