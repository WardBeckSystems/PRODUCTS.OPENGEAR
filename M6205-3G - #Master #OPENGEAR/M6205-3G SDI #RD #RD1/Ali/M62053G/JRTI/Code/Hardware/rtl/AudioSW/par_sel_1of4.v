//
//
//     Par select 1 of 4 PAR streams (2 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module par_sel_1of4
  (
   
   input wire reset_n,
   input wire pclk,
   input wire [1:0] par_sel,

   input wire audio1,
   input wire audio2,
   input wire audio3,
   input wire audio4,
   input wire audio5,
   input wire audio6,
   input wire audio7,
   input wire audio8,
  
   output reg audioA,
   output reg audioB,
   );
      
   always @(posedge pclk or negedge reset_n) begin   // metastable harden the the reset
      if (reset_n == 0) begin             
	 audioA  <= 24'h000000;
	 audioB  <= 24'h000000;
      end else begin
	 case (par_sel[2:0])
	   2'b00: begin 
	      audioA  <= audio1;
	      audioB  <= audio2;
	   end
	   2'b01: begin 
	      audioA  <= audio3;
	      audioB  <= audio4;
	   end
	   2'b10: begin 
	      audioA  <= audio5;
	      audioB  <= audio6;
	   end
	   2'b11: begin 
	      audioA  <= audio7;
	      audioB  <= audio8;
	   end	 
	 endcase // case(par_sel[2:0])
      end // else: !if(reset_n == 0)
   end // always @ (posedge par_clk or negedge reset_n)
   
endmodule // par_sel_1of4

