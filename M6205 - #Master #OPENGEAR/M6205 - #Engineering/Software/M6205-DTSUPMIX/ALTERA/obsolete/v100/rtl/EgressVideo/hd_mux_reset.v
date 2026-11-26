/*****************************************************/
// 		By: Peter Lo										  //
//		 Desc: Resets Xilinx HD/3GA - SDI core upon	  // 
//				 reset signal and fifo_full				  //
/*****************************************************/

module hd_mux_reset
  (
		input wire clk,
		input wire fifo_full,
		input wire reset,
		output reg reset_out
		
  );
  
  always @(posedge clk or posedge reset) begin
		if (reset ==1'b1) begin
			reset_out <=1'b1;
		end
		else if ( fifo_full ==1'b1) begin
			reset_out <= 1'b1;
		end
		else begin
			reset_out <=1'b0;
		end
	end
  
endmodule