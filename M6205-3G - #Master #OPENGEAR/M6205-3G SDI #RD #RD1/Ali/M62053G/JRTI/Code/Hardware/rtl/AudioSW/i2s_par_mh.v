//
//
//     convert I2s to 24 bit parallel audio
//      
//     Written by: Thane Brown
//     Date      : Nov 9 2010
//

module i2s_par
  (   
      input wire reset_n,
      
      input wire i2s_sclk,
      input wire i2s_lrclk,
      input wire i2s_data,
      
      output reg [23:0] parallelAudioRout,
      output reg [23:0] parallelAudioLout,
      output reg        i2s_lrclk_mh2
      
      );
   
   wire        lastLRclk;
   wire [4:0]  counterR;
   wire [4:0]  counterL;
   reg [23:0]  parallelAudioR;
   reg [23:0]  parallelAudioL;

   reg         i2s_lrclk_mh1;
//   reg         i2s_lrclk_mh2;
   reg         i2s_data_mh1;
   reg         i2s_data_mh2;
   
   
   always @(negedge i2s_sclk or negedge reset_n) begin // i2s standard neg edge i2s clk 
      if (reset_n == 0) begin             
	 parallelAudioR[23:0] <= 24'h000000;
	 parallelAudioL[23:0] <= 24'h000000;
	 counterR[4:0]        <=  5'h00;
	 counterL[4:0]        <=  5'h00;
      end else begin
	 i2s_lrclk_mh1  <= i2s_lrclk;
	 i2s_lrclk_mh2  <= i2s_lrclk_mh1;
	 i2s_data_mh1   <= i2s_data;
	 i2s_data_mh2   <= i2s_data_mh1;
	 
	 if ((i2s_lrclk_mh2 == 1'b0 ) && (i2s_lrclk_mh1 == 1'b1))begin //left
	    counterL[4:0] <= 5'h00;
	    parallelAudioLout[23:0] <= parallelAudioL[23:0] ;
	 end else begin
	    if  (i2s_lrclk_mh2 == 1'b1)begin 
	       counterL[4:0] <= counterL[4:0] + 1'b1;
	    end else begin
	      counterL[4:0] <=  5'h00; 
	    end	    
	    //parallelAudioL[counterL] <= i2s_data;
	 end
	 if ((i2s_lrclk_mh1 == 1'b1 ) && (i2s_lrclk_mh2 == 1'b0))begin // right
	    counterR[4:0] <= 5'h00;
	    parallelAudioRout[23:0] <= parallelAudioR[23:0] ;
	 end else begin
	    if  (i2s_lrclk_mh2 == 1'b0)begin 
	       counterR[4:0] <= counterR[4:0] + 1'b1;
	    end else begin
	       counterR[4:0] <=  5'h00; 
	    end	
	       
	    //parallelAudioR[counterR] <= i2s_data;
	 end
	 case (counterL[4:0])
	   5'b00000: begin parallelAudioL[23] <= i2s_data_mh2; end
	   5'b00001: begin parallelAudioL[22] <= i2s_data_mh2; end
	   5'b00010: begin parallelAudioL[21] <= i2s_data_mh2; end
	   5'b00011: begin parallelAudioL[20] <= i2s_data_mh2; end
	   5'b00100: begin parallelAudioL[19] <= i2s_data_mh2; end
	   5'b00101: begin parallelAudioL[18] <= i2s_data_mh2; end
	   5'b00110: begin parallelAudioL[17] <= i2s_data_mh2; end 
	   5'b00111: begin parallelAudioL[16] <= i2s_data_mh2; end
	   		         	             
	   5'b01000: begin parallelAudioL[15] <= i2s_data_mh2; end
	   5'b01001: begin parallelAudioL[14] <= i2s_data_mh2; end 
	   5'b01010: begin parallelAudioL[13] <= i2s_data_mh2; end
	   5'b01011: begin parallelAudioL[12] <= i2s_data_mh2; end
	   5'b01100: begin parallelAudioL[11] <= i2s_data_mh2; end	   
	   5'b01101: begin parallelAudioL[10] <= i2s_data_mh2; end
	   5'b01110: begin parallelAudioL[9]  <= i2s_data_mh2; end
	   5'b01111: begin parallelAudioL[8]  <= i2s_data_mh2; end
	   		         	            
	   5'b10000: begin parallelAudioL[7] <= i2s_data_mh2; end 
	   5'b10001: begin parallelAudioL[6] <= i2s_data_mh2; end
	   5'b10010: begin parallelAudioL[5] <= i2s_data_mh2; end
	   5'b10011: begin parallelAudioL[4] <= i2s_data_mh2; end 
	   5'b10100: begin parallelAudioL[3] <= i2s_data_mh2; end
	   5'b10101: begin parallelAudioL[2] <= i2s_data_mh2; end
	   5'b10110: begin parallelAudioL[1] <= i2s_data_mh2; end	   
	   5'b10111: begin parallelAudioL[1] <= i2s_data_mh2; end
	 endcase // case(counterL)
	 case (counterR[4:0])
	   5'b00000: begin parallelAudioR[23] <= i2s_data_mh2; end
	   5'b00001: begin parallelAudioR[22] <= i2s_data_mh2; end
	   5'b00010: begin parallelAudioR[21] <= i2s_data_mh2; end
	   5'b00011: begin parallelAudioR[20] <= i2s_data_mh2; end
	   5'b00100: begin parallelAudioR[19] <= i2s_data_mh2; end
	   5'b00101: begin parallelAudioR[18] <= i2s_data_mh2; end
	   5'b00110: begin parallelAudioR[17] <= i2s_data_mh2; end 
	   5'b00111: begin parallelAudioR[16] <= i2s_data_mh2; end
	   		         	                 
	   5'b01000: begin parallelAudioR[15] <= i2s_data_mh2; end
	   5'b01001: begin parallelAudioR[14] <= i2s_data_mh2; end 
	   5'b01010: begin parallelAudioR[13] <= i2s_data_mh2; end
	   5'b01011: begin parallelAudioR[12] <= i2s_data_mh2; end
	   5'b01100: begin parallelAudioR[11] <= i2s_data_mh2; end	   
	   5'b01101: begin parallelAudioR[10] <= i2s_data_mh2; end
	   5'b01110: begin parallelAudioR[9] <= i2s_data_mh2; end
	   5'b01111: begin parallelAudioR[8] <= i2s_data_mh2; end
	   		         	              
	   5'b10000: begin parallelAudioR[7] <= i2s_data_mh2; end 
	   5'b10001: begin parallelAudioR[6] <= i2s_data_mh2; end
	   5'b10010: begin parallelAudioR[5] <= i2s_data_mh2; end
	   5'b10011: begin parallelAudioR[4] <= i2s_data_mh2; end 
	   5'b10100: begin parallelAudioR[3] <= i2s_data_mh2; end
	   5'b10101: begin parallelAudioR[2] <= i2s_data_mh2; end
	   5'b10110: begin parallelAudioR[1] <= i2s_data_mh2; end	   
	   5'b10111: begin parallelAudioR[0] <= i2s_data_mh2; end
	 endcase // case(counterR)	 
      end // else: !if(reset_n == 0)
   end // always @ (posedge i2s_clk or negedge reset_n)
   
endmodule // i2s_sel_1of4

