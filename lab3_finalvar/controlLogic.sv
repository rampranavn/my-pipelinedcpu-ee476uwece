module controlLogic (OpCode, zero, notFlagZero, negative, carryout, overflow, RegWrite, Reg2Loc, ALUSrc, ALUOp, MemWrite,
                     MemToReg, UncondBr, BrTaken, Imm_12, xfer_size, read_en, flagSet, direction, mulTrue, shiftTrue, wasBranch);
	input logic [10:0] OpCode;
	input logic zero, negative, carryout, overflow, notFlagZero;
	output logic direction, mulTrue, shiftTrue,RegWrite, Reg2Loc, ALUSrc, MemWrite, MemToReg, UncondBr, BrTaken, Imm_12, read_en, flagSet, wasBranch;
	output logic [2:0] ALUOp;
	output logic [3:0] xfer_size;
	
	parameter [10:0] ADDI = 11'b1001000100x, ADDS = 11'b10101011000, B = 11'b000101xxxxx,
						  CBZ = 11'b10110100xxx, LDUR = 11'b11111000010, STUR = 11'b11111000000,
						  SUBS = 11'b11101011000, B_LT = 11'b01010100xxx, LSL = 11'b11010011011, 
						  LSR = 11'b11010011010, MUL = 11'b10011011000;
						  
	
	always_comb 
		begin
			casex(OpCode)
				ADDI: 			  begin   
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b1;
										ALUSrc    = 1'b1;
										ALUOp     = 3'b010;
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'b1;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
									  end
				ADDS:            begin  
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b1;
										ALUSrc    = 1'b0;
										ALUOp     = 3'b010;
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'bx;  
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b1;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
									  end
				B: 				  begin   
									   RegWrite  = 1'b0;
										Reg2Loc   = 1'bx;
										ALUSrc    = 1'bx;
										ALUOp     = 3'bxxx;
										MemWrite  = 1'b0;
										MemToReg  = 1'bx;
										BrTaken   = 1'b1;
										UncondBr  = 1'b1;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b1;
									  end
				B_LT:            begin
									   RegWrite  = 1'b0;
										Reg2Loc   = 1'bx;
										ALUSrc    = 1'bx;
										ALUOp     = 3'bxxx;
										MemWrite  = 1'b0;
										MemToReg  = 1'bx;
										BrTaken   = negative ^ overflow; 
										UncondBr  = 1'b0;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b1;
									  end
				CBZ: 				  begin  
										RegWrite  = 1'b0;
										Reg2Loc   = 1'b0;
										ALUSrc    = 1'b0;
										ALUOp     = 3'b000;
										MemWrite  = 1'b0;
										MemToReg  = 1'bx;
										BrTaken   = notFlagZero; // Checks zero flag to see if it is true (one) or not.
										UncondBr  = 1'b0;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b1;
									  end
				LDUR:            begin  
										RegWrite  = 1'b1;
										Reg2Loc   = 1'bx;
										ALUSrc    = 1'b1;
										ALUOp     = 3'b010;
										MemWrite  = 1'b0;
										MemToReg  = 1'b1;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'b0;
										xfer_size = 4'b1000;
										read_en   = 1'b1;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
									  end
			   MUL:           begin  //do           
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b1;
										ALUSrc    = 1'b1;
										ALUOp     = 3'b001; 
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'b0;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b1;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
									  end
				STUR:            begin 
										RegWrite  = 1'b0;
										Reg2Loc   = 1'b0;
										ALUSrc    = 1'b1;
										ALUOp     = 3'b010;
										MemWrite  = 1'b1;
										MemToReg  = 1'bx;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'b0;
										xfer_size = 4'b1000;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;	
										wasBranch = 1'b0;
									  end
				LSL:           begin    
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b0;
										ALUSrc    = 1'bx;
										ALUOp     = 3'b111; //find opcode for LSL
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'b0;
										mulTrue = 1'b0;
										shiftTrue = 1'b1;
										wasBranch = 1'b0;
									  end
				SUBS:            begin // Need to add flags
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b1;
										ALUSrc    = 1'b0;
										ALUOp     = 3'b011;
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b1;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
									  end 
				LSR:            begin
										RegWrite  = 1'b1;
										Reg2Loc   = 1'b0;
										ALUSrc    = 1'bx;
										ALUOp     = 3'b111; //find opcode for LSL
										MemWrite  = 1'b0;
										MemToReg  = 1'b0;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'b1;
										mulTrue = 1'b0;
										shiftTrue = 1'b1;
										wasBranch = 1'b0;
									  end
				default          begin
									   RegWrite  = 1'b0;
										Reg2Loc   = 1'bx;
										ALUSrc    = 1'bx;
										ALUOp     = 3'bxxx;
										MemWrite  = 1'b0;
										MemToReg  = 1'bx;
										BrTaken   = 1'b0;
										UncondBr  = 1'bx;
										Imm_12    = 1'bx;
										xfer_size = 4'bxxxx;
										read_en   = 1'b0;
										flagSet   = 1'b0;
										direction = 1'bx;
										mulTrue = 1'b0;
										shiftTrue = 1'b0;
										wasBranch = 1'b0;
										end
			endcase																				
		end	
endmodule 
