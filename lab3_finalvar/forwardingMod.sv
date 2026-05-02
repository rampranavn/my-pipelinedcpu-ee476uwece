module forwardingMod(forwardA, forwardB, dataForward, ForwardFlag, flagSetEX, wasBranch, ALUSrc, ExMem_RegWrite, MemWB_RegWrite, ExMem_Rd, MemWB_Rd, Rn, Rm);
	input logic ExMem_RegWrite, MemWB_RegWrite, flagSetEX, wasBranch, ALUSrc;
	input logic [4:0] ExMem_Rd, MemWB_Rd, Rn, Rm;
	output logic [1:0] forwardA, forwardB, dataForward;
	output logic ForwardFlag;
	
	always_comb begin 
		// EX hazard. Check if destination register is equal to X31 and if Rd in instruction k
		// is equal to source register (Rn) in instruction k+1.
		if ((ExMem_RegWrite) & (ExMem_Rd != 5'b11111) & (ExMem_Rd == Rn)) begin
			forwardA = 2'b10;
		// Same as above. However check source register Rm.	
		end else if ((MemWB_RegWrite) & (MemWB_Rd != 5'b11111) & (MemWB_Rd == Rn)  ) begin
			forwardA = 2'b01;
		end else begin
			forwardA = 2'b00;	
		end
		
		// EX hazard. Check if destination register is equal to X31 and if Rd in instruction k
		// is equal to source register (Rn) in instruction k+1.
		if ((ExMem_RegWrite) & (ExMem_Rd != 5'b11111) & (ExMem_Rd == Rm) & (!ALUSrc)) begin
			forwardB = 2'b10;
		// MEM hazard. 	
		end else if ((MemWB_RegWrite) & (MemWB_Rd != 5'b11111) & (MemWB_Rd == Rm) & (!ALUSrc)) begin
			forwardB = 2'b01;
		end else begin
			forwardB = 2'b00;	
		end
		
		if ((ExMem_RegWrite) & (ExMem_Rd != 5'b11111) & (ExMem_Rd == Rm)) begin
			dataForward = 2'b10;
		// MEM hazard. 	
		end else if ((MemWB_RegWrite) & (MemWB_Rd != 5'b11111) & (MemWB_Rd == Rm)) begin
			dataForward = 2'b01;
		end else begin
			dataForward = 2'b00;	
		end

		//Flag forwarding
		if (flagSetEX & wasBranch) begin
			ForwardFlag = 1;
		 end else begin
			ForwardFlag = 0; 
		end
		
	end

endmodule 