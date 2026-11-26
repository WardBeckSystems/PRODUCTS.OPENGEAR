//
//
//     I2s clock gen 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module i2s_clk_gen
  (
   input wire reset_n,
   input wire mclk,
   
   output reg sclk,
   output reg lrclk
   );

   reg [7:0] counter;
     
 
   always @(posedge mclk or negedge reset_n) begin   //
      if (reset_n == 0) begin             
	 sclk    <= 1'b0;
	 lrclk   <= 1'b0;
	 
      end else begin
	 counter <= counter + 1;
	 
	 sclk    <= ~counter[1];
	 lrclk   <= counter[7];
      end
   end // always @ (posedge mclk or negedge reset_n)
endmodule // i2s_clk_gen


