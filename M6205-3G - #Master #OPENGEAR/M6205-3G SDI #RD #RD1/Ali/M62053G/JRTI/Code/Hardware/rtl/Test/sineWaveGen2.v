// 
// 
//   Verilog module to create a sine wave.
// 
// 
//   Written By: Thane Brown.
// 
//`define index 27
	      
module sineWaveGen2
  (
   input wire [7:0]   AESvolume ,
   input wire         mclk   ,
   output reg         sclk   ,
   output reg         lrclk  ,
   
   input wire         reset_n,     
   output reg         sineOut
   );
   
   reg [6:0] address;
   reg [6:0] laddress;
   reg [6:0] raddress;
   reg [5:0] lrcounter;
   reg [31:0] sinePar;
   //wire [31:0] AESvolume;

   always @(posedge mclk or negedge reset_n)begin 
	   if (reset_n == 1'b0) begin
		   sclk <= 1'b0;
	   end else begin
           sclk <= ~sclk;  
       end
   end

   always @(posedge sclk or negedge reset_n) begin
      if (reset_n == 0)begin       
         sineOut        <= 1'b0;
	 address[6:0]   <= 7'd00;
    	 laddress[6:0]  <= 7'd00;
    	 raddress[6:0]  <= 7'd00;
	 lrcounter[5:0] <= 6'h00;
    	 lrclk          <= 1'b0;
	 //AESvolume          <= 32'd23;  // 23 is full AESvolume 0db
	 
      end else begin
	 lrcounter[5:0] <= lrcounter[5:0] + 1;
	 //AESvolume          <= 32'd27;  // 27 is -24 db
	 
	 case (lrcounter)
	   7'd0:  begin 
	      sineOut <= sinePar[AESvolume]; 
	      //lrclk   <= 1'b0;
	   end    
	   7'd1:  begin 
	      sineOut <= sinePar[AESvolume-1]; 
	      //lrclk <= 1'b0;
	   end 
	   7'd2 : begin sineOut <= sinePar[AESvolume-2 ]; end 
	   7'd3 : begin sineOut <= sinePar[AESvolume-3 ]; end
	   7'd4 : begin sineOut <= sinePar[AESvolume-4 ]; end 
	   7'd5 : begin sineOut <= sinePar[AESvolume-5 ]; end 
	   7'd6 : begin sineOut <= sinePar[AESvolume-6 ]; end 
	   7'd7 : begin sineOut <= sinePar[AESvolume-7 ]; end 
	   7'd8 : begin sineOut <= sinePar[AESvolume-8 ]; end 
	   7'd9 : begin sineOut <= sinePar[AESvolume-9 ]; end 
	   7'd10: begin sineOut <= sinePar[AESvolume-10]; end
	   7'd11: begin sineOut <= sinePar[AESvolume-11]; end 
	   7'd12: begin sineOut <= sinePar[AESvolume-12]; end 
	   7'd13: begin sineOut <= sinePar[AESvolume-13]; end
	   7'd14: begin sineOut <= sinePar[AESvolume-14] ; end 
	   7'd15: begin sineOut <= sinePar[AESvolume-15] ; end 
	   7'd16: begin sineOut <= sinePar[AESvolume-16] ; end 
	   7'd17: begin sineOut <= sinePar[AESvolume-17] ; end 
	   7'd18: begin sineOut <= sinePar[AESvolume-18] ; end 
	   7'd19: begin sineOut <= sinePar[AESvolume-19] ; end 
	   7'd20: begin sineOut <= sinePar[AESvolume-20] ; end
	   7'd21: begin sineOut <= sinePar[AESvolume-21] ; end
	   7'd22: begin sineOut <= sinePar[AESvolume-22] ; end
	   7'd23: begin sineOut <= sinePar[AESvolume-23] ; end
	   7'd24: begin 		  
	      sineOut <= 1'b0; 
	      if (laddress[6:0] < 7'd95) begin
		 laddress[6:0] = laddress[6:0] + 1;
	      end else begin
		 laddress[6:0] <= 7'd00;
	      end
	      //address[6:0] <= raddress[6:0];
	   end
	   7'd25: begin sineOut <= 1'b0       ; end
	   7'd26: begin sineOut <= 1'b0       ; end
	   7'd27: begin sineOut <= 1'b0       ; end
	   7'd28: begin sineOut <= 1'b0       ; end
	   7'd29: begin sineOut <= 1'b0       ; end
	   7'd30: begin sineOut <= 1'b0       ; end
	   7'd31: begin 
	      sineOut <= 1'b0       ;
	      lrclk <= 1'b1;
	   end
	   7'd32: begin 
	      sineOut <= sinePar[AESvolume]; 
	      //lrclk <= 1'b1;
	   end 
	   7'd33: begin 
	      sineOut <= sinePar[AESvolume-1]; 
	      //lrclk <= 1'b1;
	   end
	   7'd34: begin sineOut <= sinePar[AESvolume-2 ]; end 
	   7'd35: begin sineOut <= sinePar[AESvolume-3 ]; end 
	   7'd36: begin sineOut <= sinePar[AESvolume-4 ]; end 
	   7'd37: begin sineOut <= sinePar[AESvolume-5 ]; end 
	   7'd38: begin sineOut <= sinePar[AESvolume-6 ]; end 
	   7'd39: begin sineOut <= sinePar[AESvolume-7 ]; end 
	   7'd40: begin sineOut <= sinePar[AESvolume-8 ]; end
	   7'd41: begin sineOut <= sinePar[AESvolume-9 ]; end
	   7'd42: begin sineOut <= sinePar[AESvolume-10]; end
	   7'd43: begin sineOut <= sinePar[AESvolume-11]; end
	   7'd44: begin sineOut <= sinePar[AESvolume-12]; end
	   7'd45: begin sineOut <= sinePar[AESvolume-13]; end
	   7'd46: begin sineOut <= sinePar[AESvolume-14] ; end
	   7'd47: begin sineOut <= sinePar[AESvolume-15] ; end
	   7'd48: begin sineOut <= sinePar[AESvolume-16] ; end
	   7'd49: begin sineOut <= sinePar[AESvolume-17] ; end
	   7'd50: begin sineOut <= sinePar[AESvolume-18] ; end
	   7'd51: begin sineOut <= sinePar[AESvolume-19] ; end	  
	   7'd52: begin sineOut <= sinePar[AESvolume-20] ; end 
	   7'd53: begin sineOut <= sinePar[AESvolume-21] ; end
	   7'd54: begin sineOut <= sinePar[AESvolume-22] ; end 
	   7'd55: begin sineOut <= sinePar[AESvolume-23] ; end 
	   7'd56: begin 		   
	      sineOut <= 1'b0;
	      if (raddress[6:0] < 7'd95) begin
		 raddress[6:0] = raddress[6:0] + 1;
	      end else begin
		 raddress[6:0] <= 7'd00;
	      end
	      address[6:0] <= laddress[6:0];
	   end 
	   7'd57: begin sineOut <= 1'b0       ; end 
	   7'd58: begin sineOut <= 1'b0       ; end 
	   7'd59: begin sineOut <= 1'b0       ; end 
	   7'd60: begin sineOut <= 1'b0       ; end
	   7'd61: begin sineOut <= 1'b0       ; end
	   7'd62: begin sineOut <= 1'b0       ; end
	   7'd63: begin 
	      sineOut <= 1'b0       ; 
	      lrclk <= 1'b0;
	   end
	 endcase // case(lrcounter)
      
	 
         case(address)             
         7'd0:  begin sinePar <= 32'h000;      end 
         7'd1:  begin sinePar <= 32'h0085f20;  end 
         7'd2:  begin sinePar <= 32'h0010b513; end 
         7'd3:  begin sinePar <= 32'h0018f8b6; end 
         7'd4:  begin sinePar <= 32'h002120f9; end 
         7'd5:  begin sinePar <= 32'h002924eb; end 
         7'd6:  begin sinePar <= 32'h0030fbc2; end 
         7'd7:  begin sinePar <= 32'h00389ce7; end 
         7'd8:  begin sinePar <= 32'h003ffffc; end 
         7'd9:  begin sinePar <= 32'h00471ce8; end 
         7'd10: begin sinePar <= 32'h004debe0; end 
         7'd11: begin sinePar <= 32'h0054656c; end 
         7'd12: begin sinePar <= 32'h005a8274; end 
         7'd13: begin sinePar <= 32'h00603c44; end 
         7'd14: begin sinePar <= 32'h00658c95; end 
         7'd15: begin sinePar <= 32'h006a6d94; end 
         7'd16: begin sinePar <= 32'h006ed9e7; end 
         7'd17: begin sinePar <= 32'h0072ccb5; end 
         7'd18: begin sinePar <= 32'h007641ab; end 
         7'd19: begin sinePar <= 32'h007934fe; end 
         7'd20: begin sinePar <= 32'h007ba371; end 
         7'd21: begin sinePar <= 32'h007d8a5c; end 
         7'd22: begin sinePar <= 32'h007ee7a8; end 
         7'd23: begin sinePar <= 32'h007fb9d5; end 
         7'd24: begin sinePar <= 32'h007fffff; end //top
         7'd25: begin sinePar <= 32'h007fb9d7; end 
         7'd26: begin sinePar <= 32'h007ee7ab; end 
         7'd27: begin sinePar <= 32'h007d8a60; end 
         7'd28: begin sinePar <= 32'h007ba377; end 
         7'd29: begin sinePar <= 32'h00793505; end 
         7'd30: begin sinePar <= 32'h007641b3; end 
         7'd31: begin sinePar <= 32'h0072ccbf; end 
         7'd32: begin sinePar <= 32'h006ed9f2; end 
         7'd33: begin sinePar <= 32'h006a6da0; end 
         7'd34: begin sinePar <= 32'h00658ca3; end 
         7'd35: begin sinePar <= 32'h00603c53; end 
         7'd36: begin sinePar <= 32'h005a8284; end 
         7'd37: begin sinePar <= 32'h0054657d; end 
         7'd38: begin sinePar <= 32'h004debf2; end 
         7'd39: begin sinePar <= 32'h00471cfb; end 
         7'd40: begin sinePar <= 32'h0040000f; end 
         7'd41: begin sinePar <= 32'h00389cfb; end 
         7'd42: begin sinePar <= 32'h0030fbd6; end 
         7'd43: begin sinePar <= 32'h00292500; end 
         7'd44: begin sinePar <= 32'h0021210e; end 
         7'd45: begin sinePar <= 32'h0018f8cc; end 
         7'd46: begin sinePar <= 32'h0010b52a; end 
         7'd47: begin sinePar <= 32'h0085f36; end 
         7'd48: begin sinePar <= 32'h0016; end     // zero
	   
         7'd49: begin sinePar <= 32'hfff7a0f5; end 
         7'd50: begin sinePar <= 32'hffef4b02; end 
         7'd51: begin sinePar <= 32'hffe7075f; end 
         7'd52: begin sinePar <= 32'hffdedf1c; end 
         7'd53: begin sinePar <= 32'hffd6db29; end 
         7'd54: begin sinePar <= 32'hffcf0452; end 
         7'd55: begin sinePar <= 32'hffc7632c; end 
         7'd56: begin sinePar <= 32'hffc00016; end 
         7'd57: begin sinePar <= 32'hffb8e329; end 
         7'd58: begin sinePar <= 32'hffb21431; end 
         7'd59: begin sinePar <= 32'hffab9aa3; end 
         7'd60: begin sinePar <= 32'hffa57d9a; end 
         7'd61: begin sinePar <= 32'hff9fc3c9; end 
         7'd62: begin sinePar <= 32'hff9a7378; end 
         7'd63: begin sinePar <= 32'hff959278; end 
         7'd64: begin sinePar <= 32'hff912623; end 
         7'd65: begin sinePar <= 32'hff8d3354; end 
         7'd66: begin sinePar <= 32'hff89be5d; end 
         7'd67: begin sinePar <= 32'hff86cb09; end 
         7'd68: begin sinePar <= 32'hff845c93; end 
         7'd69: begin sinePar <= 32'hff8275a7; end 
         7'd70: begin sinePar <= 32'hff81185a; end 
         7'd71: begin sinePar <= 32'hff80462b; end 
         7'd72: begin sinePar <= 32'hff800000; end // bottom
         7'd73: begin sinePar <= 32'hff804627; end 
         7'd74: begin sinePar <= 32'hff811851; end 
         7'd75: begin sinePar <= 32'hff82759a; end 
         7'd76: begin sinePar <= 32'hff845c82; end 
         7'd77: begin sinePar <= 32'hff86caf3; end 
         7'd78: begin sinePar <= 32'hff89be43; end 
         7'd79: begin sinePar <= 32'hff8d3336; end 
         7'd80: begin sinePar <= 32'hff912602; end 
         7'd81: begin sinePar <= 32'hff959253; end 
         7'd82: begin sinePar <= 32'hff9a734f; end 
         7'd83: begin sinePar <= 32'hff9fc39d; end 
         7'd84: begin sinePar <= 32'hffa57d6b; end 
         7'd85: begin sinePar <= 32'hffab9a71; end 
         7'd86: begin sinePar <= 32'hffb213fc; end 
         7'd87: begin sinePar <= 32'hffb8e2f2; end 
         7'd88: begin sinePar <= 32'hffbfffdd; end 
         7'd89: begin sinePar <= 32'hffc762f0; end 
         7'd90: begin sinePar <= 32'hffcf0414; end 
         7'd91: begin sinePar <= 32'hffd6daea; end 
         7'd92: begin sinePar <= 32'hffdededb; end 
         7'd93: begin sinePar <= 32'hffe7071d; end 
         7'd94: begin sinePar <= 32'hffef4abf; end 
         7'd95: begin sinePar <= 32'hfff7a0b2; end 
         7'd96: begin sinePar <= 32'hffffffd3; end 
         endcase                  
      end                         
   end                            
endmodule                         
