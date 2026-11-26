//
//
//     parallel 24 bit audio to i2s format 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module parallelAudio_to_i2s
  (
   input wire reset_n,   
   input wire sclk,
   input wire lrclk,
   input wire [23:0] parallel_chA,
   input wire [23:0] parallel_chB,

   output reg lrclk_out,
   output reg i2s_out
  
   );

   wire [5:0] counter;
   
   
   always @(negedge sclk or negedge reset_n) begin   //
      if (reset_n == 0) begin             
	 i2s_out <= 1'b0;
	 counter[5:0] <= 6'h3f;	 
      end else begin
	 lrclk_out   <= lrclk;
	 
	 if ((lrclk == 1'b1) && (lrclk_out == 1'b0)) begin
	    counter[5:0] <= 6'h3f; //00
	 end else begin
	    counter[5:0] <= counter[5:0] + 1;
	 end
	 
	 
	 case (counter)
	   6'b000000: begin i2s_out <= parallel_chA[23]; end
	   6'b000001: begin i2s_out <= parallel_chA[22]; end
	   6'b000010: begin i2s_out <= parallel_chA[21]; end
	   6'b000011: begin i2s_out <= parallel_chA[20]; end
	   6'b000100: begin i2s_out <= parallel_chA[19]; end
	   6'b000101: begin i2s_out <= parallel_chA[18]; end
	   6'b000110: begin i2s_out <= parallel_chA[17]; end 
	   6'b000111: begin i2s_out <= parallel_chA[16]; end
	   
	   6'b001000: begin i2s_out <= parallel_chA[15]; end
	   6'b001001: begin i2s_out <= parallel_chA[14]; end 
	   6'b001010: begin i2s_out <= parallel_chA[13]; end
	   6'b001011: begin i2s_out <= parallel_chA[12]; end
	   6'b001100: begin i2s_out <= parallel_chA[11]; end	   
	   6'b001101: begin i2s_out <= parallel_chA[10]; end
	   6'b001110: begin i2s_out <= parallel_chA[9]; end
	   6'b001111: begin i2s_out <= parallel_chA[8]; end
	   
	   6'b010000: begin i2s_out <= parallel_chA[7]; end 
	   6'b010001: begin i2s_out <= parallel_chA[6]; end
	   6'b010010: begin i2s_out <= parallel_chA[5]; end
	   6'b010011: begin i2s_out <= parallel_chA[4]; end 
	   6'b010100: begin i2s_out <= parallel_chA[3]; end
	   6'b010101: begin i2s_out <= parallel_chA[2]; end
	   6'b010110: begin i2s_out <= parallel_chA[1]; end	   
	   6'b010111: begin i2s_out <= parallel_chA[0]; end
	   
	   6'b011000: begin i2s_out <= 1'b0; end
	   6'b011001: begin i2s_out <= 1'b0; end
	   6'b011010: begin i2s_out <= 1'b0; end
	   6'b011011: begin i2s_out <= 1'b0; end	   
	   6'b011100: begin i2s_out <= 1'b0; end
	   6'b011101: begin i2s_out <= 1'b0; end
	   6'b011110: begin i2s_out <= 1'b0; end
	   6'b011111: begin i2s_out <= 1'b0; end
	   
	   6'b100000: begin i2s_out <= parallel_chB[23]; end
	   6'b100001: begin i2s_out <= parallel_chB[22]; end
	   6'b100010: begin i2s_out <= parallel_chB[21]; end
	   6'b100011: begin i2s_out <= parallel_chB[20]; end
	   6'b100100: begin i2s_out <= parallel_chB[19]; end
	   6'b100101: begin i2s_out <= parallel_chB[18]; end
	   6'b100110: begin i2s_out <= parallel_chB[17]; end 
	   6'b100111: begin i2s_out <= parallel_chB[16]; end
	   
	   6'b101000: begin i2s_out <= parallel_chB[15]; end
	   6'b101001: begin i2s_out <= parallel_chB[14]; end 
	   6'b101010: begin i2s_out <= parallel_chB[13]; end
	   6'b101011: begin i2s_out <= parallel_chB[12]; end
	   6'b101100: begin i2s_out <= parallel_chB[11]; end	   
	   6'b101101: begin i2s_out <= parallel_chB[10]; end
	   6'b101110: begin i2s_out <= parallel_chB[9]; end
	   6'b101111: begin i2s_out <= parallel_chB[8]; end
	   
	   6'b110000: begin i2s_out <= parallel_chB[7]; end 
	   6'b110001: begin i2s_out <= parallel_chB[6]; end
	   6'b110010: begin i2s_out <= parallel_chB[5]; end
	   6'b110011: begin i2s_out <= parallel_chB[4]; end 
	   6'b110100: begin i2s_out <= parallel_chB[3]; end
	   6'b110101: begin i2s_out <= parallel_chB[2]; end
	   6'b110110: begin i2s_out <= parallel_chB[1]; end	   
	   6'b110111: begin i2s_out <= parallel_chB[0]; end
	   
	   6'b111000: begin i2s_out <= 1'b0; end
	   6'b111001: begin i2s_out <= 1'b0; end
	   6'b111010: begin i2s_out <= 1'b0; end
	   6'b111011: begin i2s_out <= 1'b0; end	   
	   6'b111100: begin i2s_out <= 1'b0; end
	   6'b111101: begin i2s_out <= 1'b0; end
	   6'b111110: begin i2s_out <= 1'b0; end
	   6'b111111: begin i2s_out <= 1'b0; end

	   default:  begin i2s_out <= 1'b0; end
	 endcase // case(counter)
      end // else: !if(reset_n == 0)
   end // always @ (posedge sclk or negedge reset_n)

endmodule // i2s_clk_gen


