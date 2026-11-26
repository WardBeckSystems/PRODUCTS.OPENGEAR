//
//
//     I2s select 1 of 4 I2S streams (2 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module i2s_sel_1of4
  (
   
   input wire reset_n,
   
   input wire i2s_sel_sclk,
   input wire i2s_sel_lrclk_1_2,
   input wire i2s_sel_lrclk_3_4,
   input wire i2s_sel_lrclk_5_6,
   input wire i2s_sel_lrclk_7_8,
   
   input wire [1:0] i2s_sel,

   input wire i2s_sel_1_2,
   input wire i2s_sel_3_4,
   input wire i2s_sel_5_6,
   input wire i2s_sel_7_8,
  
   output reg i2s_sel_out,
   output reg i2s_sel_lrclk_out  
   );
      
   always @(posedge i2s_sel_sclk or negedge reset_n) begin   // metastable harden the the reset
      if (reset_n == 0) begin             
	 i2s_sel_out        <= 1'b0;
	 i2s_sel_lrclk_out  <= 1'b0;
      end else begin
	 //i2s_sel_lrclk_out  <= i2s_sel_lrclk;
	 case (i2s_sel[2:0])
	   2'b00: begin 
	      i2s_sel_out       <= i2s_sel_1_2  ; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclk_1_2  ; 
	     end
	   2'b01: begin 
	      i2s_sel_out       <= i2s_sel_3_4  ; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclk_3_4  ; 
	     end
	   2'b10: begin 
	      i2s_sel_out       <= i2s_sel_5_6  ; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclk_5_6  ; 
	     end
	   2'b11: begin 
	      i2s_sel_out       <= i2s_sel_7_8  ; 
	      i2s_sel_lrclk_out <= i2s_sel_lrclk_7_8  ; 
	     end	 
	 endcase // case(i2s_sel[2:0])
      end // else: !if(reset_n == 0)
   end // always @ (posedge i2s_clk or negedge reset_n)
   
endmodule // i2s_sel_1of4

