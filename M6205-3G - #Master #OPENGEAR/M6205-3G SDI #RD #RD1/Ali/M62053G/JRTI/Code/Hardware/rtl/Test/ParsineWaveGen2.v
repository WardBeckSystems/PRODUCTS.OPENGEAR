// 
// 
//   Verilog module to create a sine wave.
// 
// 
//   Written By: Thane Brown.
// 
//`define index 27
	      
module ParsineWaveGen2
  (
   //input wire [7:0]   AESvolume ,
   input wire         lrclk  ,
   
   input wire         reset_n,     
   output reg [23:0]  sinePar
   );
   
   reg [6:0] address;
   reg [6:0] laddress;
   reg [6:0] raddress;
   reg [5:0] lrcounter;
   //reg [31:0] sinePar;
   //wire [31:0] AESvolume;

   
   always @(posedge lrclk or negedge reset_n) begin
      if (reset_n == 0)begin       
         sinePar        <= 1'b0;
	 address[6:0]   <= 7'd00;	 
	 
      end else begin
	 address <= address +1;
	 
         case(address)             
           7'd0:  begin sinePar <= 24'h000000; end 
           7'd1:  begin sinePar <= 24'h085f20; end 
           7'd2:  begin sinePar <= 24'h10b513; end 
           7'd3:  begin sinePar <= 24'h18f8b6; end 
           7'd4:  begin sinePar <= 24'h2120f9; end 
           7'd5:  begin sinePar <= 24'h2924eb; end 
           7'd6:  begin sinePar <= 24'h30fbc2; end 
           7'd7:  begin sinePar <= 24'h389ce7; end 
           7'd8:  begin sinePar <= 24'h3ffffc; end 
           7'd9:  begin sinePar <= 24'h471ce8; end 
           7'd10: begin sinePar <= 24'h4debe0; end 
           7'd11: begin sinePar <= 24'h54656c; end 
           7'd12: begin sinePar <= 24'h5a8274; end 
           7'd13: begin sinePar <= 24'h603c44; end 
           7'd14: begin sinePar <= 24'h658c95; end 
           7'd15: begin sinePar <= 24'h6a6d94; end 
           7'd16: begin sinePar <= 24'h6ed9e7; end 
           7'd17: begin sinePar <= 24'h72ccb5; end 
           7'd18: begin sinePar <= 24'h7641ab; end 
           7'd19: begin sinePar <= 24'h7934fe; end 
           7'd20: begin sinePar <= 24'h7ba371; end 
           7'd21: begin sinePar <= 24'h7d8a5c; end 
           7'd22: begin sinePar <= 24'h7ee7a8; end 
           7'd23: begin sinePar <= 24'h7fb9d5; end 
           7'd24: begin sinePar <= 24'h7fffff; end //top
           7'd25: begin sinePar <= 24'h7fb9d7; end 
           7'd26: begin sinePar <= 24'h7ee7ab; end 
           7'd27: begin sinePar <= 24'h7d8a60; end 
           7'd28: begin sinePar <= 24'h7ba377; end 
           7'd29: begin sinePar <= 24'h793505; end 
           7'd30: begin sinePar <= 24'h7641b3; end 
           7'd31: begin sinePar <= 24'h72ccbf; end 
           7'd32: begin sinePar <= 24'h6ed9f2; end 
           7'd33: begin sinePar <= 24'h6a6da0; end 
           7'd34: begin sinePar <= 24'h658ca3; end 
           7'd35: begin sinePar <= 24'h603c53; end 
           7'd36: begin sinePar <= 24'h5a8284; end 
           7'd37: begin sinePar <= 24'h54657d; end   

           7'd38: begin sinePar <= 24'h4debf2; end 
           7'd39: begin sinePar <= 24'h471cfb; end 
           7'd40: begin sinePar <= 24'h40000f; end 
           7'd41: begin sinePar <= 24'h389cfb; end 
           7'd42: begin sinePar <= 24'h30fbd6; end 
           7'd43: begin sinePar <= 24'h292500; end 
           7'd44: begin sinePar <= 24'h21210e; end 
           7'd45: begin sinePar <= 24'h18f8cc; end 
           7'd46: begin sinePar <= 24'h10b52a; end 
           7'd47: begin sinePar <= 24'h085f36; end 
           7'd48: begin sinePar <= 24'h000016; end     // zero
	   
           7'd49: begin sinePar <= 24'hf7a0f5; end 
           7'd50: begin sinePar <= 24'hef4b02; end 
           7'd51: begin sinePar <= 24'he7075f; end 
           7'd52: begin sinePar <= 24'hdedf1c; end 
           7'd53: begin sinePar <= 24'hd6db29; end 
           7'd54: begin sinePar <= 24'hcf0452; end 
           7'd55: begin sinePar <= 24'hc7632c; end 
           7'd56: begin sinePar <= 24'hc00016; end 
           7'd57: begin sinePar <= 24'hb8e329; end 
           7'd58: begin sinePar <= 24'hb21431; end 
           7'd59: begin sinePar <= 24'hab9aa3; end 
           7'd60: begin sinePar <= 24'ha57d9a; end 
           7'd61: begin sinePar <= 24'h9fc3c9; end 
           7'd62: begin sinePar <= 24'h9a7378; end 
           7'd63: begin sinePar <= 24'h959278; end 
           7'd64: begin sinePar <= 24'h912623; end 
           7'd65: begin sinePar <= 24'h8d3354; end 
           7'd66: begin sinePar <= 24'h89be5d; end 
           7'd67: begin sinePar <= 24'h86cb09; end 
           7'd68: begin sinePar <= 24'h845c93; end 
           7'd69: begin sinePar <= 24'h8275a7; end 
           7'd70: begin sinePar <= 24'h81185a; end 
           7'd71: begin sinePar <= 24'h80462b; end 
           7'd72: begin sinePar <= 24'h800000; end // bottom
           7'd73: begin sinePar <= 24'h804627; end 
           7'd74: begin sinePar <= 24'h811851; end 
           7'd75: begin sinePar <= 24'h82759a; end 
           7'd76: begin sinePar <= 24'h845c82; end 
           7'd77: begin sinePar <= 24'h86caf3; end 
           7'd78: begin sinePar <= 24'h89be43; end 
           7'd79: begin sinePar <= 24'h8d3336; end 
           7'd80: begin sinePar <= 24'h912602; end 
           7'd81: begin sinePar <= 24'h959253; end 
           7'd82: begin sinePar <= 24'h9a734f; end 
           7'd83: begin sinePar <= 24'h9fc39d; end 
           7'd84: begin sinePar <= 24'ha57d6b; end 
           7'd85: begin sinePar <= 24'hab9a71; end 
           7'd86: begin sinePar <= 24'hb213fc; end 
           7'd87: begin sinePar <= 24'hb8e2f2; end 
           7'd88: begin sinePar <= 24'hbfffdd; end 
           7'd89: begin sinePar <= 24'hc762f0; end 
           7'd90: begin sinePar <= 24'hcf0414; end 
           7'd91: begin sinePar <= 24'hd6daea; end 
           7'd92: begin sinePar <= 24'hdededb; end 
           7'd93: begin sinePar <= 24'he7071d; end 
           7'd94: begin sinePar <= 24'hef4abf; end 
           7'd95: begin sinePar <= 24'hf7a0b2; end 
           7'd96: begin sinePar <= 24'hffffd3; end 
         endcase                  
      end                         
   end                            
endmodule                         
