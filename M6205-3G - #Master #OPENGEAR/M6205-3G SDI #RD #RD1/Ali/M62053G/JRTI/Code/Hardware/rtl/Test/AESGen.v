// 
// 
//   Verilog module to create a sine wave.
// 
// 
//   Written By: Thane Brown.
// 
//`define index 27
	      
module AESGen
  (
   input wire         mclk   ,
   input wire         reset_n,
   input wire [7:0]   AESvolume ,
 
   output reg         AESOut
   );
   
   wire [7:0]  frameCount;
   reg  [7:0]  frameCountCopy;
   wire [5:0]  bitCount;
   wire [6:0]  AESCount;
   wire [32:0] sinePar;
   wire        sclk;
   wire        bit2send;
   wire        lastBitSent;
   wire [5:0]  onesSent;      
   wire        preambleY;
   wire        invertPreamble;
   wire        Vbit;
   wire        Ubit;
   //wire       p; //onesSent[0]
   reg  [191:0] Cbit;
   wire [7:0] 	crcc;
   
 // always @(posedge mclk ) begin   // bi phase encoding
 //    sclk <= ~sclk;
//  end
   
 always @(posedge mclk or negedge reset_n) begin   // bi phase encoding
      if (reset_n == 0)begin       
         AESOut         <= 1'b0;
	 AESCount[6:0]  <= 7'h00;
	 sclk           <= 1'b0; 
	 invertPreamble <= 1'b0;   
      end else begin
	 sclk <= ~sclk;
	 AESCount[6:0] <= AESCount[6:0] + 1;
	 case (AESCount[6:0])

	   // First preamble it will be X ot Z. Z if 1st frame
	   // invert based on last ASEOut
	   7'h00: begin
	      if (bit2send == 1'b1) begin
		 AESOut <= 1'b0; 
	      end else begin
		 if( AESOut == 1'b1) begin
		    AESOut <= 1'b1; 
		 end else begin
		    AESOut <= 1'b0; 
		 end
	      end
	   end // case: 7'h00
	   7'h01: begin 
	      if (AESOut == 1'b0) begin  // send non-inverted preamble bit 0
		 AESOut <= 1'b1; 
		 invertPreamble <= 1'b0;
	      end else begin
		 AESOut <= 1'b0; 
		 invertPreamble <= 1'b1;
	      end 
	   end	      
	   7'h02: begin 
	      if (invertPreamble == 1'b0) begin // send non-inverted preamble bit 1
		 AESOut <= 1'b1; 
	      end else begin 
		 AESOut         <= 1'b0;
	      end
	   end	
	   7'h03: begin 
	      if (invertPreamble == 1'b0) begin // send non-inverted preamble bit 2
		 AESOut <= 1'b1; 
	      end else begin 
		 AESOut         <= 1'b0;
	      end
	   end	
	   7'h04: begin 
	      if (invertPreamble == 1'b0) begin // send non-inverted preamble bit 3 
		 AESOut <= 1'b0; 
	      end else begin 
		 AESOut <= 1'b1;
	      end
	   end	
	   7'h05: begin
	      if (frameCount == 8'h00) begin      //send Z bit_4	 
		 if (invertPreamble == 1'b0)begin // send non-inverted
		    AESOut <= 1'b1;
		 end else begin                   // send inverted
		    AESOut <= 1'b0;
		 end
	      end else begin                      //send x bit_4
		 if (invertPreamble == 1'b0) begin // send non-inverted
		    AESOut <= 1'b0; 
		 end else begin                   // send inverted
		    AESOut         <= 1'b1;
		 end
	      end	
	   end
	   7'h06: begin                            // send non-inverted preamble bit 5
	      if (invertPreamble == 1'b0) begin
		 AESOut <= 1'b0; 
	      end else begin 
		 AESOut         <= 1'b1;
	      end
	   end	
	   7'h07: begin
	      if (frameCount == 8'h00) begin  //send  Z bit_6
		 if (invertPreamble == 1'b0) begin
		    AESOut <= 1'b0;
		 end else begin
		    AESOut <= 1'b1;
		 end
	      end else begin
		 if (invertPreamble == 1'b0)begin //send  x bit_6
		    AESOut <= 1'b1; 
		 end else begin 
		    AESOut  <= 1'b0;
		 end
	      end	
	   end
	   7'h08: begin
	      if (frameCount == 8'h00) begin  //send Z bit_7
		 if (invertPreamble == 1'b0) begin
		    AESOut <= 1'b0;
		 end else begin
		    AESOut <= 1'b1;
		 end 
	      end else begin
		 if (invertPreamble == 1'b0)begin
		    AESOut <= 1'b1; 
		 end else begin 
		    AESOut         <= 1'b0;
		 end
	      end	
	   end
	   
	   // Send Y preamble
	   7'h41: begin 
	      if (AESOut == 1'b0)begin
		 AESOut         <= 1'b0;
		 invertPreamble <= 1'b1;
	      end else begin 
		 AESOut         <= 1'b0;
		 invertPreamble <= 1'b1;
	      end
	   end	      
	   7'h42: begin 
	      if (invertPreamble == 1'b0) begin
		 AESOut <= 1'b1; 
	      end else begin
		 AESOut <= 1'b0;
	      end
	   end
	   7'h43: begin 
	      if (invertPreamble == 1'b0) begin	      
		 AESOut <= 1'b1; 
	      end else begin
		 AESOut <= 1'b0;
	      end
	   end  
	   7'h44: begin 
	      if (invertPreamble == 1'b0) begin	      
		 AESOut <= 1'b0; 
	      end else begin
		 AESOut <= 1'b1;
	      end
	   end  
	   7'h45: begin
	      if (invertPreamble == 1'b0) begin	      	      
		 AESOut <= 1'b0; 
	      end else begin
		 AESOut <= 1'b1;
	      end
	   end  
	   7'h46: begin 
	      if (invertPreamble == 1'b0) begin	      	      
		 AESOut <= 1'b1; 
	      end else begin
		 AESOut <= 1'b0;
	      end
	   end  
	   7'h47: begin 
	      if (invertPreamble == 1'b0) begin	      	      
		 AESOut <= 1'b0; 
	      end else begin
		 AESOut <= 1'b1;
	      end
	   end  
	   7'h48: begin	
	      if (invertPreamble == 1'b0) begin	      	      
		 AESOut <= 1'b0; 
	      end else begin
		 AESOut <= 1'b1;
	      end
	   end  

	   default: begin
	      
	      case ({lastBitSent, bit2send, sclk})   // bi phase encoding
		3'b000: begin 
		   if (AESOut == 1'b0) begin
		      AESOut <= 1'b1;
		   end else begin
		      AESOut <= 1'b0; 
		   end
		end
		
		3'b001: begin
		   if (AESOut == 1'b0) begin
		      AESOut <= 1'b0;
		   end else begin
		      AESOut <= 1'b1; 
		   end
		end
		
		3'b010: begin AESOut <= 1'b1; end
		3'b011: begin AESOut <= 1'b0; end
		
		3'b100: begin AESOut <= 1'b1; end
		3'b101: begin AESOut <= 1'b1; end
		
		3'b110: begin AESOut <= 1'b1; end
		3'b111: begin AESOut <= 1'b0; end
	      endcase 
	   end // case: default
	 endcase // case(ASECount[7:0])
      end // else: !if(reset_n == 0)
 end // always @ (posedge mclk )  
   
   always @(posedge sclk or negedge reset_n) begin
      if (reset_n == 0)begin       
         bit2send         <= 1'b0;
	 frameCount[7:0]  <= 8'h00;
	 bitCount[5:0]    <= 6'h00;
	 Vbit             <= 1'b0;
	 Ubit             <= 1'b0;
	 Cbit[7:0]        <= 8'b01000001; // byte 0
	 Cbit[15:8]       <= 8'b00010001; // byte 1
	 Cbit[23:16]      <= 8'b00101001; // byte 2
	 Cbit[31:24]      <= 8'b00000000; // byte 3
	 Cbit[39:32]      <= 8'b00000000; // byte 4
	 Cbit[47:40]      <= 8'b00000000; // byte 5
	 Cbit[55:48]      <= 8'b00000000; // byte 6
	 Cbit[63:56]      <= 8'b00000000; // byte 7	 
	 Cbit[71:64]      <= 8'b00000000; // byte 8
	 Cbit[79:72]      <= 8'b00000000; // byte 9
	 Cbit[87:80]      <= 8'b00000000; // byte 10
	 Cbit[95:88]      <= 8'b00000000; // byte 11
	 Cbit[103:96]     <= 8'b00000000; // byte 12
	 Cbit[111:104]    <= 8'b00000000; // byte 13 
	 Cbit[119:112]    <= 8'b00000000; // byte 14
	 Cbit[127:120]    <= 8'b00000000; // byte 15
	 Cbit[135:128]    <= 8'b00000000; // byte 16
	 Cbit[143:136]    <= 8'b00000000; // byte 17	 
	 Cbit[151:144]    <= 8'b00000000; // byte 18
	 Cbit[159:152]    <= 8'b00000000; // byte 19
	 Cbit[167:160]    <= 8'b00000000; // byte 20
	 Cbit[175:168]    <= 8'b00000000; // byte 21
	 Cbit[183:176]    <= 8'b00000000; // byte 22
	 //Cbit[191:184]       <= 8'b00000000; // byte 23 
	 //p                <= 1'b0;
	 onesSent         <= 5'h00;
      end else begin
	 bitCount[5:0] <= bitCount[5:0] + 1;
	 lastBitSent <= bit2send;
	 case (bitCount)
	   6'd00: begin bit2send <= 1'b0; end
	   6'd01: begin bit2send <= 1'b0; end
	   6'd02: begin 
	      if (frameCount[7:0] == 8'h00) begin  // frame 0 so send Z instead of X
		 bit2send <= 1'b0; 
	      end else begin 
	      	 bit2send <= 1'b0;            // not frame 0 then send X
	      end
	   end	   
	   6'd03: begin 
	      if (frameCount[7:0] == 8'h00) begin  // frame 0 so send Z instead of X
		 bit2send <= 1'b0; 
	      end else begin 
	      	 bit2send <= 1'b0;            // not frame 0 then send X
	      end
	   end
	   6'd04:  begin 
	      bit2send <= sinePar[AESvolume]  ; 
	      if (sinePar[AESvolume] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd05:  begin bit2send <= sinePar[AESvolume-1]; 
	      if (sinePar[AESvolume-1] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd06:  begin 
	      bit2send <= sinePar[AESvolume-2]; 
	      if (sinePar[AESvolume-2] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd07:  begin 
	      bit2send <= sinePar[AESvolume-3]; 
	      if (sinePar[AESvolume-3] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd08:  begin 
	      bit2send <= sinePar[AESvolume-4]; 
	      if (sinePar[AESvolume-4] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd09:  begin 
	      bit2send <= sinePar[AESvolume-5]; 
	      if (sinePar[AESvolume-5] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd10: begin 
	      bit2send <= sinePar[AESvolume-6]; 
	      if (sinePar[AESvolume-6] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd11: begin 
	      bit2send <= sinePar[AESvolume-7]; 
	      if (sinePar[AESvolume-7] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd12: begin 
	      bit2send <= sinePar[AESvolume-8]; 
	      if (sinePar[AESvolume-8] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd13: begin 
	      bit2send <= sinePar[AESvolume-9]; 
	      if (sinePar[AESvolume-9] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd14: begin 
	      bit2send <= sinePar[AESvolume-10]; 
	      if (sinePar[AESvolume-10] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd15: begin 
	      bit2send <= sinePar[AESvolume-11]; 
	      if (sinePar[AESvolume-11] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd16: begin 
	      bit2send <= sinePar[AESvolume-12]; 
	      if (sinePar[AESvolume-12] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd17: begin 
	      bit2send <= sinePar[AESvolume-13]; 
	      if (sinePar[AESvolume-13] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd18: begin 
	      bit2send <= sinePar[AESvolume-14]; 
	      if (sinePar[AESvolume-14] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd19: begin 
	      bit2send <= sinePar[AESvolume-15]; 
	      if (sinePar[AESvolume-15] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd20: begin 
	      bit2send <= sinePar[AESvolume-16]; 
	      if (sinePar[AESvolume-16] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd21: begin 
	      bit2send <= sinePar[AESvolume-17]; 
	      if (sinePar[AESvolume-17] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd22: begin 
	      bit2send <= sinePar[AESvolume-18]; 
	      if (sinePar[AESvolume-18] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd23: begin 
	      bit2send <= sinePar[AESvolume-19]; 
	      if (sinePar[AESvolume-19] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd24: begin 
	      bit2send <= sinePar[AESvolume-20]; 
	      if (sinePar[AESvolume-20] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd25: begin 
	      bit2send <= sinePar[AESvolume-21]; 
	      if (sinePar[AESvolume-21] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd26: begin 
	      bit2send <= sinePar[AESvolume-22]; 
	      if (sinePar[AESvolume-22] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd27: begin 
	      bit2send <= sinePar[AESvolume-23]; 
	      if (sinePar[AESvolume-23] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	   
	   6'd28: begin bit2send <= 1'b0;             end // Validity is always 0 
	   6'd29: begin bit2send <= 1'b1;             end // user bit is 1 for now
	   6'd30: begin bit2send <= Cbit[(frameCountCopy[7:0])]; end // 
	   6'd31: begin 
	      bit2send <= ~onesSent[0];     
	      onesSent[5:0] <= 6'h00;
	   end //parity
	   
	   6'd32: begin bit2send <= 1'b0; end // start of channel 2
	   6'd33: begin bit2send <= 1'b1; end
	   6'd34: begin 
	      bit2send  <= 1'b0;
	      preambleY <= 1'b1;
	   end	   
	   6'd35: begin 
	      bit2send  <= 1'b0; 
	      preambleY <= 1'b0;
	   end
	   6'd36:  begin 
	      bit2send <= sinePar[AESvolume]  ; 
	      if (sinePar[AESvolume] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd37:  begin bit2send <= sinePar[AESvolume-1]; 
	      if (sinePar[AESvolume-1] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd38:  begin 
	      bit2send <= sinePar[AESvolume-2]; 
	      if (sinePar[AESvolume-2] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd39:  begin 
	      bit2send <= sinePar[AESvolume-3]; 
	      if (sinePar[AESvolume-3] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd30:  begin 
	      bit2send <= sinePar[AESvolume-4]; 
	      if (sinePar[AESvolume-4] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd41:  begin 
	      bit2send <= sinePar[AESvolume-5]; 
	      if (sinePar[AESvolume-5] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd42: begin 
	      bit2send <= sinePar[AESvolume-6]; 
	      if (sinePar[AESvolume-6] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd43: begin 
	      bit2send <= sinePar[AESvolume-7]; 
	      if (sinePar[AESvolume-7] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd44: begin 
	      bit2send <= sinePar[AESvolume-8]; 
	      if (sinePar[AESvolume-8] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd45: begin 
	      bit2send <= sinePar[AESvolume-9]; 
	      if (sinePar[AESvolume-9] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd46: begin 
	      bit2send <= sinePar[AESvolume-10]; 
	      if (sinePar[AESvolume-10] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd47: begin 
	      bit2send <= sinePar[AESvolume-11]; 
	      if (sinePar[AESvolume-11] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd48: begin 
	      bit2send <= sinePar[AESvolume-12]; 
	      if (sinePar[AESvolume-12] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd49: begin 
	      bit2send <= sinePar[AESvolume-13]; 
	      if (sinePar[AESvolume-13] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd50: begin 
	      bit2send <= sinePar[AESvolume-14]; 
	      if (sinePar[AESvolume-14] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd51: begin 
	      bit2send <= sinePar[AESvolume-15]; 
	      if (sinePar[AESvolume-15] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd52: begin 
	      bit2send <= sinePar[AESvolume-16]; 
	      if (sinePar[AESvolume-16] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd53: begin 
	      bit2send <= sinePar[AESvolume-17]; 
	      if (sinePar[AESvolume-17] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd54: begin 
	      bit2send <= sinePar[AESvolume-18]; 
	      if (sinePar[AESvolume-18] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd55: begin 
	      bit2send <= sinePar[AESvolume-19]; 
	      if (sinePar[AESvolume-19] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end
	   6'd56: begin 
	      bit2send <= sinePar[AESvolume-20]; 
	      if (sinePar[AESvolume-20] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd57: begin 
	      bit2send <= sinePar[AESvolume-21]; 
	      if (sinePar[AESvolume-21] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd58: begin 
	      bit2send <= sinePar[AESvolume-22]; 
	      if (sinePar[AESvolume-22] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	     
	   6'd59: begin 
	      bit2send <= sinePar[AESvolume-23]; 
	      if (sinePar[AESvolume-23] == 1'b1) begin onesSent[5:0] <= onesSent[5:0] + 1'b1; end
	   end	   
	   6'd60: begin bit2send <= 1'b0; end         // Validity is always 0
	   6'd61: begin bit2send <= 1'b1; end         // user bit is 1 for now
	   6'd62: begin bit2send <= Cbit[(frameCountCopy[7:0])]; end         // 
	   6'd63: begin 
	      bit2send <= ~onesSent[0];  //parity
	      onesSent <= 6'h00;
	      
	      if (frameCount[7:0] <= 8'd191) begin
		 frameCountCopy[7:0] <= frameCount[7:0];
		 frameCount[7:0] <= frameCount[7:0] +1;
	      end else begin
		 frameCount[7:0] <= 8'd000;
		 frameCountCopy[7:0] <=  7'd000;

	      end
	   end
	   
	 endcase // case(bitcount)
	 
	 if (frameCount[7:0] <= 8'd183)begin
	    crcc[0] <= Cbit[(frameCountCopy[7:0])] ^ crcc[7];
	    crcc[1] <= crcc[0];
  	    crcc[2] <= Cbit[(frameCountCopy[7:0])] ^ crcc[1];
   	    crcc[3] <= Cbit[(frameCountCopy[7:0])] ^ crcc[2];
   	    crcc[4] <= Cbit[(frameCountCopy[7:0])] ^ crcc[3];
	    crcc[5] <= crcc[4];
	    crcc[6] <= crcc[5];
	    crcc[7] <= crcc[6];
	 end else begin
	    if (frameCount[7:0] >= 8'd191)begin
	       crcc[7:0]  <= 8'h00;
	    end 
	 end // else: !if(frameCount[7:0] <= 7'd183)
      	 
         case(frameCount[7:0])             
           8'd0:  begin sinePar <= 32'h0       ; end 
           8'd1:  begin sinePar <= 32'h85f21   ; end 
           8'd2:  begin sinePar <= 32'h10b514  ; end 
           8'd3:  begin sinePar <= 32'h18f8b8  ; end 
           8'd4:  begin sinePar <= 32'h2120fb  ; end 
           8'd5:  begin sinePar <= 32'h2924ed  ; end 
           8'd6:  begin sinePar <= 32'h30fbc4  ; end 
           8'd7:  begin sinePar <= 32'h389cea  ; end 
           8'd8:  begin sinePar <= 32'h3fffff  ; end 
           8'd9:  begin sinePar <= 32'h471cec  ; end 
           8'd10: begin sinePar <= 32'h4debe4  ; end 
           8'd11: begin sinePar <= 32'h546570  ; end 
           8'd12: begin sinePar <= 32'h5a8278  ; end 
           8'd13: begin sinePar <= 32'h603c48  ; end 
           8'd14: begin sinePar <= 32'h658c99  ; end 
           8'd15: begin sinePar <= 32'h6a6d97  ; end 
           8'd16: begin sinePar <= 32'h6ed9ea  ; end 
           8'd17: begin sinePar <= 32'h72ccb9  ; end 
           8'd18: begin sinePar <= 32'h7641ae  ; end 
           8'd19: begin sinePar <= 32'h793500  ; end 
           8'd20: begin sinePar <= 32'h7ba374  ; end 
           8'd21: begin sinePar <= 32'h7d8a5e  ; end 
           8'd22: begin sinePar <= 32'h7ee7a9  ; end 
           8'd23: begin sinePar <= 32'h7fb9d6  ; end 
           8'd24: begin sinePar <= 32'h7fffff  ; end //top
           8'd25: begin sinePar <= 32'h7fb9d6  ; end 
           8'd26: begin sinePar <= 32'h7ee7a9  ; end 
           8'd27: begin sinePar <= 32'h7d8a5e  ; end 
           8'd28: begin sinePar <= 32'h7ba374  ; end 
           8'd29: begin sinePar <= 32'h793500  ; end 
           8'd30: begin sinePar <= 32'h7641ae  ; end 
           8'd31: begin sinePar <= 32'h72ccb9  ; end 
           8'd32: begin sinePar <= 32'h6ed9ea  ; end 
           8'd33: begin sinePar <= 32'h6a6d97  ; end 
           8'd34: begin sinePar <= 32'h658c99  ; end 
           8'd35: begin sinePar <= 32'h603c48  ; end 
           8'd36: begin sinePar <= 32'h5a8278  ; end 
           8'd37: begin sinePar <= 32'h546570  ; end 
           8'd38: begin sinePar <= 32'h4debe4  ; end 
           8'd39: begin sinePar <= 32'h471cec  ; end 
           8'd40: begin sinePar <= 32'h3fffff  ; end 
           8'd41: begin sinePar <= 32'h389cea  ; end 
           8'd42: begin sinePar <= 32'h30fbc4  ; end 
           8'd43: begin sinePar <= 32'h2924ed  ; end 
           8'd44: begin sinePar <= 32'h2120fb  ; end 
           8'd45: begin sinePar <= 32'h18f8b8  ; end 
           8'd46: begin sinePar <= 32'h10b514  ; end 
           8'd47: begin sinePar <= 32'h85f21   ; end 
           8'd48: begin sinePar <= 32'h0       ; end  // zero
           8'd49: begin sinePar <= 32'hfff7a0df; end 
           8'd50: begin sinePar <= 32'hffef4aec; end 
           8'd51: begin sinePar <= 32'hffe70748; end 
           8'd52: begin sinePar <= 32'hffdedf05; end 
           8'd53: begin sinePar <= 32'hffd6db13; end 
           8'd54: begin sinePar <= 32'hffcf043c; end 
           8'd55: begin sinePar <= 32'hffc76316; end 
           8'd56: begin sinePar <= 32'hffc00001; end 
           8'd57: begin sinePar <= 32'hffb8e314; end 
           8'd58: begin sinePar <= 32'hffb2141c; end 
           8'd59: begin sinePar <= 32'hffab9a90; end 
           8'd60: begin sinePar <= 32'hffa57d88; end 
           8'd61: begin sinePar <= 32'hff9fc3b8; end 
           8'd62: begin sinePar <= 32'hff9a7367; end 
           8'd63: begin sinePar <= 32'hff959269; end 
           8'd64: begin sinePar <= 32'hff912616; end 
           8'd65: begin sinePar <= 32'hff8d3347; end 
           8'd66: begin sinePar <= 32'hff89be52; end 
           8'd67: begin sinePar <= 32'hff86cb00; end 
           8'd68: begin sinePar <= 32'hff845c8c; end 
           8'd69: begin sinePar <= 32'hff8275a2; end 
           8'd70: begin sinePar <= 32'hff811857; end 
           8'd71: begin sinePar <= 32'hff80462a; end 
           8'd72: begin sinePar <= 32'hff800001; end // bottom
           8'd73: begin sinePar <= 32'hff80462a; end 
           8'd74: begin sinePar <= 32'hff811857; end 
           8'd75: begin sinePar <= 32'hff8275a2; end 
           8'd76: begin sinePar <= 32'hff845c8c; end 
           8'd77: begin sinePar <= 32'hff86cb00; end 
           8'd78: begin sinePar <= 32'hff89be52; end 
           8'd79: begin sinePar <= 32'hff8d3347; end 
           8'd80: begin sinePar <= 32'hff912616; end 
           8'd81: begin sinePar <= 32'hff959269; end 
           8'd82: begin sinePar <= 32'hff9a7367; end 
           8'd83: begin sinePar <= 32'hff9fc3b8; end 
           8'd84: begin sinePar <= 32'hffa57d88; end 
           8'd85: begin sinePar <= 32'hffab9a90; end 
           8'd86: begin sinePar <= 32'hffb2141c; end 
           8'd87: begin sinePar <= 32'hffb8e314; end 
           8'd88: begin sinePar <= 32'hffc00001; end 
           8'd89: begin sinePar <= 32'hffc76316; end 
           8'd90: begin sinePar <= 32'hffcf043c; end 
           8'd91: begin sinePar <= 32'hffd6db13; end 
           8'd92: begin sinePar <= 32'hffdedf05; end 
           8'd93: begin sinePar <= 32'hffe70748; end 
           8'd94: begin sinePar <= 32'hffef4aec; end 
           8'd95: begin sinePar <= 32'hfff7a0df; end 
	   
	   8'd96 : begin sinePar <= 32'h0       ; end 
           8'd97 : begin sinePar <= 32'h85f21   ; end 
           8'd98 : begin sinePar <= 32'h10b514  ; end 
           8'd99 : begin sinePar <= 32'h18f8b8  ; end 
           8'd100: begin sinePar <= 32'h2120fb  ; end 
           8'd101: begin sinePar <= 32'h2924ed  ; end 
           8'd102: begin sinePar <= 32'h30fbc4  ; end 
           8'd103: begin sinePar <= 32'h389cea  ; end 
           8'd104: begin sinePar <= 32'h3fffff  ; end 
           8'd105: begin sinePar <= 32'h471cec  ; end 
           8'd106: begin sinePar <= 32'h4debe4  ; end 
           8'd107: begin sinePar <= 32'h546570  ; end 
           8'd108: begin sinePar <= 32'h5a8278  ; end 
           8'd109: begin sinePar <= 32'h603c48  ; end 
           8'd110: begin sinePar <= 32'h658c99  ; end 
           8'd111: begin sinePar <= 32'h6a6d97  ; end 
           8'd112: begin sinePar <= 32'h6ed9ea  ; end 
           8'd113: begin sinePar <= 32'h72ccb9  ; end 
           8'd114: begin sinePar <= 32'h7641ae  ; end 
           8'd115: begin sinePar <= 32'h793500  ; end 
           8'd116: begin sinePar <= 32'h7ba374  ; end 
           8'd117: begin sinePar <= 32'h7d8a5e  ; end 
           8'd118: begin sinePar <= 32'h7ee7a9  ; end 
           8'd119: begin sinePar <= 32'h7fb9d6  ; end 
           8'd120: begin sinePar <= 32'h7fffff  ; end //top
           8'd121: begin sinePar <= 32'h7fb9d6  ; end 
           8'd122: begin sinePar <= 32'h7ee7a9  ; end 
           8'd123: begin sinePar <= 32'h7d8a5e  ; end 
           8'd124: begin sinePar <= 32'h7ba374  ; end 
           8'd125: begin sinePar <= 32'h793500  ; end 
           8'd126: begin sinePar <= 32'h7641ae  ; end 
           8'd127: begin sinePar <= 32'h72ccb9  ; end 
           8'd128: begin sinePar <= 32'h6ed9ea  ; end 
           8'd129: begin sinePar <= 32'h6a6d97  ; end 
           8'd130: begin sinePar <= 32'h658c99  ; end 
           8'd131: begin sinePar <= 32'h603c48  ; end 
           8'd132: begin sinePar <= 32'h5a8278  ; end 
           8'd133: begin sinePar <= 32'h546570  ; end 
           8'd134: begin sinePar <= 32'h4debe4  ; end 
           8'd135: begin sinePar <= 32'h471cec  ; end 
           8'd136: begin sinePar <= 32'h3fffff  ; end 
           8'd137: begin sinePar <= 32'h389cea  ; end 
           8'd138: begin sinePar <= 32'h30fbc4  ; end 
           8'd139: begin sinePar <= 32'h2924ed  ; end 
           8'd140: begin sinePar <= 32'h2120fb  ; end 
           8'd141: begin sinePar <= 32'h18f8b8  ; end 
           8'd142: begin sinePar <= 32'h10b514  ; end 
           8'd143: begin sinePar <= 32'h85f21   ; end 
           8'd144: begin sinePar <= 32'h0       ; end  // zero
           8'd145: begin sinePar <= 32'hfff7a0df; end 
           8'd146: begin sinePar <= 32'hffef4aec; end 
           8'd147: begin sinePar <= 32'hffe70748; end 
           8'd148: begin sinePar <= 32'hffdedf05; end 
           8'd149: begin sinePar <= 32'hffd6db13; end 
           8'd150: begin sinePar <= 32'hffcf043c; end 
           8'd151: begin sinePar <= 32'hffc76316; end 
           8'd152: begin sinePar <= 32'hffc00001; end 
           8'd153: begin sinePar <= 32'hffb8e314; end 
           8'd154: begin sinePar <= 32'hffb2141c; end 
           8'd155: begin sinePar <= 32'hffab9a90; end 
           8'd156: begin sinePar <= 32'hffa57d88; end 
           8'd157: begin sinePar <= 32'hff9fc3b8; end 
           8'd158: begin sinePar <= 32'hff9a7367; end 
           8'd159: begin sinePar <= 32'hff959269; end 
           8'd160: begin sinePar <= 32'hff912616; end 
           8'd161: begin sinePar <= 32'hff8d3347; end 
           8'd162: begin sinePar <= 32'hff89be52; end 
           8'd163: begin sinePar <= 32'hff86cb00; end 
           8'd164: begin sinePar <= 32'hff845c8c; end 
           8'd165: begin sinePar <= 32'hff8275a2; end 
           8'd166: begin sinePar <= 32'hff811857; end 
           8'd167: begin sinePar <= 32'hff80462a; end 
           8'd168: begin sinePar <= 32'hff800001; end // bottom
           8'd169: begin sinePar <= 32'hff80462a; end 
           8'd170: begin sinePar <= 32'hff811857; end 
           8'd171: begin sinePar <= 32'hff8275a2; end 
           8'd172: begin sinePar <= 32'hff845c8c; end 
           8'd173: begin sinePar <= 32'hff86cb00; end 
           8'd174: begin sinePar <= 32'hff89be52; end 
           8'd175: begin sinePar <= 32'hff8d3347; end 
           8'd176: begin sinePar <= 32'hff912616; end 
           8'd177: begin sinePar <= 32'hff959269; end 
           8'd178: begin sinePar <= 32'hff9a7367; end 
           8'd179: begin sinePar <= 32'hff9fc3b8; end 
           8'd180: begin sinePar <= 32'hffa57d88; end 
           8'd181: begin sinePar <= 32'hffab9a90; end 
           8'd182: begin sinePar <= 32'hffb2141c; end 
           8'd183: begin sinePar <= 32'hffb8e314; end 
           8'd184: begin sinePar <= 32'hffc00001; end 
           8'd185: begin sinePar <= 32'hffc76316; end 
           8'd186: begin sinePar <= 32'hffcf043c; end 
           8'd187: begin sinePar <= 32'hffd6db13; end 
           8'd188: begin sinePar <= 32'hffdedf05; end 
           8'd189: begin sinePar <= 32'hffe70748; end 
           8'd190: begin sinePar <= 32'hffef4aec; end 
           8'd191: begin sinePar <= 32'hfff7a0df; end 
	   	 
         endcase                  
      end                        
   end                         
endmodule                         
		 
		 