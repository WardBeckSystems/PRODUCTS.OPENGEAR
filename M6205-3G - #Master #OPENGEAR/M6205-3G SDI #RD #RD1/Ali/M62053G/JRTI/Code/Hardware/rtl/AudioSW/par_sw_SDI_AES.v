//
//
//     Par switch 
//      
//     Written by: Thane Brown
//     Date      : Nov 15 2010
//

module par_sw_SDI_AES
  (
   input wire pclk,
  
   input wire reset_n,
   input wire [7:0] par_select,
   
   input wire [23:0] par_sdi_Iaudio1, 
   input wire [23:0] par_sdi_Iaudio2, 
   input wire [23:0] par_sdi_Iaudio3, 
   input wire [23:0] par_sdi_Iaudio4, 
   input wire [23:0] par_sdi_Iaudio5, 
   input wire [23:0] par_sdi_Iaudio6, 
   input wire [23:0] par_sdi_Iaudio7, 
   input wire [23:0] par_sdi_Iaudio8, 
   input wire [23:0] par_sdi_Iaudio9, 
   input wire [23:0] par_sdi_Iaudio10,
   input wire [23:0] par_sdi_Iaudio11,
   input wire [23:0] par_sdi_Iaudio12,
   input wire [23:0] par_sdi_Iaudio13,
   input wire [23:0] par_sdi_Iaudio14,
   input wire [23:0] par_sdi_Iaudio15,
   input wire [23:0] par_sdi_Iaudio16,
   
   input wire [23:0] par_aes_Iaudio1, 
   input wire [23:0] par_aes_Iaudio2, 
   input wire [23:0] par_aes_Iaudio3, 
   input wire [23:0] par_aes_Iaudio4, 
   input wire [23:0] par_aes_Iaudio5, 
   input wire [23:0] par_aes_Iaudio6,
   input wire [23:0] par_aes_Iaudio7, 
   input wire [23:0] par_aes_Iaudio8,
   input wire [23:0] par_aes_Iaudio9,

   
   input wire [23:0] par_dolI_Iaudio1, 
   input wire [23:0] par_dolI_Iaudio2, 
   input wire [23:0] par_dolI_Iaudio3, 
   input wire [23:0] par_dolI_Iaudio4, 
   input wire [23:0] par_dolI_Iaudio5, 
   input wire [23:0] par_dolI_Iaudio6,
   
   input wire [23:0] par_sinI_Iaudio1, 
   input wire [23:0] par_sinI_Iaudio2, 
   
   
   output reg [23:0] par_sdi_Eaudio1, 
   output reg [23:0] par_sdi_Eaudio2, 
   output reg [23:0] par_sdi_Eaudio3, 
   output reg [23:0] par_sdi_Eaudio4, 
   output reg [23:0] par_sdi_Eaudio5, 
   output reg [23:0] par_sdi_Eaudio6, 
   output reg [23:0] par_sdi_Eaudio7, 
   output reg [23:0] par_sdi_Eaudio8, 
   output reg [23:0] par_sdi_Eaudio9, 
   output reg [23:0] par_sdi_Eaudio10,
   output reg [23:0] par_sdi_Eaudio11,
   output reg [23:0] par_sdi_Eaudio12,
   output reg [23:0] par_sdi_Eaudio13,
   output reg [23:0] par_sdi_Eaudio14,
   output reg [23:0] par_sdi_Eaudio15,
   output reg [23:0] par_sdi_Eaudio16,
   

   );
   
   wire   par_sdi_lrclk_out;
   wire   par_sdi_out	;
   wire   par_aes_lrclk_out;
   wire   par_aes_out	;


   
// when routing audio signals from the sdi video, the clocks will come from the video source

   /***********************************************************/
   // par_sel_clk
   /***********************************************************/
   par_sel_clk par_sel_clk_inst
     (
      .reset_n	         (reset_n	      ),     
      .mclk	         (mclk_out	      ),       
      .par_sel	         (par_select[5]	      ),
                                           
      .par_sel_sclkA	 (par_sdi_sclk	      ),
      .par_sel_lrclkA	 (par_sdi_lrclk_out   ),
      .par_sel_dataA	 (par_sdi_out	      ),
      .par_sel_sclkB	 (par_aes_sclk	      ),
      .par_sel_lrclkB	 (par_aes_lrclk_out   ),
      .par_sel_dataB	 (par_aes_out	      ),
                                         
      .par_sel_out	 (par_sw_out          ),  
      .par_sel_sclk_out  (par_sw_sclk_out     ),  
      .par_sel_lrclk_out (par_sw_lrclk_out    )  
     
      );
		  
   
   /***********************************************************/
   // par_sel_1of8
   /***********************************************************/
   par_sel_1of8 par_sel_1of8_inst
     (
      .reset_n	           (reset_n      	),
                                           
      .par_sel_sclk	   (par_sdi_sclk	),
      .par_sel_lrclk_1_2   (par_sdi_lrclk_1_2  	),
      .par_sel_lrclk_3_4   (par_sdi_lrclk_3_4  	),
      .par_sel_lrclk_5_6   (par_sdi_lrclk_5_6  	),
      .par_sel_lrclk_7_8   (par_sdi_lrclk_7_8  	),
      .par_sel_lrclk_9_10  (par_sdi_lrclk_9_10 	),
      .par_sel_lrclk_11_12 (par_sdi_lrclk_11_12	),
      .par_sel_lrclk_13_14 (par_sdi_lrclk_13_14	),
      .par_sel_lrclk_15_16 (par_sdi_lrclk_15_16	),
                                           
      .par_sel	           (par_select[2:0]     ),
                                           
      .par_sel_1_2         (par_sdi_1_2 	),
      .par_sel_3_4         (par_sdi_3_4 	),
      .par_sel_5_6         (par_sdi_5_6	        ),
      .par_sel_7_8         (par_sdi_7_8	        ),
      .par_sel_9_10        (par_sdi_9_10        ),
      .par_sel_11_12	   (par_sdi_11_12       ),
      .par_sel_13_14	   (par_sdi_13_14       ),
      .par_sel_15_16	   (par_sdi_15_16       ),
                                           
      .par_sel_out	   (par_sdi_out	        ),  
      .par_sel_lrclk_out   (par_sdi_lrclk_out   )  
      
   );
   
   /***********************************************************/
   // par_sel_1of4
   /***********************************************************/
   par_sel_1of4 par_sel_1of4_inst
     (
      .reset_n	         (reset_n	    ),
                                         
      .par_sel_sclk	 (par_aes_sclk	    ),
      .par_sel_lrclk_1_2 (par_aes_lrclk_1_2 ),
      .par_sel_lrclk_3_4 (par_aes_lrclk_3_4 ),
      .par_sel_lrclk_5_6 (par_aes_lrclk_5_6 ),
      .par_sel_lrclk_7_8 (par_aes_lrclk_7_8 ),
                                          
      .par_sel	         (par_select[4:3]   ),
                                         
      .par_sel_1_2	 (par_aes_1_2	    ),
      .par_sel_3_4	 (par_aes_3_4	    ),
      .par_sel_5_6	 (par_aes_5_6	    ),
      .par_sel_7_8	 (par_aes_7_8	    ),
                                         
      .par_sel_out	 (par_aes_out	    ),  
      .par_sel_lrclk_out (par_aes_lrclk_out )  
      
   );

 
   
endmodule // par  _sel_1of8

