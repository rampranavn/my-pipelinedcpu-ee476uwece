module cpu (clk, reset);
	input logic clk, reset;
	logic [63:0] Da, Db, DbEX, DaRF, DbMEM, DaEx, forwardDa, forwardDb, WriteData, aluB, aluBRF, aluBEX, DbRF, aluBforward, aluResult, dataMemOut, 
						addIMuxOut, imm_12, newPC, memAddr, //memAddr - oldPC value being used
					 normalIncPC, branchIncPC, bToAdder, postShiftB,
					 altBInput, shifter_out, shifter_out_mux, shifter_out_muxEX, firstOutputfromMult, nextOutputfromMult,
					 mult_out_mux, aluResultEX, shifter_out_muxMEM, WriteDataWB, WriteDataMem;
	logic [31:0] instructionIF, instructionRF;
	logic [25:0] brAddr26;
	logic [18:0] condAddr19;
	//logic [127:0] outFromMult = {mult_high, mult_low};
	logic [11:0] imm12;
	logic [10:0] opcode;
	logic [8:0] dAddr9;
	logic [4:0] Rd, RdRF, RdEX, RdMem, RdWB, Rm, Rn, Rmux;
	logic [5:0] shamtRF, shamtEX;
	logic [1:0] forwardA, forwardB, dataForward;
	
   //Control signals
   logic negative, zero, accelZero, overflow, carry_out, negTrue, trueZero, overflowTrue, carryTrue, zeroFlag, carryFlag, overflowFlag, negativeFlag;
	logic [2:0] ALUOp;
	logic RegWrite;
	logic [2:0] ALUOpRF, ALUOpEX;
	logic MemWrite;
	logic MemWriteRF, MemWriteEX, MemWriteMem;
	logic Reg2Loc;
	logic MemToRegRF, MemToRegEX, MemToRegMem;
	logic Imm_12;
	logic ALUSrc;
	logic MemToReg;
	logic mulTrueEX, mulTrueRF;
	logic shiftTrueEX, shiftTrueRF;
	logic UncondBr;
	logic BrTaken;
	logic wasBranch;
	logic read_enable;
	logic flagSet, ForwardFlag, flagSetEX, flagSetRF;
	//logic MemWriteRF, MemWriteEX, MemWriteMem;
	logic read_enableRF, read_enableEX, read_enableMem;
	logic [3:0] xfer_sizeRF, xfer_sizeEX, xfer_sizeMem;
	logic mulTrue;
	logic shiftTrue;
	logic RegWriteRF, RegWriteEX, RegWriteMem, RegWriteWB;
	logic directionRF, directionEX;
	logic [3:0] xfer_size;	
	
	
	assign RdRF = 	 	  instructionRF[4:0];
	assign Rn = 	 	  instructionRF[9:5];
	assign Rm = 	 	  instructionRF[20:16];
	assign opcode = 	  instructionRF[31:21];
	assign shamtRF =  	  instructionRF[15:10];
	assign imm12 =  	  instructionRF[21:10];
	assign dAddr9 = 	  instructionRF[20:12];
	assign brAddr26 =   instructionRF[25:0];
	assign condAddr19 = instructionRF[23:5];

//Control Logic the brain of the datapath
	
   controlLogic theBrain (.OpCode(opcode), .zero(zeroFlag), .notFlagZero(accelZero), .negative(negativeFlag), .carryout(carryFlag), .overflow(overflowFlag), .RegWrite(RegWriteRF), .Reg2Loc, 
   	                    .ALUSrc, .ALUOp(ALUOpRF), .MemWrite(MemWriteRF), .MemToReg(MemToRegRF), .UncondBr, .BrTaken, .wasBranch, 
   						     .Imm_12, .xfer_size(xfer_sizeRF), .read_en(read_enableRF), .flagSet(flagSetRF), .direction(directionRF), .mulTrue(mulTrueRF), .shiftTrue(shiftTrueRF)); 
								 
 // deal with advanced branches code here later
 
 forwardingMod theBrainOnSteroids (.forwardA, .forwardB, .dataForward, .ForwardFlag, .flagSetEX(flagSetEX), .wasBranch, .ALUSrc, .ExMem_RegWrite(RegWriteEX), .MemWB_RegWrite(RegWriteMem), .ExMem_Rd(RdEX), .MemWB_Rd(RdMem), .Rn(Rn), .Rm(Rmux)); // done init

//D_FF_enable so the flags change only when flag is being set

	DFF_en forZero (.q(trueZero), .d(zero), .en(flagSetEX), .clk); // tp init
	DFF_en forNegative (.q(negTrue), .d(negative), .en(flagSetEX), .clk); // to init
	DFF_en forCarryout (.q(carryTrue), .d(carry_out), .en(flagSetEX), .clk); // to init
	DFF_en forOverflow (.q(overflowTrue), .d(overflow), .en(flagSetEX), .clk); // to init done init
	
	 mux2_1 zeroForward (.in({zero, trueZero}), .sel(ForwardFlag), .out(zeroFlag));
	 mux2_1 negativeForward (.in({negative, negTrue}), .sel(ForwardFlag), .out(negativeFlag));
	 mux2_1 carryoutForward (.in({carry_out, carryTrue}), .sel(ForwardFlag), .out(carryFlag));
	 mux2_1 overflowForward (.in({overflow, overflowTrue}), .sel(ForwardFlag), .out(overflowFlag)); // done init
	// zero flag code:
	
	nor64_1 isZeroTrue (.out(accelZero), .in(aluBRF)); // done init
	
	
	// not yet added the signals to init: 
	// all the control signals passed to its relative cycle when needed
	D_FF ALUOp0 (.q(ALUOpEX[0]), .d(ALUOpRF[0]), .reset, .clk);
	D_FF ALUOp1 (.q(ALUOpEX[1]), .d(ALUOpRF[1]), .reset, .clk);
	D_FF ALUOp2 (.q(ALUOpEX[2]), .d(ALUOpRF[2]), .reset, .clk); // done init
	
	D_FF multOpSignal (.q(mulTrueEX), .d(mulTrueRF), .reset , .clk); // done init
	
	D_FF shifterOpSignal (.q(shiftTrueEX), .d(shiftTrueRF), .reset, .clk); // done init
	
	D_FF directionOpSignal (.q(directionEX), .d(directionRF), .reset, .clk); // 
	
	D_FF flagSet0 (.q(flagSetEX), .d(flagSetRF), .reset, .clk); // done init
	
	D_FF MemWrite0 (.q(MemWriteEX), .d(MemWriteRF), .reset, .clk); // done init
	D_FF MemWrite1 (.q(MemWriteMem), .d(MemWriteEX), .reset, .clk); // done init
	
	
	D_FF shamtMoving0 (.q(shamtEX[0]), .d(shamtRF[0]), .reset, .clk);
	D_FF shamtMoving1 (.q(shamtEX[1]), .d(shamtRF[1]), .reset, .clk);
	D_FF shamtMoving2 (.q(shamtEX[2]), .d(shamtRF[2]), .reset, .clk);
	D_FF shamtMoving3 (.q(shamtEX[3]), .d(shamtRF[3]), .reset, .clk);
	D_FF shamtMoving4 (.q(shamtEX[4]), .d(shamtRF[4]), .reset, .clk);
	D_FF shamtMoving5 (.q(shamtEX[5]), .d(shamtRF[5]), .reset, .clk);
	
	D_FF read_enable0 (.q(read_enableEX), .d(read_enableRF), .reset, .clk); // done init
	D_FF read_enable1 (.q(read_enableMem), .d(read_enableEX), .reset, .clk); // done init
	
	D_FF xfer_size0 (.q(xfer_sizeEX[0]), .d(xfer_sizeRF[0]), .reset, .clk);
	D_FF xfer_size1 (.q(xfer_sizeEX[1]), .d(xfer_sizeRF[1]), .reset, .clk);
	D_FF xfer_size2 (.q(xfer_sizeEX[2]), .d(xfer_sizeRF[2]), .reset, .clk);
	D_FF xfer_size3 (.q(xfer_sizeEX[3]), .d(xfer_sizeRF[3]), .reset, .clk);
	D_FF xfer_size4 (.q(xfer_sizeMem[0]), .d(xfer_sizeEX[0]), .reset, .clk);
	D_FF xfer_size5 (.q(xfer_sizeMem[1]), .d(xfer_sizeEX[1]), .reset, .clk);
	D_FF xfer_size6 (.q(xfer_sizeMem[2]), .d(xfer_sizeEX[2]), .reset, .clk);
	D_FF xfer_size7 (.q(xfer_sizeMem[3]), .d(xfer_sizeEX[3]), .reset, .clk); // done init
	
	D_FF MemToReg0 (.q(MemToRegEX), .d(MemToRegRF), .reset, .clk);
	D_FF MemToReg1 (.q(MemToRegMem), .d(MemToRegEX), .reset, .clk); // done init
	
	D_FF RegWrite0 (.q(RegWriteEX), .d(RegWriteRF), .reset, .clk); 
	D_FF RegWrite1 (.q(RegWriteMem), .d(RegWriteEX), .reset, .clk);
	D_FF RegWrite2 (.q(RegWriteWB), .d(RegWriteMem), .reset, .clk); // done init
	

	// add forwarding unit and muxes to here: 
	
	mux256_64 forwardResultA (.in3(64'h0000000000000000), .in2(shifter_out_muxEX), .in1(WriteDataMem), .in0(forwardDa), .sel(forwardA), .out(DaRF)); // to init
	mux256_64 forwardResultB (.in3(64'h0000000000000000), .in2(shifter_out_muxEX), .in1(WriteDataMem), .in0(aluBforward), .sel(forwardB), .out(aluBRF)); // to init
	mux256_64 forwardResultBforMem (.in3(64'h0000000000000000), .in2(shifter_out_muxEX), .in1(WriteDataMem), .in0(forwardDb), .sel(dataForward), .out(DbRF)); // to init match signals too, init done
	
	
	// add code for when flags needed early, use forwarding logic DONE FOR NOW 
	

	
	
// PC logic from the instructionControl

	instructionControl pcCalc (.instrOut(instructionIF), .condAddr19, .brAddr26, .UncondBr, .BrTaken, .clk, .reset, .wasBranch); // init instruction IF done
	//instructionControl pcCalc (.instrOut(instructionIF), .UncondBr, .BrTaken, .clk, .reset, .wasBranch);
	Register_D_FF_32 passingInstruct (.q(instructionRF), .d(instructionIF), .reset, .clk); // init this also, this also done
	
	
	
	
	
//Data path logic
	
	//Regfile Hookups
	
	mux10_5 regMux (.in1(Rm), .in0(RdRF), .sel(Reg2Loc), .out(Rmux)); // done init 
	
	regfile registerFile (.ReadData1(forwardDa), .ReadData2(forwardDb), .WriteData(WriteDataWB), .ReadRegister1(Rn), 
	                      .ReadRegister2(Rmux), .WriteRegister(RdWB), .RegWrite(RegWriteWB), .clk(clk)); // done init
   
	
   //Immediate and Address MUXing 	
	// This mux decides between dArr9 and imm12
	
	mux128_64 immOrAddrMux (.in1({{52{1'b0}}, imm12}), .in0({{55{dAddr9[8]}}, dAddr9}), .sel(Imm_12), .out(addIMuxOut)); // done init
	
	// shifter shifts the values
	 shifter shifter_mod (.distance(shamtEX), .direction(directionEX), .value(DaEx), .result(shifter_out));
	//shifter shifter_mod (.distance(shamtRF), .direction(directionRF), .value(DaRF), .result(shifter_out));	// done init
	
	// mux to choose multMuxOutput and shifter_output
	mux128_64 shifterMux (.in1(shifter_out), .in0(mult_out_mux), .sel(shiftTrueEX), .out(shifter_out_muxEX)); // done init
	
	// multiplier
	
	mult mult_mod (.A(DaEx), .B(DbEX), .doSigned(1'b0), .mult_low(firstOutputfromMult), .mult_high(nextOutputfromMult)); // done init
	
	mux128_64 multMux (.in1(firstOutputfromMult), .in0(aluResultEX), .sel(mulTrueEX), .out(mult_out_mux)); // done init
	
	//ALU Hookups
		
	//Sends either ReadData2 (register Db) or the choice between Imm_12 and Daddr9
	mux128_64 alusrcMUX (.in1(addIMuxOut), .in0(forwardDb), .sel(ALUSrc), .out(aluBforward)); // init these signals done init
	
	
	Register_D_FF rftoex0 (.q(DaEx), .d(DaRF), .reset, .clk); // done init
	Register_D_FF rftoex1 (.q(DbEX), .d(DbRF), .reset, .clk); // done init
	Register_D_FF rftoex2 (.q(aluBEX), .d(aluBRF), .reset, .clk); // done init
	
	Register_D_FF_5 rftoex4 (.q(RdEX), .d(RdRF), .reset, .clk); // done init
	
	
	
	// The final alu connections
	alu mainALU (.A(DaEx), .B(aluBEX), .cntrl(ALUOpEX), .result(aluResultEX), .negative, .zero, .overflow, .carry_out); // done init
	
	
	Register_D_FF extomem0 (.q(DbMEM), .d(DbEX), .reset, .clk); // done init
	// Register_D_FF extomem1 (.q(aluResultMem), .d(aluResultEX), .reset, .clk);
	Register_D_FF extomem1 (.q(shifter_out_muxMEM), .d(shifter_out_muxEX), .reset, .clk); // done 
	Register_D_FF_5 extomem3 (.q(RdMem), .d(RdEX), .reset, .clk); // done init
	
	
	//DataMem hookups
	datamem dataMemory (.address(shifter_out_muxMEM), .write_enable(MemWriteMem), .read_enable(read_enableMem), .write_data(DbMEM), .clk(clk), .xfer_size(xfer_sizeMem), .read_data(dataMemOut)); // done init
	
	
	mux128_64 datamemMUX (.in1(dataMemOut), .in0(shifter_out_muxMEM), .sel(MemToRegMem), .out(WriteDataMem));	  // come up with signals for the RF to EX for done inbit
	//mux128_64 datamemMUX (.in1(dataMemOut), .in0(aluResult), .sel(MemToReg), .out(WriteData));	
	
	// connects between mem and wb : 
	
	Register_D_FF memtowb0 (.q(WriteDataWB), .d(WriteDataMem), .reset, .clk); // done init
	
	Register_D_FF_5 memtowb1 (.q(RdWB), .d(RdMem), .reset, .clk); // done init
	

endmodule