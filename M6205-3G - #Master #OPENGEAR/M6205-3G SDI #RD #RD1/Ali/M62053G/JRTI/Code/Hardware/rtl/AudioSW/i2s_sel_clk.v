//
//
//     I2s select 1 of 4 I2S streams (2 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module i2s_sel_clk
  (
   
   input wire reset_n,
   input wire mclk,
   input wire i2s_sel,
   
   input wire i2s_sel_sclkA,
   input wire i2s_sel_lrclkA,
   input wire i2s_sel_dataA,
   
   input wire i2s_sel_sclkB,
   input wire i2s_sel_lrclkB,
   input wire i2s_sel_dataB,

   output reg i2s_sel_out,
   output reg i2s_sel_lrclk_out,
   output reg i2s_sel_sclk_out
 
   );
      
   always @(posedge mclk or negedge reset_n) begin   // metastable harden the the reset
      if (reset_n == 0) begin             
	 i2s_sel_out       <= 1'b0;
	 i2s_sel_lrclk_out <= 1'b0;
	 i2s_sel_sclk_out  <= 1'b0;
	 
      end else begin
	 case (i2s_sel)
	   1'b0: begin 
	      i2s_sel_out <= i2s_sel_dataA; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclkA;
	      i2s_sel_sclk_out <= i2s_sel_sclkA;
	   end
	   
	   1'b1: begin 
	      i2s_sel_out <= i2s_sel_dataB; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclkB;
	      i2s_sel_sclk_out <= i2s_sel_sclkB;
	   end
	 endcase // case(i2s_sel)
      end // else: !if(reset_n == 0)
   end // always @ (posedge mclk or negedge reset_n)

endmodule // i2s_sel_1of4

