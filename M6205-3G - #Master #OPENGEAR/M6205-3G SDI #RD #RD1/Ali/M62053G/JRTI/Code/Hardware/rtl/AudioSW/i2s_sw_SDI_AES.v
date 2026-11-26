//
//
//     I2s switch 
//      
//     Written by: Thane Brown
//     Date      : Sept 30 2010
//

module i2s_sw_SDI_AES
  (
   input wire i2s_sdi_mclk,
   input wire i2s_aes_mclk,
  
   input wire reset_n,
   input wire [7:0] i2s_select,
   
   input wire i2s_sdi_sclk,
   input wire i2s_sdi_lrclk_1_2,
   input wire i2s_sdi_lrclk_3_4,
   input wire i2s_sdi_lrclk_5_6,
   input wire i2s_sdi_lrclk_7_8,
   input wire i2s_sdi_lrclk_9_10,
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
  
   output reg i2s_sw_out,
   output reg i2s_sw_sclk_out,
   output reg i2s_sw_lrclk_out,
   output reg mclk_out
 
   );
   
   wire   i2s_sdi_lrclk_out;
   wire   i2s_sdi_out	;
   wire   i2s_aes_lrclk_out;
   wire   i2s_aes_out	;


   
// when routing audio signals from the sdi video, the clocks will come from the video source
   assign mclk_out = (i2s_select[5]) ?  i2s_sdi_mclk :  i2s_aes_mclk;

   /***********************************************************/
   // i2s_sel_clk
   /***********************************************************/
   i2s_sel_clk i2s_sel_clk_inst
     (
      .reset_n	         (reset_n	      ),     
      .mclk	         (mclk_out	      ),       
      .i2s_sel	         (i2s_select[5]	      ),
                                           
      .i2s_sel_sclkA	 (i2s_sdi_sclk	      ),
      .i2s_sel_lrclkA	 (i2s_sdi_lrclk_out   ),
      .i2s_sel_dataA	 (i2s_sdi_out	      ),
      .i2s_sel_sclkB	 (i2s_aes_sclk	      ),
      .i2s_sel_lrclkB	 (i2s_aes_lrclk_out   ),
      .i2s_sel_dataB	 (i2s_aes_out	      ),
                                         
      .i2s_sel_out	 (i2s_sw_out          ),  
      .i2s_sel_sclk_out  (i2s_sw_sclk_out     ),  
      .i2s_sel_lrclk_out (i2s_sw_lrclk_out    )  
     
      );
		  
   
   /***********************************************************/
   // i2s_sel_1of8
   /***********************************************************/
   i2s_sel_1of8 i2s_sel_1of8_inst
     (
      .reset_n	           (reset_n      	),
                                           
      .i2s_sel_sclk	   (i2s_sdi_sclk	),
      .i2s_sel_lrclk_1_2   (i2s_sdi_lrclk_1_2  	),
      .i2s_sel_lrclk_3_4   (i2s_sdi_lrclk_3_4  	),
      .i2s_sel_lrclk_5_6   (i2s_sdi_lrclk_5_6  	),
      .i2s_sel_lrclk_7_8   (i2s_sdi_lrclk_7_8  	),
      .i2s_sel_lrclk_9_10  (i2s_sdi_lrclk_9_10 	),
      .i2s_sel_lrclk_11_12 (i2s_sdi_lrclk_11_12	),
      .i2s_sel_lrclk_13_14 (i2s_sdi_lrclk_13_14	),
      .i2s_sel_lrclk_15_16 (i2s_sdi_lrclk_15_16	),
                                           
      .i2s_sel	           (i2s_select[2:0]     ),
                                           
      .i2s_sel_1_2         (i2s_sdi_1_2 	),
      .i2s_sel_3_4         (i2s_sdi_3_4 	),
      .i2s_sel_5_6         (i2s_sdi_5_6	        ),
      .i2s_sel_7_8         (i2s_sdi_7_8	        ),
      .i2s_sel_9_10        (i2s_sdi_9_10        ),
      .i2s_sel_11_12	   (i2s_sdi_11_12       ),
      .i2s_sel_13_14	   (i2s_sdi_13_14       ),
      .i2s_sel_15_16	   (i2s_sdi_15_16       ),
                                           
      .i2s_sel_out	   (i2s_sdi_out	        ),  
      .i2s_sel_lrclk_out   (i2s_sdi_lrclk_out   )  
      
   );
   
   /***********************************************************/
   // i2s_sel_1of4
   /***********************************************************/
   i2s_sel_1of4 i2s_sel_1of4_inst
     (
      .reset_n	         (reset_n	    ),
                                         
      .i2s_sel_sclk	 (i2s_aes_sclk	    ),
      .i2s_sel_lrclk_1_2 (i2s_aes_lrclk_1_2 ),
      .i2s_sel_lrclk_3_4 (i2s_aes_lrclk_3_4 ),
      .i2s_sel_lrclk_5_6 (i2s_aes_lrclk_5_6 ),
      .i2s_sel_lrclk_7_8 (i2s_aes_lrclk_7_8 ),
                                          
      .i2s_sel	         (i2s_select[4:3]   ),
                                         
      .i2s_sel_1_2	 (i2s_aes_1_2	    ),
      .i2s_sel_3_4	 (i2s_aes_3_4	    ),
      .i2s_sel_5_6	 (i2s_aes_5_6	    ),
      .i2s_sel_7_8	 (i2s_aes_7_8	    ),
                                         
      .i2s_sel_out	 (i2s_aes_out	    ),  
      .i2s_sel_lrclk_out (i2s_aes_lrclk_out )  
      
   );

 
   
endmodule // i2s_sel_1of8

