//
//
//     Egress video Data path
//      
//     Written by: Thane Brown
//     Date      : Nov 9 2010
//

module EgressVideo
  (

   input wire         pclk ,
   input wire         fpga_reset_n  ,
         
   input wire [9:0]   y_data_in ,
   input wire [9:0]   c_data_in ,
 
   input wire 	      i2s_sdi_mclk  ,
   input wire 	      i2s_sdi_sclk  ,
   input wire 	      i2s_sdi_lrclk ,
   
   input wire [23:0]   audio1  ,
   input wire [23:0]   audio2  ,
   input wire [23:0]   audio3  ,
   input wire [23:0]   audio4  ,
   input wire [23:0]   audio5  ,
   input wire [23:0]   audio6  ,
   input wire [23:0]   audio7  ,
   input wire [23:0]   audio8  ,    
   input wire [23:0]   audio9  ,
   input wire [23:0]   audio10 ,
   input wire [23:0]   audio11 ,
   input wire [23:0]   audio12 ,
   input wire [23:0]   audio13 ,
   input wire [23:0]   audio14 ,
   input wire [23:0]   audio15 ,
   input wire [23:0]   audio16 ,
   

   input wire         mclk,
   input wire         sd_hd,
   input wire         h_switch,
   input wire         hanc_switch_HD,
   input wire         meta_flag,
   
   input wire [9:0]   video_data_out,
   input wire [9:0]   y_data_dec_HD,
   input wire [9:0]   c_data_dec_HD,
   
   output reg [9:0]   sd_hd_out_y     ,
   output reg [9:0]   sd_hd_out_c     ,
   
   input wire            lock_720     ,
   input wire            fr50lock    ,
   input wire            hblanking_HD,
   input wire  [10:0]    video_line  ,
   //input wire [4:0]      active_chnls,
   //output reg  [9:0]     y_data_out_HD,
   //output reg  [9:0]     c_data_out_HD,
   output reg  [9:0]     audio_hanc_SD,
   
   output reg packets                ,	    
   output reg packets_full           ,	 
   output reg packets_empty             
   
   );

   reg [9:0] y_data_out_HD;
   reg [9:0] c_data_out_HD;
   reg [15:0] chnl_active_hd;
   reg [4:0]  chnl_active_sd;
   //reg [9:0]  video_data_out;
   reg [9:0]  video_line_SD;
   reg [9:0]  y_data_out_SD;

  

  /***********************************************************/
   // SERDES I/O STATUS
   /***********************************************************/
     //sel2x1x10  inst38 
   assign sd_hd_out_c[9:0] = (~sd_hd)? c_data_out_HD[9:0] :10'b0001000000 ;  
    //sel2x1x10  inst41 
   assign sd_hd_out_y[9:0] = (~sd_hd)? y_data_out_HD[9:0] : y_data_out_SD[9:0];  
 /***************************************************/    
   //sel2x1x10  inst42  
   assign y_data_out_SD[9:0] = (h_switch)? video_data_out[9:0] : audio_hanc_SD[9:0];
   //lpm_compare1  inst29
   assign line_equate = (video_line_SD[9:0] == 10'd22) ? 1'b1 : 1'b0; // line22_sd
   //sel2x1x10  inst37  
   assign y_data_out_HD[9:0] = (~meta_flag)? y_data_dec_HD[9:0] : 10'b0001000000;   
   //sel2x1x10  inst38 
   assign c_data_out_HD[9:0] = (~hanc_switch_HD)? c_data_dec_HD[9:0] : audio_hanc_SD[9:0];  

   
   /***********************************************************/
   // MUXERS
   /***********************************************************/
   /****************************************************/   
   //HD_mux MUXERS1

   
/****************************************************/   
parity_gen16 parity_gen16_inst
  (
   
    .audio1x	(audio1[23:0] ),
    .audio2	(audio2[23:0] ),
    .audio3	(audio3[23:0] ),
    .audio4	(audio4[23:0] ),
    .audio5	(audio5[23:0] ),
    .audio6	(audio6[23:0] ),
    .audio7	(audio7[23:0] ),
    .audio8	(audio8[23:0] ),
    		 
    .audio9	(audio9[23:0] ),
    .audio10	(audio10[23:0]),
    .audio11	(audio11[23:0]),	
    .audio12	(audio12[23:0]),
    .audio13	(audio13[23:0]),
    .audio14	(audio14[23:0]),
    .audio15	(audio15[23:0]),
    .audio16	(audio16[23:0]),
    
    .c1	        (c	 ),
    .u1	        (1'b0	 ),
    .v1	        (1'b0	 ),
    .parity1    (parity1 ),
    .parity2    (parity2 ),
    .parity3    (parity3 ),
    .parity4    (parity4 ),
    .parity5    (parity5 ),
    .parity6    (parity6 ),
    .parity7    (parity7 ),
    .parity8    (parity8 ),
    .parity9    (parity9 ),
    .parity10	(parity10),
    .parity11	(parity11),
    .parity12	(parity12),
    .parity13	(parity13),
    .parity14	(parity14),
    .parity15	(parity15),
    .parity16	(parity16)
   );

   /****************************************************/   
   vc_299m_291mo vc_299m_291mo_inst   //HD
     (
      .reset_n		(fpga_reset_n),      // asynchronous reset	  
      .audio_clk	(i2s_sdi_lrclk), // 48 KHz clock		  
      .active_channels	(chnl_active_hd[15:0]),      // active channels		  
      .ch1x		(audio1[23:0]),   // sixteen 48 KHz audio channel inputs
      .ch1_V		(1'b0),       // AES V bit			  
      .ch1_U		(1'b0),       // AES U bit			  
      .ch1_C    	(c   ),       // AES C bit			  
      .ch1_Z		(z   ),       // AES Z bit			  
      .ch1_P		(parity1 ),   // AES P bit			  
      .ch2		(audio2[23:0]),				  
      .ch2_V		(1'b0),						  
      .ch2_U		(1'b0),						  
      .ch2_C		(c   ),						  
      .ch2_Z		(z   ),						  
      .ch2_P		(parity2 ),      // AES P bit			  
      .ch3		(audio3[23:0]),				  
      .ch3_V		(1'b0),						  
      .ch3_U		(1'b0),						  
      .ch3_C		(c   ),						  
      .ch3_Z		(z   ),						  
      .ch3_P		(parity3 ),      // AES P bit			  
      .ch4		(audio4[23:0]),				  
      .ch4_V		(1'b0),						  
      .ch4_U		(1'b0),						  
      .ch4_C		(c   ),						  
      .ch4_Z		(z   ),						  
      .ch4_P		(parity4 ),      // AES P bit			  
      .ch5		(audio5[23:0]),				  
      .ch5_V		(1'b0),						  
      .ch5_U		(1'b0),						  
      .ch5_C		(c   ),						  
      .ch5_Z		(z   ),						  
      .ch5_P		(parity5 ),      // AES P bit			  
      .ch6		(audio6[23:0]),				  
      .ch6_V		(1'b0),						  
      .ch6_U		(1'b0),						  
      .ch6_C		(c   ),						  
      .ch6_Z		(z   ),						  
      .ch6_P		(parity6 ),      // AES P bit			  
      .ch7		(audio7[23:0]),				  
      .ch7_V		(1'b0),						  
      .ch7_U		(1'b0),						  
      .ch7_C		(c   ),						  
      .ch7_Z		(z   ),						  
      .ch7_P		(parity7 ),   // AES P bit			  
      .ch8		(audio8[23:0]),   // sixteen 48 KHz audio channel inputs
      .ch8_V		(1'b0),       // AES V bit    
      .ch8_U		(1'b0),       // AES U bit    
      .ch8_C		(c   ),       // AES C bit    
      .ch8_Z		(z   ),       // AES Z bit    
      .ch8_P		(parity8 ),   // AES P bit    
      .ch9		(audio9[23:0]),	      
      .ch9_V		(1'b0),			      
      .ch9_U		(1'b0),			      
      .ch9_C		(c   ),			      
      .ch9_Z		(z   ),			      
      .ch9_P		(parity9  ),     // AES P bit 
      .ch10		(audio10[23:0]),	      
      .ch10_V		(1'b0),			      
      .ch10_U		(1'b0),			      
      .ch10_C		(c   ),			      
      .ch10_Z		(z   ),			      
      .ch10_P		(parity10 ),      // AES P bit
      .ch11		(audio11[23:0]),	      
      .ch11_V		(1'b0),			      
      .ch11_U		(1'b0),			      
      .ch11_C		(c   ),			      
      .ch11_Z		(z   ),			      
      .ch11_P		(parity11 ),      // AES P bit
      .ch12		(audio12[23:0]),	      
      .ch12_V		(1'b0),			      
      .ch12_U		(1'b0),			      
      .ch12_C		(c   ),			      
      .ch12_Z		(z   ),			      
      .ch12_P		(parity12 ),      // AES P bit
      .ch13		(audio13[23:0]),	      
      .ch13_V		(1'b0),			      
      .ch13_U		(1'b0),			      
      .ch13_C		(c   ),			      
      .ch13_Z		(z   ),			      
      .ch13_P		(parity13 ),      // AES P bit
      .ch14		(audio14[23:0]),	      
      .ch14_V		(1'b0),			      
      .ch14_U		(1'b0),			      
      .ch14_C		(c   ),			      
      .ch14_Z		(z   ),			      
      .ch14_P		(parity14 ),      // AES P bit
      .ch15		(audio15[23:0]),	      
      .ch15_V		(1'b0),			      
      .ch15_U		(1'b0),			      
      .ch15_C		(c   ),			      
      .ch15_Z		(z   ),			      
      .ch15_P		(parity15 ),      // AES P bit
      .ch16		(audio16[23:0]),	      
      .ch16_V		(1'b0),			      
      .ch16_U		(1'b0),			      
      .ch16_C		(c   ),			      
      .ch16_Z		(z   ),			      
      .ch16_P		(parity16 ),      // AES P bit
      
      .clk		(pclk), // 74.25 MHz or 74.25/1.001 MHz video clock
      .p720p		(lock_720),       // 0=1080i, 1=720p	
      .p50Hz		(fr50lock),      // 0=60 or 60/1.001 Hz , 1=50 Hz video
      .p24bit		(1'b1),          // 0=20-bit, 1=24-bit audio
      .hblanking	(hblanking_HD),  // hblanking period is about to start
      .line		(video_line[10:0]  ),  // current encoder line
      
      .ancillary_data_y	(), //(audio_hanc_y),  // SMPTE 291M-formatted data
      .ancillary_data_c	(audio_hanc_c),  // SMPTE 291M-formatted data
      .packet_state		   ( ),  // state machine, 0-31
      .output_packet_on_this_line  ( ), // this line is OK for .ting 
      .packet_fifo_read_when_empty ( ),
      .packet_fifo_write_when_full ( ),
      .packet_fifo_full		   ( ),
      .packet_fifo_empty           ( )
      );
   


   
   /****************************************************/   
/*   
   I2S_clk_gen_cuz  I2S_clk_gen_cuz_inst
     (
      .FS256X (mclk),
      .reset  (reset_n),
      .FSYNCH ( ),
      .SCLK   ( ),
      .C      ( ), 
      .U      ( ),
      .Z      ( )
      );
  */ 
   assign c = 1'b0;
   assign z = 1'b0;
   
   


   
   /****************************************************/
/*   
   mux_active_groups MUXERS2  			     
     (
      .group_enable    (group_enable[1:0]  ),
      .chnl_active_hd  (chnl_active_hd[15:0]),
      .chnl_active_sd  (chnl_active_sd[4:0])
      );
 */
   assign chnl_active_hd[15:0] = 16'hffff;
   assign chnl_active_sd[4:0] = 5'h1f;
 
   
   /****************************************************/   
//   SD_mux MUXERS3 
  vc_272m_291mo vc_272m_291mo_inst
(
 
  .reset_n		(fpga_reset_n),      // asynchronous reset	  
  .audio_clk		(i2s_sdi_lrclk), // 48 KHz clock		  
  .active_channels	(chnl_active_sd[4:0]),      // active channels		  
  .ch1_		        (audio1[23:0]),   // sixteen 48 KHz audio channe
  .ch1_V		(1'b0),       // AES V bit			  
  .ch1_U		(1'b0),       // AES U bit			  
  .ch1_C		(c   ),       // AES C bit			  
  .ch1_Z		(z   ),       // AES Z bit			  
  .ch2		        (audio2[23:0]),	     			  
  .ch2_V		(1'b0),			        		  
  .ch2_U		(1'b0),			        		  
  .ch2_C		(c   ),			        		  
  .ch2_Z		(z   ),			        		  
  .ch3		        (audio3[23:0]),	        		  
  .ch3_V		(1'b0),			     			  
  .ch3_U	 	(1'b0),			        		  
  .ch3_C		(c   ),			        		  
  .ch3_Z		(z   ),			        		  
  .ch4		        (audio4[23:0]),	        		  
  .ch4_V		(1'b0),			        		  
  .ch4_U		(1'b0),			     			  
  .ch4_C		(c   ),			        		  
  .ch4_Z		(z   ),			        		  
  .ch5		        (audio5[23:0]),	        		  
  .ch5_V		(1'b0),			        		  
  .ch5_U		(1'b0),			        		  
  .ch5_C		(c   ),			     			  
  .ch5_Z		(z   ),			        		  
  .ch6		        (audio6[23:0]),	        		  
  .ch6_V		(1'b0),			        		  
  .ch6_U		(1'b0),			        		  
  .ch6_C		(c   ),			        		  
  .ch6_Z		(z   ),			     			  
  .ch7		        (audio7[23:0]),	     		  
  .ch7_V		(1'b0),			     		  
  .ch7_U		(1'b0),			     		  
  .ch7_C		(c   ),			     		  
  .ch7_Z		(z   ),			     		  
  .ch8		        (audio8[23:0]),   // sixteen 48 KHz audio channel
  .ch8_V		(1'b0),       // AES V bit          		  
  .ch8_U		(1'b0),       // AES U bit          		  
  .ch8_C		(c   ),       // AES C bit          		  
  .ch8_Z		(z   ),       // AES Z bit          		  
  .ch9		        (audio9[23:0]),          		  
  .ch9_V		(1'b0),			      			  
  .ch9_U		(1'b0),			      
  .ch9_C		(c   ),			      
  .ch9_Z		(z   ),			      
  .ch10		        (audio10[23:0]),	      
  .ch10_V		(1'b0),		 
  .ch10_U	       	(1'b0),		      
  .ch10_C		(c   ),			      
  .ch10_Z		(z   ),			      
  .ch11		        (audio11[23:0]),	      	      
  .ch11_V		(1'b0),			      	      
  .ch11_U	 	(1'b0),			      
  .ch11_C		(c   ),			      
  .ch11_Z		(z   ),			      
  .ch12		        (audio12[23:0]),	      
  .ch12_V		(1'b0),			      
  .ch12_U		(1'b0),			      
  .ch12_C		(c   ),			      
  .ch12_Z		(z   ),			      
  .ch13		        (audio13[23:0]),	      
  .ch13_V		(1'b0),			      
  .ch13_U		(1'b0),			      
  .ch13_C		(c   ),			      
  .ch13_Z		(z   ),			      
  .ch14		        (audio14[23:0]),	      
  .ch14_V		(1'b0),			      
  .ch14_U		(1'b0),			      
  .ch14_C		(c   ),			      
  .ch14_Z		(z   ),			      
  .ch15		        (audio15[23:0]),	      
  .ch15_V		(1'b0),			      
  .ch15_U		(1'b0),			      
  .ch15_C		(c   ),			      
  .ch15_Z		(z   ),			      
  .ch16		        (audio16[23:0]),	      
  .ch16_V		(1'b0),			      
  .ch16_U		(1'b0),			      
  .ch16_C		(c   ),			      
  .ch16_Z		(z   ),			      
  .video_clk		(pclk), // 74.25 MHz or 74.25/1.001 MHz video clock
  .p625		        (lock625),       // 0=1080i, 1=720p	
  .p24bit		(1'b1),          // 0=20-bit, 1=24-bit audi
  .hblanking		(hblanking_HD),  // hblanking period is about to start       
  .line		        (video_line[10:0]  ),  // current encoder line
  .ancillary_data	(audio_hanc_SD[9:0] ),  
  .audio_fifos_or_full	(fifo_full),
  .mini_fifos_or_full	( ),
  .audio_fifos_and_empty (fifo_empty),
  .mini_fifos_and_empty	(),
  .packet_state		(),  
  .output_packet_on_this_line ()
);
   
group_one_detector_SD group_one_detector_SD_inst
  (
   .clock      (pclk),
   .data       (audio_hanc_SD[9:0]),
   .audio_clk  (mclk),
   .reset      (fpga_reset_n),
   .group1     (group1_det)
   );
   
  


		 
endmodule // Egress Video
