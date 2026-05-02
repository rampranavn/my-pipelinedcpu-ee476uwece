`timescale 1ns/10ps

module regfile (ReadData1, ReadData2, WriteData, 
                ReadRegister1, ReadRegister2, WriteRegister,
                RegWrite, clk);
                
    input logic [4:0] ReadRegister1, ReadRegister2, WriteRegister;
    input logic [63:0] WriteData;
    output logic [63:0] ReadData1, ReadData2;
    input logic RegWrite; 
    input logic clk;
    logic [31:0][63:0] ffQ;
    logic [31:0] decodeOut;
	 logic clk_not; 
	 
	 not clkinvert (clk_not, clk);
    
    // Decoder instantiation
    decoder_5_32 decoder (.in(WriteRegister), .en(RegWrite), .out(decodeOut));
    
    // Generate DFFs for each bit of each register
    genvar i, j;
    generate 
        for (i = 0; i < 31; i++) begin : eachReg
            for (j = 0; j < 64; j++) begin : eachDFF
				//if (i == 31) begin 
					//DFF_en dFFx31 (.q(ffQ[i][j]), .d(1'b0), .en(decodeOut[i]), .clk);
				//end 
				//else begin
                DFF_en dFF (.q(ffQ[i][j]), .d(WriteData[j]), .en(decodeOut[i]), .clk(clk_not));
					 //end
            end
        end
    endgenerate
    
    // Set X31 to all zeroes
    assign ffQ[31] = 64'b0;
	 
	// genvar l;
	 //generate 
		//	for (l = 0; l < 64; l++) begin: eachDFFx31
		//		DFF_en dFFx31 (.q(ffQ[31][l]), .d(WriteData[0]), .en(decodeOut[i]), clk);
		//	end
//	endgenerate

    // Corrected: Mux input wiring
    genvar k, m;
    generate
        for (k = 0; k < 64; k++) begin : eachMux
            logic [31:0] mux_input1, mux_input2;
            // Collect k-th bit of each register
            for (m = 0; m < 32; m++) begin : eachFF
                assign mux_input1[m] = ffQ[m][k];
                assign mux_input2[m] = ffQ[m][k];
            end
            // Pass the collected bits to the mux
            mux32_1 mux1 (.in(mux_input1), .sel(ReadRegister1[4:0]), .out(ReadData1[k]));
            mux32_1 mux2 (.in(mux_input2), .sel(ReadRegister2[4:0]), .out(ReadData2[k]));
        end
    endgenerate
    
endmodule
