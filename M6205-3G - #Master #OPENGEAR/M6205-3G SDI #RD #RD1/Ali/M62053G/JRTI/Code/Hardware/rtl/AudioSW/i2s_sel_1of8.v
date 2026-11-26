//
//
//     I2s select 1 of 8 I2S streams (4 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module i2s_sel_1of8
  (
   
   input wire reset_n,
   
   input wire i2s_sel_sclk,
   input wire i2s_sel_lrclk_1_2,  
   input wire i2s_sel_lrclk_3_4,  
   input wire i2s_sel_lrclk_5_6,  
   input wire i2s_sel_lrclk_7_8,  
   input wire i2s_sel_lrclk_9_10, 
   input wire i2s_sel_lrclk_11_12,
   input wire i2s_sel_lrclk_13_14,
   input wire i2s_sel_lrclk_15_16,
  
   input wire [2:0] i2s_sel,

   input wire i2s_sel_1_2,  
   input wire i2s_sel_3_4,  
   input wire i2s_sel_5_6,  
   input wire i2s_sel_7_8,  
   input wire i2s_sel_9_10, 
   input wire i2s_sel_11_12,
   input wire i2s_sel_13_14,
   input wire i2s_sel_15_16,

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
	   3'b000: begin 
	      i2s_sel_out       <= i2s_sel_1_2  ;
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_1_2  ;
	   end
	   3'b001: begin 
	      i2s_sel_out       <= i2s_sel_3_4  ; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_3_4  ;
	   end
	   3'b010: begin 
	      i2s_sel_out       <= i2s_sel_5_6  ; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_5_6  ;
	   end
	   3'b011: begin 
	      i2s_sel_out       <= i2s_sel_7_8  ; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_7_8  ;
	   end
	   3'b100: begin 
	      i2s_sel_out       <= i2s_sel_9_10 ; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_9_10  ;
	   end
	   3'b101: begin 
	      i2s_sel_out       <= i2s_sel_11_12; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_11_12  ;
	   end
	   3'b110: begin 
	      i2s_sel_out       <= i2s_sel_13_14; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_13_14  ;
	   end
	   3'b111: begin 
	      i2s_sel_out       <= i2s_sel_15_16; 
 	      i2s_sel_lrclk_out <= i2s_sel_lrclk_15_16  ;
	   end	 
	 endcase // case(i2s_sel[2:0])
      end // else: !if(reset_n == 0)
   end // always @ (posedge i2s_clk or negedge reset_n)
   
endmodule // i2s_sel_1of8

