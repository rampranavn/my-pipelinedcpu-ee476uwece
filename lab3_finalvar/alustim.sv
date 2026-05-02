// Meaning of signals in and out of the ALU:

// Flags:
// negative: whether the result output is negative if interpreted as 2's comp.
// zero: whether the result output was a 64-bit zero.
// overflow: on an add or subtract, whether the computation overflowed if the inputs are interpreted as 2's comp.
// carry_out: on an add or subtract, whether the computation produced a carry-out.

// cntrl			Operation						Notes:
// 000:			result = B						value of overflow and carry_out unimportant
// 010:			result = A + B
// 011:			result = A - B
// 100:			result = bitwise A & B		value of overflow and carry_out unimportant
// 101:			result = bitwise A | B		value of overflow and carry_out unimportant
// 110:			result = bitwise A XOR B	value of overflow and carry_out unimportant

// Test bench for ALU

`timescale 1ns/10ps

module alustim();

    // Parameter for delay between test cases
    parameter delay = 600000;

    // Input and output signals for the ALU
    logic [63:0] A, B;
    logic [2:0] cntrl;
    logic [63:0] result;
    logic negative, zero, overflow, carry_out;

    // ALU control signals
    parameter ALU_PASS_B = 3'b000, ALU_ADD = 3'b010, ALU_SUBTRACT = 3'b011;
    parameter ALU_AND = 3'b100, ALU_OR = 3'b101, ALU_XOR = 3'b110;

    // ALU instantiation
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

    // Task to display the result of each test
    task display_results();
        $display("Time: %0t, A: %b, B: %b, cntrl: %b, result: %b, neg: %b, zero: %b, ovf: %b, carry: %b", 
                  $time, A, B, cntrl, result, negative, zero, overflow, carry_out);
    endtask

    // Initial block to run the test cases
    initial begin
        // Test 1: Pass B through
        $display("Test 1: Pass B");
        cntrl = ALU_PASS_B;
        A = 64'h78875AAABBCCC223;
        B = 64'h0007778883332212;
        #delay;
        display_results();

        // Test 2: Add A and B
        $display("Test 2: Addition");
        cntrl = ALU_ADD;
        A = 64'h2232444442343432; // Small positive number
        B = 64'h0000033AAA000002; // Another small positive number
        #delay;
        display_results();

        // Test 3: Subtract B from A
        $display("Test 3: Subtraction");
        cntrl = ALU_SUBTRACT;
        A = 64'h000342A234434332;
        B = 64'h000000FFF1234451;
        #delay;
        display_results();

        // Test 4: Bitwise AND
        $display("Test 4: Bitwise AND");
        cntrl = ALU_AND;
        A = 64'hFFFFFFFFFFF00000;
        B = 64'h00000000FFFFFFFF;
        #delay;
        display_results();

        // Test 5: Bitwise OR
        $display("Test 5: Bitwise OR");
        cntrl = ALU_OR;
        A = 64'hAAAFFFFFFFFFFFFF;
        B = 64'h5555555555555555;
        #delay;
        display_results();

        // Test 6: Bitwise XOR
        $display("Test 6: Bitwise XOR");
        cntrl = ALU_XOR;
        A = 64'hAAAAFFFFFFFFFFFF;
        B = 64'h5555555555555555;
        #delay;
        display_results();

        // Test 7: Overflow detection (Addition)
        $display("Test 7: Overflow in Addition");
        cntrl = ALU_ADD;
        A = 64'h7FFFFFFFFFFFFFFF; // Max positive 64-bit value
        B = 64'h0000000000000001; // Small positive value
        #delay;
        display_results();

        // Test 8: Negative flag (Subtraction)
        $display("Test 8: Negative flag in Subtraction");
        cntrl = ALU_SUBTRACT;
        A = 64'h0000000000000005; // Smaller positive number
        B = 64'h0000000000000002; // Larger positive number
        #delay;
        display_results();

        // Test 9: Zero flag (Subtraction resulting in zero)
        $display("Test 9: Zero flag");
        cntrl = ALU_SUBTRACT;
        A = 64'h0000000000000002; // Same value for A and B
        B = 64'h0000000000000002;
        #delay;
        
		  // Test overflow with large negative numbers
			$display("Test 10: Overflow with negative numbers");
			cntrl = ALU_ADD;
			A = 64'h8000000000000000; // Most negative number
			B = 64'h8000000000000000; // Most negative number
			#delay;
			display_results();

			// Test subtraction overflow
			$display("Test 11: Subtraction overflow");
			cntrl = ALU_SUBTRACT;
			A = 64'h7FFFFFFFFFFFFFFF; // Max positive
			B = 64'h8000000000000000; // Most negative
			#delay;
			display_results();

			// Test negative flag with arithmetic
			$display("Test 12: Negative flag with arithmetic");
			cntrl = ALU_ADD;
			A = 64'h0000000000000001;
			B = 64'hFFFFFFFFFFFFFFFF; // -1 in 2's complement
			#delay;
			display_results();

			// Test negative flag with non-arithmetic
			$display("Test 13: Negative flag with AND");
			cntrl = ALU_AND;
			A = 64'hFFFFFFFFFFFFFFFF;
			B = 64'hFFFFFFFFFFFFFFFF;
			#delay;
			display_results();

        // End simulation
        $display("All tests completed.");
    end
endmodule
