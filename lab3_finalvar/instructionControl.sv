module instructionControl (instrOut, condAddr19, brAddr26, UncondBr, BrTaken, clk, reset, wasBranch);
	output logic [31:0] instrOut;
	input logic [18:0] condAddr19;
	input logic [25:0] brAddr26;
	input logic UncondBr, BrTaken, clk, reset;
	input logic wasBranch;
	logic [63:0] toPC;
	logic [63:0] predPC;
	logic [63:0] rightPC;
	logic [63:0] memAddr, finalBranch, PCupdated, branchPC, normalPC; //memAddr - current PC
	
	PC pcunit(.in(toPC), .clk, .reset, .out(memAddr));
	
	mux128_64 brSelect (.in1({{38{brAddr26[25]}}, brAddr26}), .in0({{45{condAddr19[18]}}, condAddr19}), .sel(UncondBr), .out(finalBranch));
	
	
	// PC = PC + 4
	fullAdder_64bit PCplus4 (.A(rightPC), .B({{60{1'b0}}, 4'b0100}), .result(normalPC));
	
	// PC = PC + SignExtend((BrAddr26)/(CondAddr19))<<2.
	fullAdder_64bit branchCounter (.A({{finalBranch[61:0]}, 2'b00}), .B(rightPC), .result(branchPC));
	
	// Mux that decides between PC+4 or PC = PC + SignExtend((BrAddr26)/(CondAddr19))<<2.
	mux128_64 pcSelect (.in1(branchPC), .in0(normalPC), .sel(BrTaken), .out(toPC));
	
	instructmem instructionmem(.address(memAddr), .instruction(instrOut), .clk);
	
	// NEW CODE LAB4:
	
	mux128_64 muxforBranchPred (.in1(predPC), .in0(memAddr), .sel(wasBranch), .out(rightPC));
	Register_D_FF branchPredDFF (.q(predPC), .d(memAddr), .reset, .clk);  // initialise this and above line
	
	
	
	
	
	// add code for old flip lfop for brasnching
	 
endmodule


// var 2

//module instructionControl (instrOut, UncondBr, BrTaken, clk, reset, wasBranch);
//    output logic [31:0] instrOut;
//    input logic UncondBr, BrTaken, clk, reset, wasBranch;
//    // Internal signals
//    logic [63:0] toPC, memAddr, finalBranch, PCupdated, branchPC, normalPC;
//    logic [25:0] brAddr26;
//    logic [18:0] condAddr19;
//    logic [31:0] instruction;
//
//    // Program Counter Logic
//    PC pcunit(.in(toPC), .clk, .reset, .out(memAddr));
//
//    // Instruction Memory Fetch
//    instructmem instructionmem(.address(memAddr), .instruction(instruction), .clk);
//
//    // Extracting branch addresses from the instruction
//    assign brAddr26 = instruction[25:0];
//    assign condAddr19 = instruction[23:5];
//    assign instrOut = instruction;
//
//    // Branch Address Calculation
//    mux128_64 brSelect (
//        .in1({{38{brAddr26[25]}}, brAddr26}), 
//        .in0({{45{condAddr19[18]}}, condAddr19}), 
//        .sel(UncondBr), 
//        .out(finalBranch)
//    );
//
//    // Rest of the logic remains the same...
//	 fullAdder_64bit PCplus4 (.A(memAddr), .B({{60{1'b0}}, 4'b0100}), .result(normalPC));
//	
//	// PC = PC + SignExtend((BrAddr26)/(CondAddr19))<<2.
//	fullAdder_64bit branchCounter (.A({{finalBranch[61:0]}, 2'b00}), .B(memAddr), .result(branchPC));
//	
//	// Mux that decides between PC+4 or PC = PC + SignExtend((BrAddr26)/(CondAddr19))<<2.
//	mux128_64 pcSelect (.in1(branchPC), .in0(normalPC), .sel(BrTaken), .out(toPC));
//	
//	//instructmem instructionmem(.address(memAddr), .instruction(instrOut), .clk);
//	
//	// NEW CODE LAB4:
//	
//	mux128_64 muxforBranchPred (.in1(predPC), .in0(memAddr), .sel(wasBranch), .out(rightPC));
//	Register_D_FF branchPredDFF (.q(predPC), .d(memAddr), .reset, .clk);  // initialise this and above line
////	
////	
//endmodule

// var 3

//module instructionControl (instrOut, UncondBr, BrTaken, clk, reset, wasBranch);
//    output logic [31:0] instrOut;
//    input logic UncondBr, BrTaken, clk, reset, wasBranch;
//    // Internal signals
//    logic [63:0] toPC, memAddr, finalBranch, branchPC, normalPC, pcSelectOut, predPC;
//    logic [63:0] finalBranchShifted;
//    logic [25:0] brAddr26;
//    logic [18:0] condAddr19;
//    logic [31:0] instruction;
//
//    // Program Counter Logic
//    PC pcunit(.in(toPC), .clk, .reset, .out(memAddr));
//
//    // Instruction Memory Fetch
//    instructmem instructionmem(.address(memAddr), .instruction(instruction), .clk);
//
//    // Extracting branch addresses from the instruction
//    assign brAddr26 = instruction[25:0];
//    assign condAddr19 = instruction[23:5];
//    assign instrOut = instruction;
//
//    // Branch Address Calculation
//    mux128_64 brSelect (
//        .in1({{38{brAddr26[25]}}, brAddr26}), 
//        .in0({{45{condAddr19[18]}}, condAddr19}), 
//        .sel(UncondBr), 
//        .out(finalBranch)
//    );
//
//    // Shift finalBranch left by 2 bits (equivalent to multiplying by 4)
//    //shifter brShiftLeft2 (.value(finalBranch), .distance(6'd2), .direction(1'b0), .result(finalBranchShifted));
//
//    // PC = PC + 4
//    fullAdder_64bit PCplus4 (.A(memAddr), .B(64'd4), .result(normalPC));
//
//    // PC = PC + SignExtend((BrAddr26)/(CondAddr19))<<2.
//    fullAdder_64bit branchCounter (.A({{finalBranch[61:0]}, 2'b00}), .B(memAddr), .result(branchPC));
//
//    // Mux that decides between PC+4 or PC = PC + Branch Address
//    mux128_64 pcSelect (.in1(branchPC), .in0(normalPC), .sel(BrTaken), .out(pcSelectOut));
//
//    // NEW CODE LAB4: Branch Prediction Logic
//    // Decide whether to use predicted PC or calculated PC
//    mux128_64 muxforBranchPred (.in1(predPC), .in0(pcSelectOut), .sel(wasBranch), .out(toPC));
//
//    // Update predPC with the next PC value
//    Register_D_FF branchPredDFF (.q(predPC), .d(pcSelectOut), .reset, .clk);
//    
//endmodule


//var4




