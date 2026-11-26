//
//
//     egress audio
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module EgressAudio
  (
   input wire i2s_sdi_mclk,
   input wire i2s_aes_mclk,
  
   input wire reset_n,
   input wire [31:0] i2s_select,
   
   input wire i2s_sdi_sclk,
   input wire i2s_sdi_lrclk_1_2  ,
   input wire i2s_sdi_lrclk_3_4  ,
   input wire i2s_sdi_lrclk_5_6  ,
   input wire i2s_sdi_lrclk_7_8  ,  
   input wire i2s_sdi_lrclk_9_10 ,
   input wire i2s_sdi_lrclk_11_12,
   input wire i2s_sdi_lrclk_13_14,
   input wire i2s_sdi_lrclk_15_16,  

   input wire i2s_sdi_1_2,
   input wire i2s_sdi_3_4,
   input wire i2s_sdi_5_6,
   input wire i2s_sdi_7_8,
   input wire i2s_sdi_9_10,
   input wire i2s_sdi_11_12,
   input wire i2s_sdi_13_14,
   input wire i2s_sdi_15_16,

   input wire i2s_aes_sclk,
   input wire i2s_aes_lrclk_1_2,
   input wire i2s_aes_lrclk_3_4,
   input wire i2s_aes_lrclk_5_6,
   input wire i2s_aes_lrclk_7_8,
  
   input wire i2s_aes_1_2,
   input wire i2s_aes_3_4,
   input wire i2s_aes_5_6,
   input wire i2s_aes_7_8,
  
   output reg aes_out1,
   output reg aes_out2,
   output reg aes_out3,
   output reg aes_out4
 
   );
   
   wire   i2s_sw_out;
   wire   i2s_sw_sclk_out;
   wire   i2s_sw_lrclk_out;
   wire   mclk_out1;
   wire   mclk_out2;
   wire   mclk_out3;
   wire   mclk_out4;
    
   /***********************************************************/
   // I2S Switch 1
   /***********************************************************/
   
   i2s_sw_SDI_AES  i2s_sw_SDI_AES_inst1
     (
      .i2s_sdi_mclk 	   (i2s_sdi_mclk),
      .i2s_aes_mclk	   (i2s_aes_mclk),
     
      .reset_n		   (reset_n     ),
      .i2s_select	   (i2s_select[7:0]), //from spi
      
      .i2s_sdi_sclk  	   (i2s_sdi_sclk ),
      .i2s_sdi_lrclk_1_2   (i2s_sdi_lrclk_1_2  ),
      .i2s_sdi_lrclk_3_4   (i2s_sdi_lrclk_3_4  ),
      .i2s_sdi_lrclk_5_6   (i2s_sdi_lrclk_5_6  ),
      .i2s_sdi_lrclk_7_8   (i2s_sdi_lrclk_7_8  ),
      .i2s_sdi_lrclk_9_10  (i2s_sdi_lrclk_9_10 ),
      .i2s_sdi_lrclk_11_12 (i2s_sdi_lrclk_11_12),
      .i2s_sdi_lrclk_13_14 (i2s_sdi_lrclk_13_14),
      .i2s_sdi_lrclk_15_16 (i2s_sdi_lrclk_15_16),
      
      .i2s_sdi_1_2   	   (i2s_sdi_1_2  ),
      .i2s_sdi_3_4   	   (i2s_sdi_3_4  ),
      .i2s_sdi_5_6   	   (i2s_sdi_5_6  ),
      .i2s_sdi_7_8   	   (i2s_sdi_7_8  ),
      .i2s_sdi_9_10  	   (i2s_sdi_9_10 ),
      .i2s_sdi_11_12	   (i2s_sdi_11_12),
      .i2s_sdi_13_14	   (i2s_sdi_13_14),
      .i2s_sdi_15_16	   (i2s_sdi_15_16),
      
      .i2s_aes_sclk	   (i2s_aes_sclk     ),
      .i2s_aes_lrclk_1_2   (i2s_aes_lrclk_1_2),
      .i2s_aes_lrclk_3_4   (i2s_aes_lrclk_3_4),
      .i2s_aes_lrclk_5_6   (i2s_aes_lrclk_5_6),
      .i2s_aes_lrclk_7_8   (i2s_aes_lrclk_7_8),      
      .i2s_aes_1_2	   (i2s_aes_1_2 ),
      .i2s_aes_3_4	   (i2s_aes_3_4 ),
      .i2s_aes_5_6	   (i2s_aes_5_6 ),
      .i2s_aes_7_8	   (i2s_aes_7_8 ),
      
      .i2s_sw_out	   (i2s_sw_out1 ),
      .i2s_sw_sclk_out	   (i2s_sw_sclk_out1),
      .i2s_sw_lrclk_out    (i2s_sw_lrclk_out1),
      .mclk_out            (mclk_out1   )
      );

   /***********************************************************/
   // I2S Switch 2
   /***********************************************************/
   
   i2s_sw_SDI_AES  i2s_sw_SDI_AES_inst2
     (
      .i2s_sdi_mclk	(i2s_sdi_mclk),
      .i2s_aes_mclk	(i2s_aes_mclk),
     
      .reset_n		(reset_n),
      .i2s_select	(i2s_select[15:8]), //from spi
      
      .i2s_sdi_sclk  	   (i2s_sdi_sclk ),
      .i2s_sdi_lrclk_1_2   (i2s_sdi_lrclk_1_2  ),
      .i2s_sdi_lrclk_3_4   (i2s_sdi_lrclk_3_4  ),
      .i2s_sdi_lrclk_5_6   (i2s_sdi_lrclk_5_6  ),
      .i2s_sdi_lrclk_7_8   (i2s_sdi_lrclk_7_8  ),
      .i2s_sdi_lrclk_9_10  (i2s_sdi_lrclk_9_10 ),
      .i2s_sdi_lrclk_11_12 (i2s_sdi_lrclk_11_12),
      .i2s_sdi_lrclk_13_14 (i2s_sdi_lrclk_13_14),
      .i2s_sdi_lrclk_15_16 (i2s_sdi_lrclk_15_16),
      
      .i2s_sdi_1_2   	(i2s_sdi_1_2  ),
      .i2s_sdi_3_4   	(i2s_sdi_3_4  ),
      .i2s_sdi_5_6   	(i2s_sdi_5_6  ),
      .i2s_sdi_7_8   	(i2s_sdi_7_8  ),
      .i2s_sdi_9_10  	(i2s_sdi_9_10 ),
      .i2s_sdi_11_12	(i2s_sdi_11_12),
      .i2s_sdi_13_14	(i2s_sdi_13_14),
      .i2s_sdi_15_16	(i2s_sdi_15_16),
      
      .i2s_aes_sclk	 (i2s_aes_sclk),
      .i2s_aes_lrclk_1_2 (i2s_aes_lrclk_1_2),
      .i2s_aes_lrclk_3_4 (i2s_aes_lrclk_3_4),
      .i2s_aes_lrclk_5_6 (i2s_aes_lrclk_5_6),
      .i2s_aes_lrclk_7_8 (i2s_aes_lrclk_7_8),
      
      .i2s_aes_1_2	(i2s_aes_1_2),
      .i2s_aes_3_4	(i2s_aes_3_4),
      .i2s_aes_5_6	(i2s_aes_5_6),
      .i2s_aes_7_8	(i2s_aes_7_8),
      
      .i2s_sw_out	(i2s_sw_out2),
      .i2s_sw_sclk_out	(i2s_sw_sclk_out2),
      .i2s_sw_lrclk_out (i2s_sw_lrclk_out2),
      .mclk_out         (mclk_out2)
      );

 /***********************************************************/
   // I2S Switch 3
   /***********************************************************/
   
   i2s_sw_SDI_AES  i2s_sw_SDI_AES_inst3
     (
      .i2s_sdi_mclk	(i2s_sdi_mclk),
      .i2s_aes_mclk	(i2s_aes_mclk),
     
      .reset_n		(reset_n),
      .i2s_select	(i2s_select[23:16]), //from spi
      
      .i2s_sdi_sclk  	   (i2s_sdi_sclk ),
      .i2s_sdi_lrclk_1_2   (i2s_sdi_lrclk_1_2  ),
      .i2s_sdi_lrclk_3_4   (i2s_sdi_lrclk_3_4  ),
      .i2s_sdi_lrclk_5_6   (i2s_sdi_lrclk_5_6  ),
      .i2s_sdi_lrclk_7_8   (i2s_sdi_lrclk_7_8  ),
      .i2s_sdi_lrclk_9_10  (i2s_sdi_lrclk_9_10 ),
      .i2s_sdi_lrclk_11_12 (i2s_sdi_lrclk_11_12),
      .i2s_sdi_lrclk_13_14 (i2s_sdi_lrclk_13_14),
      .i2s_sdi_lrclk_15_16 (i2s_sdi_lrclk_15_16),
      
      .i2s_sdi_1_2   	(i2s_sdi_1_2  ),
      .i2s_sdi_3_4   	(i2s_sdi_3_4  ),
      .i2s_sdi_5_6   	(i2s_sdi_5_6  ),
      .i2s_sdi_7_8   	(i2s_sdi_7_8  ),
      .i2s_sdi_9_10  	(i2s_sdi_9_10 ),
      .i2s_sdi_11_12	(i2s_sdi_11_12),
      .i2s_sdi_13_14	(i2s_sdi_13_14),
      .i2s_sdi_15_16	(i2s_sdi_15_16),
      
      .i2s_aes_sclk	(i2s_aes_sclk),
      .i2s_aes_lrclk_1_2 (i2s_aes_lrclk_1_2),
      .i2s_aes_lrclk_3_4 (i2s_aes_lrclk_3_4),
      .i2s_aes_lrclk_5_6 (i2s_aes_lrclk_5_6),
      .i2s_aes_lrclk_7_8 (i2s_aes_lrclk_7_8),
      .i2s_aes_1_2	(i2s_aes_1_2),
      .i2s_aes_3_4	(i2s_aes_3_4),
      .i2s_aes_5_6	(i2s_aes_5_6),
      .i2s_aes_7_8	(i2s_aes_7_8),
      
      .i2s_sw_out	(i2s_sw_out3),
      .i2s_sw_sclk_out	(i2s_sw_sclk_out3),
      .i2s_sw_lrclk_out (i2s_sw_lrclk_out3),
      .mclk_out         (mclk_out3)
      );

   /***********************************************************/
   // I2S Switch 4
   /***********************************************************/
   
   i2s_sw_SDI_AES  i2s_sw_SDI_AES_inst4
     (
      .i2s_sdi_mclk	   (i2s_sdi_mclk),
      .i2s_aes_mclk	   (i2s_aes_mclk),
     
      .reset_n		   (reset_n),
      .i2s_select	   (i2s_select[31:24]), //from spi
      
      .i2s_sdi_sclk  	   (i2s_sdi_sclk ),
      .i2s_sdi_lrclk_1_2   (i2s_sdi_lrclk_1_2  ),
      .i2s_sdi_lrclk_3_4   (i2s_sdi_lrclk_3_4  ),
      .i2s_sdi_lrclk_5_6   (i2s_sdi_lrclk_5_6  ),
      .i2s_sdi_lrclk_7_8   (i2s_sdi_lrclk_7_8  ),
      .i2s_sdi_lrclk_9_10  (i2s_sdi_lrclk_9_10 ),
      .i2s_sdi_lrclk_11_12 (i2s_sdi_lrclk_11_12),
      .i2s_sdi_lrclk_13_14 (i2s_sdi_lrclk_13_14),
      .i2s_sdi_lrclk_15_16 (i2s_sdi_lrclk_15_16),
      
      .i2s_sdi_1_2   	   (i2s_sdi_1_2  ),
      .i2s_sdi_3_4   	   (i2s_sdi_3_4  ),
      .i2s_sdi_5_6   	   (i2s_sdi_5_6  ),
      .i2s_sdi_7_8         (i2s_sdi_7_8  ),
      .i2s_sdi_9_10  	   (i2s_sdi_9_10 ),
      .i2s_sdi_11_12	   (i2s_sdi_11_12),
      .i2s_sdi_13_14	   (i2s_sdi_13_14),
      .i2s_sdi_15_16	   (i2s_sdi_15_16),
      
      .i2s_aes_sclk	   (i2s_aes_sclk),
      .i2s_aes_lrclk_1_2   (i2s_aes_lrclk_1_2),
      .i2s_aes_lrclk_3_4   (i2s_aes_lrclk_3_4),
      .i2s_aes_lrclk_5_6   (i2s_aes_lrclk_5_6),
      .i2s_aes_lrclk_7_8   (i2s_aes_lrclk_7_8),
      
      .i2s_aes_1_2	   (i2s_aes_1_2),
      .i2s_aes_3_4	   (i2s_aes_3_4),
      .i2s_aes_5_6	   (i2s_aes_5_6),
      .i2s_aes_7_8	   (i2s_aes_7_8),
      
      .i2s_sw_out	   (i2s_sw_out4),
      .i2s_sw_sclk_out	   (i2s_sw_sclk_out4),
      .i2s_sw_lrclk_out    (i2s_sw_lrclk_out4),
      .mclk_out            (mclk_out4)
      );


   
   /***********************************************************/
   // AES out
   /***********************************************************/
   i2s_aes i2s_aes_inst1
     (
      .mclk			(mclk_out1),
      .lrclk			(i2s_sw_lrclk_out1),
      .sclk			(i2s_sw_sclk_out1),
      .i2s			(i2s_sw_out1),
      .u1			(1'b0),     
      .c1			(1'b0),     
      .v1			(1'b0),
      .aes1			(aes_out1),
      .tcb			(),
      .test  			()
      );
   
   i2s_aes i2s_aes_inst2
     (
      .mclk			(mclk_out2),
      .lrclk			(i2s_sw_lrclk_out2),
      .sclk			(i2s_sw_sclk_out2),
      .i2s			(i2s_sw_out2),
      .u1			(1'b0),     
      .c1			(1'b0),     
      .v1			(1'b0),
      .aes1			(aes_out2),
      .tcb			(),
      .test  			()
      );
     
  i2s_aes i2s_aes_inst3
     (
      .mclk			(mclk_out3),
      .lrclk			(i2s_sw_lrclk_out3),
      .sclk			(i2s_sw_sclk_out3),
      .i2s			(i2s_sw_out3),
      .u1			(1'b0),     
      .c1			(1'b0),     
      .v1			(1'b0),
      .aes1			(aes_out3),
      .tcb			(),
      .test  			()
      );
   
   i2s_aes i2s_aes_inst4
     (
      .mclk			(mclk_out4),
      .lrclk			(i2s_sw_lrclk_out4),
      .sclk			(i2s_sw_sclk_out4),
      .i2s			(i2s_sw_out4),
      .u1			(1'b0),     
      .c1			(1'b0),     
      .v1			(1'b0),
      .aes1			(aes_out4),
      .tcb			(),
      .test  			()
      );


   
endmodule // EgressAudio


