module fullAdder_64bit (A, B, result);
	input logic [63:0] A, B;
	output logic [63:0] result;
   logic [63:0] adderConnect;
	
	//Sets up the first 1 bit Adder outside the loop to change Cin
	fullAdder_bitslice Adder1 (.a(A[0]), .b(B[0]), .out(result[0]), .Cin(1'b0), .Cout(adderConnect[0]));
	
	//Generates the Adders for bits 63-2 of the result
	genvar i;
	generate 
		for (i = 1; i < 63; i++) begin: eachAdder
			fullAdder_bitslice largeAdder (.a(A[i]), .b(B[i]), .out(result[i]), .Cin(adderConnect[i - 1]), .Cout(adderConnect[i]));
		end
	endgenerate
	
	//Sets up the last 1 bit Adder outside the loop
	fullAdder_bitslice Adder64 (.a(A[63]), .b(B[63]), .out(result[63]), .Cin(adderConnect[62]), .Cout(adderConnect[63]));
	
endmodule