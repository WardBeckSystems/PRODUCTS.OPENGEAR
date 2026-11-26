//
//
//     top level verilog code for M6205ce v4.00
//
//     3G-SDI Embedded Audio Processor with Dolby E/AC-3 Decoding
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module Egress  
  (
   input wire         pclk,
   input wire         reset_n,
   input wire         c,
   input wire         z,
   input wire         sd_hd,
   input wire         h_switch_SD,
   input wire [9:0]   video_data_out,
   input wire [9:0]   c_data_dec_HD,
   input wire [9:0]   y_data_dec_HD,
   input wire         meta_flag,
   input wire         hanc_switch_HD,
   input wire         lrclk, 
  
   //HD
   input wire         lock_720,	       
   input wire 	      fr50_lock,	       
   input wire 	      hblanking_HD,	       
   input wire [10:0]  video_line,    
   //input wire [15:0]  chnl_active_hd,
   input wire [9:0]   audio_hanc_y,   
   //input wire [9:0]   audio_hanc_c,   
   input wire 	      resethd,	       
   input wire 	      hdmuxtp1,	       
   input wire         hdmuxtp2,	       
   input wire 	      hdmuxtp3,   
   // active groups          
   input wire [1:0]   sel_dolby,  
   //SD 
   //input wire         horzontal,
   input wire         PAL_lock,
   input wire [9:0]   video_line_SD,
   //input wire [4:0]   chnl_active_sd,
  // input wire [9:0]   audio_hanc_SD,    
   input wire         sd_fifo_full,  
   input wire         sd_fifo_empty, 
   input wire         sd_out_grp1_det,
   input wire         horizontal,
   
   input wire [23:0]  audio1,
   input wire [23:0]  audio2,  
   input wire [23:0]  audio3,
   input wire [23:0]  audio4,
   input wire [23:0]  audio5,
   input wire [23:0]  audio6,
   input wire [23:0]  audio7,
   input wire [23:0]  audio8,
   input wire [23:0]  audio9,
   input wire [23:0]  audio10,
   input wire [23:0]  audio11,
   input wire [23:0]  audio12,
   input wire [23:0]  audio13,
   input wire [23:0]  audio14,  
   input wire [23:0]  audio15,
   input wire [23:0]  audio16,
   
   output reg [9:0]   sd_hd_out_c,
   output reg [9:0]   sd_hd_out_y
   
   );


   wire [9:0]  y_data_out_SD;
   wire [9:0]  c_data_out_SD;
   wire [9:0]  y_data_out_HD;
   wire [9:0]  c_data_out_HD;
   wire [9:0]  audio_hanc_SD;
//   wire [9:0]  audio_hanc_HD;
//   wire [9:0]  video_line_SD;
//   wire        meta_flag;
//   wire [9:0]  y_data_dec_HD;
//   wire [9:0]  c_data_dec_HD;
   wire [9:0]  audio_hanc_c;
//   wire        h_switch;
//   wire        hanc_switch_HD;
//   wire [9:0]  audio_hanc_y;
//   wire [9:0]  audio_hanc_c;
   wire [1:0]  group_enable;
   wire [15:0] chnl_active_hd;
   wire [4:0]  chnl_active_sd;
   
	      
   //sel2x1x10  inst39 
   //assign sd_hd_out_c[9:0] = (sd_hd)? c_data_out_HD[9:0] :10'b0001000000 ;
   //assign sd_hd_out_c[9:0] =  c_data_out_HD[9:0];  // per 20bit_10bit change
   assign sd_hd_out_c[9:0] = (sd_hd)? 10'b0001000000 : c_data_out_HD[9:0] ;
 

   //sel2x1x10  inst41 
   //assign sd_hd_out_y[9:0] = (sd_hd)? y_data_out_HD[9:0] : y_data_out_SD[9:0];  
   assign sd_hd_out_y[9:0] = (sd_hd)? y_data_out_SD[9:0] : y_data_out_HD[9:0]; // pre 20bit 10bit 

   /**************************************************/
   
   //sel2x1x10  inst42  
   //assign y_data_out_SD[9:0] = (h_switch_SD)? video_data_out[9:0] : audio_hanc_SD[9:0];
   /*
   assign y_data_out_SD[9:0] = (h_switch_SD)? audio_hanc_SD[9:0] : video_data_out[9:0]; //pre 20bit 10bit
   */

    assign y_data_out_SD[9:0] = video_data_out[9:0];
   // assign y_data_out_SD[9:0] =  audio_hanc_SD[9:0]; //pre 20bit 10bit

   
   //sel2x1x10  inst37  
   //assign y_data_out_HD[9:0] = (meta_flag)? y_data_dec_HD[9:0] : 10'b0001000000;
   assign y_data_out_HD[9:0] = (meta_flag_delay[5])?  10'b0001000000 : y_data_dec_HD[9:0];
   //assign y_data_out_HD[9:0] = y_data_dec_HD[9:0];

   
   //sel2x1x10  inst38 
   //assign c_data_out_HD[9:0] = (hanc_switch_HD)? c_data_dec_HD[9:0] : audio_hanc_c[9:0];  
   assign c_data_out_HD[9:0] = (hanc_switch_HD_delay[5]) ? audio_hanc_c[9:0]: c_data_dec_HD[9:0];  


   reg [5:0]	  meta_flag_delay;
   reg [5:0]	  hanc_switch_HD_delay;
   
   always @(posedge pclk or negedge reset_n)begin
      if (reset_n == 0) begin
	 meta_flag_delay[5:0] <= 6'h00;
	 hanc_switch_HD_delay <= 6'h00;
      end else begin
	 meta_flag_delay[0]        <= meta_flag;
	 meta_flag_delay[5:1]      <= meta_flag_delay[4:0];
	 hanc_switch_HD_delay[0]   <= hanc_switch_HD;
	 hanc_switch_HD_delay[5:1] <= hanc_switch_HD_delay[4:0];
      end
   end // always @ (posedge pclk or negedge reset_n)


	 
   
   /***********************************************************/
   // MUXERS
   /***********************************************************/ 
   /****************************************************/   
   HD_mux MUXERS1
     (		
		.pclk           (pclk         ),
		.reset          (reset_n ),
		.lrclk          (lrclk        ),
		.c              (c            ),
		.z              (z            ),
		
		.HD1_           (audio1[23:0] ),
		.HD2_           (audio2[23:0] ),
		.HD3_           (audio3[23:0] ),
		.HD4_           (audio4[23:0] ),
		.HD5_           (audio5[23:0] ),
		.HD6_           (audio6[23:0] ),
		.HD7_           (audio7[23:0] ),
		.HD8_           (audio8[23:0] ),
		.HD9_           (audio9[23:0] ),
		.HD10_          (audio10[23:0]),
		.HD11_          (audio11[23:0]),
		.HD12_          (audio12[23:0]),
		.HD13_          (audio13[23:0]),
		.HD14_          (audio14[23:0]),
		.HD15_          (audio15[23:0]),
		.HD16_          (audio16[23:0]),
		
		.p720           (lock_720),	       
		.p50hz          (fr50_lock),	       
		.hblanking      (hblanking_HD),	       
		.line           (video_line[10:0]),    
		.active_chnls   (chnl_active_hd[15:0]),
		
		.anc_data_y     (audio_hanc_y[9:0]),   
		.anc_data_c     (audio_hanc_c[9:0]),   
		.resethd        (resethd),	       
		.packets        (hdmuxtp1),	       
		.packets_empty  (hdmuxtp2),	       
		.packets_full   (hdmuxtp3)              
		
		);
   
   
   /****************************************************/   
   mux_active_groups MUXERS2  			     
     (
      .group_enable    (sel_dolby[1:0]),  //(J1[31:30]),
      .chnl_active_hd  (chnl_active_hd[15:0]),
      .chnl_active_sd  (chnl_active_sd[4:0])
      
      );
   
   /****************************************************/   
   SD_mux MUXERS3 
     (		
		.pclk_in          (pclk  ),
		.reset            (reset_n ),
		.audio_clock      (lrclk          ),
		.z                (z              ),
		.h_blanking       (horizontal     ),
		.pal_lock         (PAL_lock       ),
		.line             (video_line_SD[9:0]  ),
		.active_chnls     (chnl_active_sd[4:0] ),
		.p24bit           (1'b0           ),
		
		.ch1sd             (audio1[23:0]),
		.ch2sd             (audio2[23:0]),
		.ch3sd             (audio3[23:0]),
		.ch4sd             (audio4[23:0]),
		.ch5sd             (audio5[23:0]),
		.ch6sd             (audio6[23:0]),
		.ch7sd             (audio7[23:0]),
		.ch8sd             (audio8[23:0]),
		.ch9sd             (audio9[23:0]),
		.ch10sd            (audio10[23:0]),
		.ch11sd            (audio11[23:0]),
		.ch12sd            (audio12[23:0]),
		.ch13sd            (audio13[23:0]),
		.ch14sd            (audio14[23:0]),
		.ch15sd            (audio15[23:0]),
		.ch16sd            (audio16[23:0]),	

		.ancillary_data   (audio_hanc_SD[9:0]),
		.fifo_full        (sd_fifo_full),  
		.fifo_empty       (sd_fifo_empty), 
		.group1_det       (sd_out_grp1_det)

		);

   
endmodule // m6205c
