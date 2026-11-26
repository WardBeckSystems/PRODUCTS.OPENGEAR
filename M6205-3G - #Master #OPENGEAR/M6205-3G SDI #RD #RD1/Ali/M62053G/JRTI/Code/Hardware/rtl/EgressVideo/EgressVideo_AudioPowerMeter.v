//
//
//     Egress video Data path
//      
//     Written by: Thane Brown
//     Date      : Oct 5 2010
//

module EgressVideo_AudioPowerMeter
  (
   input wire           pclk      ,
   input wire           reset_n   ,
   
   input wire [9:0]     y_data_in ,
   input wire [9:0]     c_data_in ,
   
   input wire [23:0] 	audio1  ,
   input wire [23:0] 	audio2  ,
   input wire [23:0] 	audio3  ,
   input wire [23:0] 	audio4  ,
   input wire [23:0] 	audio5  ,
   input wire [23:0] 	audio6  ,
   input wire [23:0] 	audio7  ,
   input wire [23:0] 	audio8  ,    
   input wire [23:0] 	audio9  ,
   input wire [23:0] 	audio10 ,
   input wire [23:0] 	audio11 ,
   input wire [23:0] 	audio12 ,
   input wire [23:0] 	audio13 ,
   input wire [23:0] 	audio14 ,
   input wire [23:0] 	audio15 ,
   input wire [23:0] 	audio16 ,
   
   input wire           h_blank   ,
   
   output reg [9:0]     y_data_out ,
   output reg [9:0]     c_data_out
   
   );

   wire [11:0]  sample;
   //wire [9:0]   hsample;
   wire [10:0]  lineNumber;
   
   wire [7:0] 	maxAudio1  ;
   wire [7:0] 	maxAudio2  ;
   wire [7:0] 	maxAudio3  ;
   wire [7:0] 	maxAudio4  ;
   wire [7:0] 	maxAudio5  ;
   wire [7:0] 	maxAudio6  ;
   wire [7:0] 	maxAudio7  ;
   wire [7:0] 	maxAudio8  ;    
   wire [7:0] 	maxAudio9  ;
   wire [7:0] 	maxAudio10 ;
   wire [7:0] 	maxAudio11 ;
   wire [7:0] 	maxAudio12 ;
   wire [7:0] 	maxAudio13 ;
   wire [7:0] 	maxAudio14 ;
   wire [7:0] 	maxAudio15 ;
   wire [7:0] 	maxAudio16 ;

   assign 	maxAudio1[7:0]  = ~audio1[23:16]  ;
   assign 	maxAudio2[7:0]  = ~audio2[23:16]  ;
   assign 	maxAudio3[7:0]  = ~audio3[23:16]  ;
   assign 	maxAudio4[7:0]  = ~audio4[23:16]  ;
   assign 	maxAudio5[7:0]  = ~audio5[23:16]  ;
   assign 	maxAudio6[7:0]  = ~audio6[23:16]  ;
   assign 	maxAudio7[7:0]  = ~audio7[23:16]  ;
   assign 	maxAudio8[7:0]  = ~audio8[23:16]  ;    
   assign 	maxAudio9[7:0]  = ~audio9[23:16]  ;
   assign 	maxAudio10[7:0] = ~audio10[23:16] ;
   assign 	maxAudio11[7:0] = ~audio11[23:16] ;
   assign 	maxAudio12[7:0] = ~audio12[23:16] ;
   assign 	maxAudio13[7:0] = ~audio13[23:16] ;
   assign 	maxAudio14[7:0] = ~audio14[23:16] ;
   assign 	maxAudio15[7:0] = ~audio15[23:16] ;
   assign 	maxAudio16[7:0] = ~audio16[23:16] ; 

 
 
     always @(posedge pclk or negedge reset_n) begin  // all logic scynchronized to clk
      if (reset_n == 0) begin                      // except or reset_n
	 //reset state
	 y_data_out[9:0] <= 10'h040;
	 c_data_out[9:0] <= 10'h200;   //black?
	 
      end else begin
	 // out of reset ( mission mode)
	
	 if (h_blank == 1'b1 ) begin
	    sample[11:0]    <= 12'h000;
	   // hsample[9:0]  <= hsample[9:0] + 1'b1;
	    
	    y_data_out[9:0] <= y_data_in[9:0];
	    c_data_out[9:0] <= c_data_in[9:0];
	 end else begin
	    sample <= sample + 1 ;
	   // hsample[9:0]  <= 8'h0;
	    
	    case (sample[11:3])    
 	      9'h000: begin
		 y_data_out[9:0] <= y_data_in[9:0];
		 c_data_out[9:0] <= c_data_in[9:0];
	      end
	      9'h001: begin
		 y_data_out[9:0] <= {lineNumber[10],y_data_in[8:0]};
		 c_data_out[9:0] <= lineNumber[9:0];
	      end
	      
	      9'h015: begin
		 if ((lineNumber[9:2] >maxAudio1[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h018: begin
		 if ((lineNumber[9:2] >maxAudio2[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   
	      9'h01d: begin
		 if ((lineNumber[9:2] >maxAudio3[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h01f: begin
		 if ((lineNumber[9:2] >maxAudio4[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   		 
 	      9'h025: begin
		 if ((lineNumber[9:2] >maxAudio5[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h028: begin
		 if ((lineNumber[9:2] >maxAudio6[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   
	      9'h02d: begin
		 if ((lineNumber[9:2] >maxAudio7[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h02f: begin
		 if ((lineNumber[9:2] >maxAudio8[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end  
	      9'h035: begin
		 if ((lineNumber[9:2] >maxAudio9[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   		 
 	      9'h038: begin
		 if ((lineNumber[9:2] >maxAudio10[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h03d: begin
		 if ((lineNumber[9:2] >maxAudio11[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   
	      9'h03f: begin
		 if ((lineNumber[9:2] >maxAudio12[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      9'h045: begin
		 if ((lineNumber[9:2] >maxAudio13[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   
  	      9'h047: begin
		 if ((lineNumber[9:2] >maxAudio14[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end   		 
 	      9'h04d: begin
		 if ((lineNumber[9:2] >maxAudio15[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
 	      9'h04f: begin
		 if ((lineNumber[9:2] >maxAudio15[7:0]) && (lineNumber[10] == 1'b0 )) begin
		    y_data_out[9:0] <= 10'h200; 
		    c_data_out[9:0] <= 10'h200; // White ?
		 end else begin
		    y_data_out[9:0] <= 10'h0fb;
		    c_data_out[9:0] <= 10'h321; //black?
		 end
	      end
	      
 	      9'h0ef: begin
		 y_data_out[9:0] <= y_data_in[9:0];
		 c_data_out[9:0] <= c_data_in[9:0];
	      end
	      9'h0f0: begin
		 y_data_out[9:0] <= y_data_in[9:0];
		 c_data_out[9:0] <= c_data_in[9:0];
		 if (sample[2:0] == 3'h3) begin
		    lineNumber[6:0] <= c_data_in[8:2];
		 end
		 if (sample[2:0] == 3'h4) begin
		    lineNumber[10:7] <= c_data_in[5:2];
		 end	 
	      end

	      9'h0f1: begin
		 y_data_out[9:0] <= y_data_in[9:0];
		 c_data_out[9:0] <= c_data_in[9:0];
	      end

	      
	      default: begin
		 y_data_out[9:0] <= 10'h0fb;
		 c_data_out[9:0] <= 10'h321; //black?
	      end
	    endcase // case(sample[11:3])
	 end // else: !if(h_blank == 1'b1)

   
      end // else: !if(reset_fpga_pclk_n == 0)
     end // always @ (posedge sclk or negedge reset_fpga_pclk_n)
   
endmodule // m6205c
