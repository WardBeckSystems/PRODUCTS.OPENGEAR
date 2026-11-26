/*
 * brief     Top level verilog code for 
 *            3G-SDI Embedded Audio Processor with Dolby E/AC-3 Decoding
 *       
 * author Thane Brown
 * date   Sept 30 2010
 * 
 */

module AES_Test
  (
   ///ICS662 on BANK 2
   output reg ICS662_SEL3,      // elect for DET1001
   output reg ICS662_SEL2,
   output reg ICS662_SEL1,
   output reg ICS662_SEL0,
   output reg ICS662_REF_IN,
   input wire ICS662_HDCLK,
   
   ///BANK 3 Receiver
   input wire RECEIVER_AMCLK,
   output reg RECEIVER_SDO_EN,
   input wire RECEIVER_RC_BYP_N,
   output reg RECEIVER_SDIN,
   output reg RECEIVER_SCLK,
   output reg RECEIVER_CS_N,
   output reg RECEIVER_AUDIO_EN,
   output reg RECEIVER_RESET_N,
   output reg RECEIVER_STANDBY,
   output reg RECEIVER_IPROC_EN,
   input wire RECEIVER_SMTPE_BYPASS,
   output reg RECEIVER_20BIT_10BIT,
   output reg RECEIVER_TIM_861,
   output reg RECEIVER_SW_EN,
   input wire RECEIVER_DVB_ASI,	      
   input wire RECEIVER_SDOUT_TDO,
   input wire RECEIVER_AOUT_1_2,
   input wire RECEIVER_AOUT_3_4,
   input wire RECEIVER_AOUT_5_6,
   input wire RECEIVER_AOUT_7_8,
   input wire RECEIVER_ACLK,
   input wire RECEIVER_WCLK,
   
   ///BANK4 
   input wire [19:0] RECEIVER_DOUT,
   input wire [5:0]  RECEIVER_STAT,	      
   input wire        RECEIVER_PCLK_PLL,	      
   
   ///BANK 5 Meta, LED, GPIO, AES
   
   output reg FPGA_AES_OUT1,
   output reg FPGA_AES_OUT2,
   output reg FPGA_AES_OUT3,
   output reg FPGA_AES_OUT4,
   input wire FPGA_LED_CLK,	      
   input wire FPGA_LED_DATA,	      
   input wire FPGA_LED_ST,
   output reg FPGA_LED_1,	      
   output reg LED0,
   output reg LED1,
   output reg LED2,
   output reg LED3,
   output reg LED4,
   output reg LED5,
   output reg LED6,
   output reg LED7,
   output reg LED8,
   output reg LED9,
   output reg LED10,
   output reg LED11,
   output reg TP1,
   output reg TP2,
   output reg TP3,
   output reg TP4,
   output reg TP5,
   output reg TP6,
   output reg TP7, 
   
   output reg CS8416_AES1,
   output reg CS8416_AES2, 
   //input reg CS8416_OUT1, //not neccessary input tristated
   input reg CS8416_CLK1,
   input reg CS8416_IN1,
   input reg CS8416_OUT2,
   output reg AT90_FPGA0, //cdout2 to atmel
   output reg CS8416_CLK2,
   output reg CS8416_IN2,
   
   input reg AD1895_SDATA_IN1,
   input reg AD1895_SDATA_IN2,
   input reg AD1895_LRCLK_IN1,
   input reg AD1895_LRCLK_IN2,
   input reg AD1895_SCLK_IN1,
   input reg AD1895_SCLK_IN2,
   input reg AD1895_SDATA1_O,
   input reg AD1895_SDATA2_O,
   output reg AD1895_SCLK1_O,
   output reg AD1895_SCLK2_O,
   output reg AD1895_LRCLK1_O,
   output reg AD1895_LRCLK2_O,
   output reg AD1895_BYPASS_1,
   output reg AD1895_BYPASS_2,
   output reg AD1895_MCLK1_IN,
   output reg AD1895_MCLK2_IN,
   input reg AD1895_MCLK1_OUT,
   input reg AD1895_MCLK2_OUT,
   
   ///BANK 6 Serializer
   output reg        SERIALIZER_F,
   output reg        SERIALIZER_V,
   output reg        SERIALIZER_H,
   output reg        SERIALIZER_CS_N,
   output reg        SERIALIZER_SDIN,
   output reg        SERIALIZER_SCLK,
   output reg        SERIALIZER_RESET_N,
   output reg        SERIALIZER_STANDBY,
   output reg        SERIALIZER_TIM_861,
   output reg        SERIALIZER_SMPTE_BYPASS_N,
   output reg        SERIALIZER_DVB_ASI,
   output reg        SERIALIZER_SEL0,
   output reg        SERIALIZER_SEL1,
   output reg        SERIALIZER_IOPROC,
   output reg        SERIALIZER_20BIT_10BIT,
   output reg        SERIALIZER_SDO_EN,
   output reg        SERIALIZER_DETECT_TRS,
   output reg        SERIALIZER_ANC_BLANK,
   output reg [19:0] SERIALIZER_DIN,
   output reg        SERIALIZER_PCLK,
   
   input wire        SERIALIZER_SDOUT,
   input wire        SERIALIZER_LOCKED,
   
   ///BANK 7 VCO MICRO PLL1705 CAN
   
    
	input wire AT90_FPGA1, // PLO TEMP STATUS OF SERIALIZER A/B
	output wire AT90_FPGA2, // serial communication to daughter board
	
	input wire FPGA_RESET_N,    //GLOBAL RESET
   
   input wire VCO_OUT1,
   output reg VCO_DN1,
   output reg VCO_UP1,  
   
   output reg CBL_EQ_MUTE,    
   output reg CBL_EQ_BYPASS,
   input wire CBL_EQ_CD_N,
   
   input wire PLL1705_AUDIO_CLOCK,
   output reg PLL1705_XT1,
   
   input wire FPGA_OUT1_RX,
   input wire FPGA_OUT2_RX,
   
   //output reg [63:0] stupid,
 
   input wire CAN_DRV_TX,  // input for debug only		
   input wire CAN_DRV_RX,
   input wire CAN_DRV_TX_EN_N,  // input for debug only
   
   //BANK 8 DTS
   
   output reg  DOLBY_RESET,
   output reg  DOLBY_MAP0,
   output reg  DOLBY_MAP1,
   output reg  DOLBY_PME,
   output reg  DOLBY_PRG0,
   output reg  DOLBY_PRG1,	      
   output reg  DOLBY_PRG2,
   output reg  DOLBY_PDN,
   output reg  DOLBY_ACS,
   output reg  DOLBY_DLM0,
   output reg  DOLBY_DLM1,
   output reg  DOLBY_DLM2,
   output reg  DOLBY_PLE,
   output reg  DOLBY_PLS,
   output reg  DOLBY_PGP,
   input  wire DOLBY_DADA,
   input  wire DOLBY_DADB,	      
   output reg  DOLBY_EAD,
   output reg  DOLBY_EAFS,
   output reg  DOLBY_EABC,
   //input  wire DOLBY_DADM,
   input  wire DOLBY_DADC,
   output reg  DOLBY_DAFS,
   input  wire DOLBY_DADD,
   output reg  DOLBY_DABC,
   //input  wire DOLBY_MSD,
   //input  wire DOLBY_MSFS,
   //input  wire DOLBY_MSBC,
   input  wire DOLBY_META_IN,
   //output reg  DOLBY_SYNC,
	
	output reg META_AUX, //Ali-Add
	
   input wire  DOLBY_ERR
   
   );
   
   assign CBL_EQ_MUTE   = 1'b0;
   assign CBL_EQ_BYPASS = 1'b0;
      
   wire   pclk;
   wire [10:0] 	video_line;
	wire [10:0]		video_line_3g;
	reg  [10:0]		video_line_out;
   wire [9:0] 	audio_hanc_y;
   wire [9:0] 	audio_hanc_c;
   wire [9:0] 	video_line_SD;
   wire [9:0] 	sd_hd_out_c;
   wire [9:0] 	sd_hd_out_y;   
   wire 	fpga_reset_n;
   wire 	fpga_reset_pclk_n;
   wire 	fpga_reset_n_mh;  // in between two flops used to metastable harden the reset pin
   wire 	fpga_reset_pclk_n_mh; // in between two flops used to metastable harden the reset pin 
   wire 	serializer_pll_locked;
   wire 	SERIALIZER_PHASE1;
   wire 	SERIALIZER_PHASE2;
   wire 	hanc_switch_HD;
   
   
   
   
   reg  [9:0] 	y_data_in;        // half of the RECEIVER_DOUT bus 
   reg  [9:0] 	c_data_in;        // half of the RECEIVER_DOUT bus 
   wire [9:0] 	y_data_out;       // half of the RECEIVER_DOUT bus 
   wire [9:0] 	c_data_out;       // half of the RECEIVER_DOUT bus
   wire [7:0] 	audio_aes;	       // defines where aes outputs get there audio   
   wire [7:0] 	audio_sdi;	       // defines where aes outputs get there audio 
   wire [7:0] 	audio_dolby;      // defines where dolby outputs get there audio     
   wire [7:0] 	dialnorm_dolby;   // tells the Dolby card weather to use dialague normalization
   wire [7:0] 	sel_dolby;	       
   wire [31:0] 	audioFormat;      // comes from video stream, defines audio as PCM, DolbyD, Dolby E
   wire [7:0] 	dolby_stat;
   wire [31:0] 	i2s_select;
   wire [10:0] 	videoLineNum;
   wire         lock_720;
   wire         fr50_lock;
   wire         det_1001;
   reg          det_1001out1;
   reg          det_1001out2;

   reg [9:0] 	y_data_outPM;
   reg [9:0] 	c_data_outPM;
   reg [9:0] 	y_data_outE;
   reg [9:0] 	c_data_outE;
   
   
   reg [23:0] 	audio1I ;
   reg [23:0] 	audio2I ;
   reg [23:0] 	audio3I ;
   reg [23:0] 	audio4I ;
   reg [23:0] 	audio5I ;
   reg [23:0] 	audio6I ;
   reg [23:0] 	audio7I ;
   reg [23:0] 	audio8I ;
   reg [23:0] 	audio9I ;
   reg [23:0] 	audio10I;
   reg [23:0] 	audio11I;
   reg [23:0] 	audio12I;
   reg [23:0] 	audio13I;
   reg [23:0] 	audio14I;
   reg [23:0] 	audio15I;
   reg [23:0] 	audio16I;
   
   reg [23:0] 	audio1E ;
   reg [23:0] 	audio2E ;
   reg [23:0] 	audio3E ;
   reg [23:0] 	audio4E ;
   reg [23:0] 	audio5E ;
   reg [23:0] 	audio6E ;
   reg [23:0] 	audio7E ;
   reg [23:0] 	audio8E ;
   reg [23:0] 	audio9E ;
   reg [23:0] 	audio10E;
   reg [23:0] 	audio11E;
   reg [23:0] 	audio12E;
   reg [23:0] 	audio13E;
   reg [23:0] 	audio14E;
   reg [23:0] 	audio15E;
   reg [23:0] 	audio16E;
	   
    
   ///**********************************************************************
   /// fpga_reset_n is the meta stable hardened reset for the fpga
   /// FPGA_RESET_N is the asynchronous reset
   /// RECEIVER_PCLK is not free running it is devived from the video stream
   /// all functions will go into reset asynchronously when FPGA_RESET_N is aserted
   /// functions that require RECEIVER_PCLK will not come out of reset until RECEIVER_PCLK is present
   /// Functions will come out of reset scynchronously
   ///***********************************************************************
   always @(posedge VCO_OUT1 or negedge FPGA_RESET_N) begin   // metastable harden the the reset
      if (FPGA_RESET_N == 0) begin             
	 fpga_reset_n    <= 1'b0; 
      end else begin 
	 fpga_reset_n_mh <= FPGA_RESET_N;
 	 fpga_reset_n    <= fpga_reset_n_mh;  
      end
   end
   
  always @(posedge pclk or negedge FPGA_RESET_N) begin   // metastable harden the the reset
          if (FPGA_RESET_N == 0) begin             
	     fpga_reset_pclk_n    <= 1'b0; 
	  end else begin 
	     fpga_reset_pclk_n_mh <= FPGA_RESET_N;
 	     fpga_reset_pclk_n    <= fpga_reset_pclk_n_mh;  
	  end
  end   

 
   wire PLL_OUT;
   reg [7:0] count_out;
   
   always @(posedge PLL_OUT or negedge FPGA_RESET_N) begin
      if (FPGA_RESET_N == 0) begin             
	 count_out    <= 8'h00; 
      end else begin 
	 count_out <= count_out +1;
	 
      end
   end

   assign pclk = RECEIVER_PCLK_PLL;
   assign SERIALIZER_PCLK = RECEIVER_PCLK_PLL;
	//assign SERIALIZER_RESET_N = 1'b1;
	//assign RECEIVER_RESET_N = 1'b1;

   // or
   /// call serializer_pll  Altera mega wizzard generated PLL 
   /*
   serializer_pll serializer_pll_inst
     (
      .inclk0   (RECEIVER_PCLK_PLL),
      .c0       (PLL_OUT ),
      .c1       (/*pclk),
      //.c2       (pclk_4),     // pclk divided by 4 to be used by the 1001 detection circtui     
      //.locked   (serializer_pll_locked)
     // );/*
  
   ///call det1001 to determine if the frane rate is non integer
   /*
   det1001 det1001_inst
     (
      .refclk     (VCO_OUT1),   // comes from external oscillator
      .pclk       (pclk_4  ),
      .out1       (det_1001),
      .out2       (        )
      );*/

   /// metastable harden video inputs. Second flop is in IngressVideo
   always @(posedge pclk or negedge fpga_reset_pclk_n) begin 
      if (fpga_reset_pclk_n == 0) begin              // except or reset_n
	 //reset state
         y_data_in[9:0] <= 10'h0;
	 c_data_in[9:0] <= 10'h0;
	 SERIALIZER_DIN[19:0] <= 20'h0;
	 
      end else begin 
	 if (loopback == 1'b1) begin                      
	    //loopback mode
	    SERIALIZER_DIN[19:0] <= RECEIVER_DOUT[19:0]; 
	    SERIALIZER_F         <= RECEIVER_STAT[2];
	    SERIALIZER_V         <= RECEIVER_STAT[1];
	    SERIALIZER_H         <= RECEIVER_STAT[0];
	    SERIALIZER_SEL1      <= RECEIVER_STAT[5];
	    SERIALIZER_SEL0      <= RECEIVER_STAT[4];
	    
	 end else  begin
	    // out of reset ( mission mode)
	    SERIALIZER_F         <= RECEIVER_STAT[2];
	    SERIALIZER_V         <= RECEIVER_STAT[1];
	    SERIALIZER_H         <= RECEIVER_STAT[0];    
	    SERIALIZER_SEL1      <= RECEIVER_STAT[5];
	    SERIALIZER_SEL0      <= RECEIVER_STAT[4];
	    //lpm dff  inst 4
	    y_data_in[9:0] <= RECEIVER_DOUT[19:10]; // these signals are flopped again in the module that uses them
	    //lpm dff  inst 3	 
	    c_data_in[9:0] <= RECEIVER_DOUT[9:0];
	    //lpm dff  inst 25
	    SERIALIZER_DIN[19:10] <= sd_hd_out_y ; //y_data_out[9:0];
	    //lpm dff  inst 9
	    SERIALIZER_DIN[9:0]   <= sd_hd_out_c ; //c_data_out[9:0];	 
	 end // else: !if(loopback == 1'b1)
      end // else: !if(fpga_reset_n == 0)
  end // always @ (posedge RECEIVER_PCLK or negedge fpga_reset_n)

   
   /***********************************************************/
   // tourists
   /***********************************************************/
   
   assign VCO_DN1 = 1'b0;
   assign VCO_DN2 = 1'b0;
   assign VCO_UP1 = 1'b0;
   assign VCO_UP2 = 1'b0;
   assign RECEIVER_SCLK   = FPGA_LED_CLK;
   assign SERIALIZER_SCLK = FPGA_LED_CLK;
   
     
   //assign ICS662_REF_IN = pclk;


   /***********************************************************/
   // assigns
   /***********************************************************/
   assign sd_hd                  = RECEIVER_STAT[4];
   assign RECEIVER_20BIT_10BIT   = ~sd_hd;
   assign SERIALIZER_20BIT_10BIT = ~sd_hd;
 
   wire   i2s_1_2;
   
    
   always @(posedge RECEIVER_ACLK or negedge FPGA_RESET_N) begin  
      if (FPGA_RESET_N == 0) begin             
	 i2s_1_2    <= 1'b0; 
      end else begin 
	 i2s_1_2    <= RECEIVER_AOUT_1_2;
      end
   end


   /***********************************************************/
   // ingress audio											   /
   /***********************************************************/
   reg [23:0] aes1a_out_node, aes1b_out_node, aes2a_out_node, aes2b_out_node;
   reg [23:0]aes1a_src_out_node, aes1b_src_out_node, aes2a_src_out_node, aes2b_src_out_node;
   reg [7:0] aes1_aes2_status_node;
   
   assign CS8416_AES1 = FPGA_OUT1_RX;
   assign CS8416_AES2 = FPGA_OUT2_RX;
   
   assign AT90_FPGA0 = CS8416_OUT2; 
   assign CS8416_CLK2 = CS8416_CLK1;
   assign CS8416_IN2 = CS8416_IN1;
   
   assign AD1895_BYPASS_1 = 1'b0;
   assign AD1895_BYPASS_2 = 1'b0;
   //assign AD1895_MCLK1_IN = PLL1705_AUDIO_CLOCK;
   //assign AD1895_MCLK2_IN = PLL1705_AUDIO_CLOCK;
   
   assign AD1895_SCLK1_O = i2s_sdi_sclk;    //  following CLKs for AD1895 sample
   assign AD1895_SCLK2_O = i2s_sdi_sclk;    //  rate conversion
   assign AD1895_LRCLK1_O = i2s_sdi_lrclk;  //
   assign AD1895_LRCLK2_O =i2s_sdi_lrclk;	//
   
   ingressaudio_lj_to_par ingressaudio_lj_to_par_inst
   (
		.lrclk		(i2s_sdi_lrclk),
		.sclk		(i2s_sdi_sclk),
		//.ext_aes1	(AD1895_SDATA_IN1),
		//.ext_lrclk1	(AD1895_LRCLK_IN1), 
		//.ext_sclk1	(AD1895_SCLK_IN1),
		
		//.ext_aes2	(AD1895_SDATA_IN2),
		//.ext_lrclk2	(AD1895_LRCLK_IN2),
		//.ext_sclk2	(AD1895_SCLK_IN2),
      
		//.aes1a_out	(aes1a_out_node[23:0]), // temp plo for testing
		//.aes1b_out	(aes1b_out_node[23:0]), // temp plo for testing

		//.aes2a_out	(aes2a_out_node[23:0]),
		//.aes2b_out	(aes2b_out_node[23:0]),
		
		.ext_lj_aes1	(AD1895_SDATA_IN1),	// left justified audio to parallel audio conversion
		.ext_lj_lrclk1	(AD1895_LRCLK_IN1),
		.ext_lj_sclk1	(AD1895_SCLK_IN1),
	
		.ext_lj_aes2	(AD1895_SDATA_IN2),	// left justified audio to parallel audio conversion
		.ext_lj_lrclk2	(AD1895_LRCLK_IN2),
		.ext_lj_sclk2	(AD1895_SCLK_IN2),
	
		.ljtopar_aes1a_out	(aes1a_out_node[23:0]),
		.ljtopar_aes1b_out	(aes1b_out_node[23:0]),
		.ljtopar_aes2a_out	(aes2a_out_node[23:0]),
		.ljtopar_aes2b_out	(aes2b_out_node[23:0]),
		
		.ext_aes1_src	(AD1895_SDATA1_O),
		.ext_aes2_src	(AD1895_SDATA2_O),
		.aes1a_src_out	(aes1a_src_out_node[23:0]), // plo temp
		.aes1b_src_out	(aes1b_src_out_node[23:0]), // plo temp
		.aes2a_src_out	(aes2a_src_out_node[23:0]),
		.aes2b_src_out	(aes2b_src_out_node[23:0]),
		
		.aes1_aes2_status	(aes1_aes2_status_node[7:0])
	);
		
   /***********************************************************/
   // Ingress_Video
   /***********************************************************/
   
   wire  	     i2s_sdi_mclk;
   wire              h_blank;	     
   wire              v_blank;	     
   wire [3:0] 	     group_det_hd;
   reg  [9:0] 	     audio_hanc_SD;
   reg  [9:0] 	     video_data_out;
   wire [9:0] 	     y_data_dec_HD;
   wire [9:0] 	     c_data_dec_HD;
   wire              h_switch_SD;
   wire              horizontal;
   wire              PAL_lock;
   wire              c;
   wire              z;
	reg [15:0]	audio_present_sd;
	reg lock720_node;
	reg eav_hd_node;
	

 /// Call to IngressVideo module.  This module takes in SDI video and outputs Y, C, and AUDIO
 IngressVideo IngressVideo_inst
   (
    //.stupid                (stupid[63:0]  ),
	 .stupid                (  ),
    .pclk                  (pclk          ),
    .y_data_in             (y_data_in[9:0]),
    .c_data_in             (c_data_in[9:0]),
   
    .RECEIVER_STAT         (RECEIVER_STAT[5:0]   ),
    .RECEIVER_SMTPE_BYPASS (RECEIVER_SMTPE_BYPASS),
    .RECEIVER_RC_BYP_N     (RECEIVER_RC_BYP_N    ),
    
    .fpga_reset_n          (fpga_reset_pclk_n  ),                 
    .mclk                  (PLL1705_AUDIO_CLOCK),
    
    .video_data_out        (video_data_out[9:0]),
    .y_data_dec_HD         (y_data_dec_HD[9:0]) ,     
    .c_data_dec_HD         (c_data_dec_HD[9:0]) ,     

    .videoLineNum          (videoLineNum),
    .h_blank               (h_blank),
    .v_blank               (v_blank),
    .audio_hanc_SD         (audio_hanc_SD[9:0]),
    .hanc_switch_SD        (hanc_switch_SD),
  
    .group_det_hd          (group_det_hd[3:0]), 
     
    .i2s_sdi_mclk  	   (/*i2s_sdi_mclk*/ ),
    .i2s_sdi_sclk  	   (i2s_sdi_sclk ),
    .i2s_sdi_lrclk         (i2s_sdi_lrclk ),
    
    .audio1 		   (audio1I[23:0]),
    .audio2 		   (audio2I[23:0]),
    .audio3 		   (audio3I[23:0]),
    .audio4 		   (audio4I[23:0]),
    .audio5 		   (audio5I[23:0]),
    .audio6 	    	(audio6I[23:0]),
    .audio7 		   (audio7I[23:0]),
    .audio8 		   (audio8I[23:0]),
    .audio9 		   (audio9I[23:0]),
    .audio10		   (audio10I[23:0]),
    .audio11		   (audio11I[23:0]),
    .audio12		   (audio12I[23:0]),
    .audio13		   (audio13I[23:0]),
    .audio14		   (audio14I[23:0]),
    .audio15		   (audio15I[23:0]),
    .audio16		   (audio16I[23:0]),
    
    .fr24_lock             (fr24_lock         ),
    .fr25_lock             (fr25_lock         ),
    .fr30_lock             (fr30_lock         ),
    .fr50_lock             (fr50_lock         ),
    .fr60_lock             (fr60_lock         ),
    .lock_1080             (lock_1080         ),
    .lock_720              (lock_720	       ),
    .h_switch_SD           (h_switch_SD       ),
    .horizontal            (horizontal        ),
    .PAL_lock              (PAL_lock          ),
 
    .hanc_switch_HD        (hanc_switch_HD    ),
    .hblanking_HD	   (hblanking_HD      ),
    .video_line  	   (video_line[10:0]  ),
	 .video_line_3g	(video_line_3g[10:0]		 ),
    .meta_flag             (meta_flag         ),
    .video_line_SD         (video_line_SD[9:0]),
    .c                     (c                 ),
    .z                     (z                 ),
	 .audioFormat           (audioFormat[31:0]), // audio format
	 .chan_det_sd				(audio_present_sd[15:0]),
	 .eav_hd			   (eav_hd_node)
	
    );
	 
	 assign lock720_node = (detSel2)? 1'b1 : lock_720;
//Ali-Rem	 assign video_line_out[10:0] = (lock_3g)? video_line_3g[10:0] : video_line[10:0];
	 assign video_line_out[10:0] = video_line_3g[10:0];
   // end of IngressVideo

   /***********************************************************/
   // mclkSync - synchronize mclk to pclk
   /***********************************************************/

   assign 	     ICS662_SEL0 = 1'b1;
   assign 	     ICS662_SEL1 = 1'b1;
   assign 	     ICS662_SEL2 = 1'b1;
   //assign 	     ICS662_SEL3 = det_1001_out;
   //assign ICS662_SEL3  = (detSel2)? det_1001out1 : det_1001out2; // plo to accomodate lock3g switch detsel2 to egress core
	assign ICS662_SEL3 = detSel1;
   assign det_1001out1 = (detSel1)? 1'b1         : 1'b0;         //
   assign det_1001out2 = (detSel1)? ~det_1001    : det_1001;     //

 /// mclkSync schronizes the mclk to the video clock  
   mclkSync mclkSync_inst
     (
      .reset_n       (FPGA_RESET_N),
      .pclk          (pclk),
      .ICS662_HDCLK  (ICS662_HDCLK),
      .sel0          (RECEIVER_STAT[4]),
      .sel1          (RECEIVER_STAT[5]),
      .PLL1705_XT1   (PLL1705_XT1),
      .ICS662_REF_IN (ICS662_REF_IN)
      );
   
   wire   audioPLL;
   wire   audioClock;
   wire [3:0] audioCounter; 
   
   /*
   audioPLL audioPLL_inst
     (
      .inclk0 (ICS662_HDCLK), // 27MHz clk
      .c0     (audioPLL)
      );*/
   
   always @( posedge audioPLL or negedge fpga_reset_n) begin
      if (fpga_reset_n == 1'b0) begin
	 audioCounter <= 4'h0;
      end else begin
	 if (audioCounter >= 4'h9) begin
	    audioCounter <= 4'h0;
	    audioClock <= ~audioClock;
	 end else begin
	    audioCounter <= audioCounter + 1'b1;
	 end
      end
   end // always @ ( posedge audioPLL or negedge reset_n)
   
   
  
   
   /***********************************************************/
   // AES out
   /***********************************************************/
   wire i2s_sdi_sclk_1_2;
   wire i2s_sdi_lrclk_1_2;
   wire i2s_sdi_1_2;
   
  

   /// call parallel audio to AES egress   
   I2S_48_par_ser_reva I2S_48_par_ser_reva_inst12
     (
      .data       (i2s_sdi_1_2),
      .lrclk_out  (i2s_sdi_lrclk_1_2),
      .sclk_out   (i2s_sdi_sclk_1_2),
      .lrclk      (i2s_sdi_lrclk),
      .sclk       (i2s_sdi_sclk),
      .audio1     (audio1E[23:0]),
      .audio2     (audio2E[23:0])
      );
   
   /// call parallel audio to AES egress   
   I2S_48_par_ser_reva I2S_48_par_ser_reva_inst34
     (
      .data       (i2s_sdi_3_4),
      .lrclk_out  ( ),
      .sclk_out   ( ),
      .lrclk      (i2s_sdi_lrclk),
      .sclk       (i2s_sdi_sclk),
      .audio1     (audio3E[23:0]),
      .audio2     (audio4E[23:0])
      );
   
   /// call parallel audio to AES egress   
   I2S_48_par_ser_reva I2S_48_par_ser_reva_inst56
     (
      .data       (i2s_sdi_5_6),
      .lrclk_out  ( ),
      .sclk_out   ( ),
      .lrclk      (i2s_sdi_lrclk),
      .sclk       (i2s_sdi_sclk),
      .audio1     (audio5E[23:0]),
      .audio2     (audio6E[23:0])
      );  
   
   /// call parallel audio to AES egress   
   I2S_48_par_ser_reva I2S_48_par_ser_reva_inst78
     (
      .data       (i2s_sdi_7_8),
      .lrclk_out  ( ),
      .sclk_out   ( ),
      .lrclk      (i2s_sdi_lrclk),
      .sclk       (i2s_sdi_sclk),
      .audio1     (audio7E[23:0]),
      .audio2     (audio8E[23:0])
		
		
      );  
   

   // i2s to aes x4			  
   i2sx4_aes i2sx4_aes_inst
     (
      .mclk (PLL1705_AUDIO_CLOCK), //(i2s_sdi_mclk),
      .lrclk(i2s_sdi_lrclk_1_2),
      .sclk (i2s_sdi_sclk_1_2), // invert ????
      .i2s1 (i2s_sdi_1_2),
      .i2s2 (i2s_sdi_3_4),
      .i2s3 (i2s_sdi_5_6),
      .i2s4 (i2s_sdi_7_8),
      .u1   (u),
      .c1   (c),
      .v1   (1'b0),
      .aes1 (FPGA_AES_OUT4), //plo reversed with aes4 to correct mapping to aes output
      .aes2 (FPGA_AES_OUT2),
      .aes3 (FPGA_AES_OUT3),
      .aes4 (FPGA_AES_OUT1), //plo reversed with aes1 to correct mapping to aes output
      .tcb  (),
      .test ()
      );

   
   /***********************************************************/
   // SPI connection to micro controles all registers inside the FPGA
   /***********************************************************/
  
   assign RECEIVER_SCLK   = FPGA_LED_CLK;
   assign SERIALIZER_SCLK = FPGA_LED_CLK;

   reg   detSel1;
   reg   detSel2;
	reg	lock50;
	reg 	lock_3g;
	reg	aes_out_sel;
	reg [7:0] line_std_xlnx;
	reg [7:0] dts_upmix;
	reg update_done_node;
	wire [7:0] AESvolume;
  
   /// call spi interface, controles all registers inside the FPGA 
   spi spi1
     (
      .sclk         (FPGA_LED_CLK),
      .sdin         (FPGA_LED_DATA),
      .cs           (FPGA_LED_ST),
      .gs2962_sdout (SERIALIZER_SDOUT),
      .gs2970_sdout (RECEIVER_SDOUT_TDO),
     
      .reset_n      (fpga_reset_n),
      
      .sdout        (FPGA_LED_1),
      
      .gs2962_cs    (SERIALIZER_CS_N),	 
      .gs2970_cs    (RECEIVER_CS_N),
      .gs2962_sdin  (SERIALIZER_SDIN),	 
      .gs2970_sdin  (RECEIVER_SDIN),
      .gs2962_sclk  (),
      .gs2970_sclk  (),

      .led11        (),
      .led10        (LED10),
      .led9         (LED9),
      .led8         (LED8),  
      .led7         (LED7),
      .led6         (LED6),
      .led5         (LED5), 
      .led4         (LED4),
      .led3         (LED3),
      .led2         (LED2),
      .led1         (LED1), 
      .led0         (LED0),

      .SERIALIZER_STANDBY        (SERIALIZER_STANDBY    ),
      .SERIALIZER_TIM_861   	 (SERIALIZER_TIM_861    ),
      .SERIALIZER_20BIT_10BIT	 (),
      .SERIALIZER_DETECT_TRS	 (SERIALIZER_DETECT_TRS	),
      .SERIALIZER_DVB_ASI   	 (SERIALIZER_DVB_ASI   	),
      .SERIALIZER_SEL0      	 (/*SERIALIZER_SEL0*/ 	),
      .SERIALIZER_SEL1      	 (/*SERIALIZER_SEL1*/  	),
      .SERIALIZER_SDO_EN    	 (SERIALIZER_SDO_EN    	),
      .SERIALIZER_ANC_BLANK 	 (SERIALIZER_ANC_BLANK 	),
      .SERIALIZER_IOPROC    	 (SERIALIZER_IOPROC    	),
      .SERIALIZER_RESET_N    	 (SERIALIZER_RESET_N   	),
		//.SERIALIZER_RESET_N    	 (),
	 
      .SERIALIZER_PHASE1    	 (SERIALIZER_PHASE1    	),
      .SERIALIZER_PHASE2    	 (SERIALIZER_PHASE2    	),
                           	                      	 
      .RECEIVER_SDO_EN	  	 (RECEIVER_SDO_EN	),  
      .RECEIVER_AUDIO_EN	 (RECEIVER_AUDIO_EN 	),
      .RECEIVER_STANDBY	  	 (RECEIVER_STANDBY	),  
      .RECEIVER_IPROC_EN	 (RECEIVER_IPROC_EN 	),
      .RECEIVER_20BIT_10BIT 	 (),
      .RECEIVER_TIM_861	  	 (RECEIVER_TIM_861	),  
      .RECEIVER_SW_EN	  	 (RECEIVER_SW_EN	),
      .RECEIVER_DVB_ASI	  	 (RECEIVER_DVB_ASI	),

      .RECEIVER_RESET_N	  	 (RECEIVER_RESET_N	),
		//.RECEIVER_RESET_N	  	 (),
		
      .CS8416_SEL2               (/*CS8416_SEL2 */          ),
  

      .loopback         (loopback),
      .powerMeter       (powerMeter),
      .detSel1          (detSel1   ),
      .detSel2          (detSel2   ),
      .audio_aes        (audio_aes[7:0]),
      .audio_sdi        (audio_sdi[7:0]),
      .audio_dolby      (audio_dolby[7:0]),
      .dialnorm_dolby   (dialnorm_dolby[7:0]),
      .sel_dolby        (sel_dolby[7:0]),
      .dolby_stat       (DOLBY_ERR),
      .audioFormat      (audioFormat[31:0]),
      .AESvolume        (AESvolume[7:0]),

      .i2s_select       (i2s_select[31:0]),
      .video_xlnx_hdemb	(line_std_xlnx[7:0]	),
	  .control_status	(update_done_node),
    
      .sd_hd            (),
      .hd_lock          (),
      .lock59           (),
		.lock50				(lock50),
		.lock_3g				(lock_3g),
		.audio_present		(group_det_hd[3:0]),
		.aes_out_sel		(aes_out_sel),
		.dts_upmix			(dts_upmix[7:0]),
		.audio_present_sd (audio_present_sd[15:0]),
	  
	  // AUDIO SWITCHING
	  .ch1_sel			(sel_paraudio1_node),
	  .ch2_sel			(sel_paraudio2_node),
	  .ch3_sel			(sel_paraudio3_node),
	  .ch4_sel			(sel_paraudio4_node),
	  .ch5_sel			(sel_paraudio5_node),
	  .ch6_sel			(sel_paraudio6_node),
	  .ch7_sel			(sel_paraudio7_node),
	  .ch8_sel			(sel_paraudio8_node),
	  .ch9_sel			(sel_paraudio9_node),
	  .ch10_sel			(sel_paraudio10_node),
	  .ch11_sel			(sel_paraudio11_node),
	  .ch12_sel			(sel_paraudio12_node),
	  .ch13_sel			(sel_paraudio13_node),
	  .ch14_sel			(sel_paraudio14_node),
	  .ch15_sel			(sel_paraudio15_node),
	  .ch16_sel			(sel_paraudio16_node),
	  
	  .ch1_sel_in		(ch1_sel_in_node),
	  .ch2_sel_in		(ch2_sel_in_node),
	  .ch3_sel_in		(ch3_sel_in_node),
	  .ch4_sel_in		(ch4_sel_in_node),
	  .ch5_sel_in		(ch5_sel_in_node),
	  .ch6_sel_in		(ch6_sel_in_node),
	  .ch7_sel_in		(ch7_sel_in_node),
	  .ch8_sel_in		(ch8_sel_in_node),
	  
	  .dolby_reset_pin (DOLBY_RESET), //Ali-Add
	  //ingress audio
	  .aes1_aes2_status	(aes1_aes2_status_node),
      );

   
   /***********************************************************/
   // debug
   /***********************************************************/
   
   reg [24:0] clock1_cnt;
   reg [27:0] clock2_cnt;
   reg [27:0] clock3_cnt;
   reg [24:0] clock4_cnt;
   reg 	      test_out1;
   reg 	      test_out2;

//   assign     test_out2 =  group_det_hd[0] & group_det_hd[1] & group_det_hd[2] & group_det_hd[3];
  
   
   //assign     LED11 = clock2_cnt[27];// vco2
  // assign     TP1   = pclk;
   assign     TP2   = i2s_sdi_lrclk;
  // assign     TP3   = PLL1705_XT1;  //i2s_sdi_mclk;
   assign     TP5   = FPGA_RESET_N;
   //assign     TP5   = i2s_sdi_sclk;
   //assign     TP6   = det_1001;              //  serializer_pll_locked;
   assign     TP7   = RECEIVER_PCLK_PLL;

   
  
   /***********************************************************/
   // Egress_Video is video
   /***********************************************************/
 /// call Egress video
 assign SERIALIZER_SMPTE_BYPASS_N = RECEIVER_SMTPE_BYPASS;
 
 Egress Egress_inst
   (
    .pclk	        (pclk	         	),
    .reset_n	        ((fpga_reset_pclk_n)&(update_done_node)    ),
    .c		        (c		        ),
    .z		        (z		        ),
    .sd_hd	        (sd_hd	        	),
    .h_switch_SD        (h_switch_SD               ),
    .video_data_out	(video_data_out[9:0]	),
    .c_data_dec_HD      (c_data_dec_HD          ),
    .y_data_dec_HD      (y_data_dec_HD          ),
    .meta_flag          (meta_flag              ),
    .hanc_switch_HD     (hanc_switch_HD         ),
    .lrclk              (i2s_sdi_lrclk          ),
    
    .lock_720		(lock720_node		),	       
    //.fr50_lock		(fr50_lock		),// plo	       
    .fr50_lock		(lock50		), 
	 .hblanking_HD	(hblanking_HD		),       
    .video_line  	(video_line_out[10:0]  	),    
    .audio_hanc_y	(audio_hanc_y[9:0] 	),   
    //.audio_hanc_c 	(audio_hanc_c[9:0] 	),   
    .resethd		(resethd		),	       
    .hdmuxtp1	        (hdmuxtp1	        ),	       
    .hdmuxtp2	        (hdmuxtp2	        ),	       
    .hdmuxtp3	        (hdmuxtp3	        ),   
    .sel_dolby		(sel_dolby[1:0]		),
    //.horzontal		(horzontal		),
    .PAL_lock	        (PAL_lock	        ),
    .video_line_SD	(video_line_SD[9:0]	),
    //.audio_hanc_SD	(audio_hanc_SD[9:0]	),    
    .sd_fifo_full	(sd_fifo_full		),  
    .sd_fifo_empty	(sd_fifo_empty		), 
    .sd_out_grp1_det	(sd_out_grp1_det	),
    .horizontal         (horizontal             ),

    .audio5      	(audio5E[23:0]		),
    .audio6      	(audio6E[23:0]		),  
    .audio7      	(audio7E[23:0]		),
    .audio8      	(audio8E[23:0]		),
    .audio1      	(audio1E[23:0]		),
    .audio2      	(audio2E[23:0]		),
    .audio3      	(audio3E[23:0]		),
    .audio4      	(audio4E[23:0]		),
    .audio9      	(audio9E[23:0]		),
    .audio10		(audio10E[23:0]		),
    .audio11		(audio11E[23:0]		),
    .audio12		(audio12E[23:0]		),
    .audio13		(audio13E[23:0]		),
    .audio14		(audio14E[23:0]		),  
    .audio15		(audio15E[23:0]		),
    .audio16		(audio16E[23:0]		),
    .sd_hd_out_c	(sd_hd_out_c[9:0]	),
    .sd_hd_out_y        (sd_hd_out_y[9:0]       ),
	 .test1			(TP1),
	 .test2			(TP4),
	 .line_std		(line_std_xlnx[3:0]),
	 .groups_enabled (line_std_xlnx[7:4]),
	 .is3G			(lock_3g),  //Ali-Add
	 .eav_hd		(eav_hd_node)
    );
   
   
   always @(posedge VCO_OUT1 or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         clock1_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 27 MHZ
	 clock1_cnt <= clock1_cnt +1;
      end
   end
   
   always @(posedge pclk  or negedge fpga_reset_pclk_n ) begin // 150 MHZ
      if (fpga_reset_pclk_n == 0) begin              // except or reset_n
	 //reset state
         clock2_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 148.5 MHZ
	 clock2_cnt <= clock2_cnt+ 1;
      end
   end

  always @(posedge RECEIVER_PCLK_PLL  or negedge fpga_reset_pclk_n ) begin // 150 MHZ
      if (fpga_reset_pclk_n == 0) begin              // except or reset_n
	 //reset state
         clock3_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 148.5 MHZ
	 clock3_cnt <= clock3_cnt+ 1;
      end
   end


   /***********************************************************/
   // SFL
   /***********************************************************/ 
   ///call serial_flash_loader
   /*
   serial_flash_loader	serial_flash_loader_inst
     (
      .noe_in ( 1'b0 )
      );
   
  
 
   wire       pclk24;
   wire [3:0] pclk24cnt;
   wire [7:0] AESvolume;
   wire       sineLRclk2;  // 48 KHz     = 1/64 of SCLK
   reg 	      AESmclk;
   wire       receiver_sclk;
   
   
   always @(posedge pclk  or negedge fpga_reset_pclk_n ) begin // 150 MHZ
      if (fpga_reset_pclk_n == 0) begin              // except or reset_n
	 //reset state
         pclk24 <= 1'b0;
	 pclk24cnt[3:0] <= 5'b00000;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 148.5 MHZ
	 if (pclk24cnt[3:0] >= 4'hc) begin
	    pclk24cnt[3:0] <= 4'h0;
	    pclk24 = ~pclk24;
	 end else begin
	    pclk24cnt[3:0] <= pclk24cnt[3:0] + 1;
	 end
      end // else: !if(fpga_reset_pclk_n == 0)
   end // always @ (posedge pclk  or negedge fpga_reset_pclk_n )*/
 
   
 ///////////////////////////////////////////////////////////////
 // 16 x 40 embedded / AES audio output switch                //
 ///////////////////////////////////////////////////////////////  	
	
	reg [7:0] sel_paraudio1_node;
	reg [7:0] sel_paraudio2_node;
	reg [7:0] sel_paraudio3_node;
	reg [7:0] sel_paraudio4_node;
	reg [7:0] sel_paraudio5_node;
	reg [7:0] sel_paraudio6_node;
	reg [7:0] sel_paraudio7_node;
	reg [7:0] sel_paraudio8_node;
	reg [7:0] sel_paraudio9_node;
	reg [7:0] sel_paraudio10_node;
	reg [7:0] sel_paraudio11_node;
	reg [7:0] sel_paraudio12_node;
	reg [7:0] sel_paraudio13_node;
	reg [7:0] sel_paraudio14_node;
	reg [7:0] sel_paraudio15_node;
	reg [7:0] sel_paraudio16_node;
   
    par_sel_16of32 par_sel_16of32_inst1
    (
		.pclk			(PLL1705_AUDIO_CLOCK),
		.reset_n		(fpga_reset_pclk_n),
		.sel_paraudio1	(sel_paraudio1_node[7:0]),
		.sel_paraudio2	(sel_paraudio2_node[7:0]),
		.sel_paraudio3	(sel_paraudio3_node[7:0]),
		.sel_paraudio4	(sel_paraudio4_node[7:0]),
		.sel_paraudio5	(sel_paraudio5_node[7:0]),
		.sel_paraudio6	(sel_paraudio6_node[7:0]),
		.sel_paraudio7	(sel_paraudio7_node[7:0]),
		.sel_paraudio8	(sel_paraudio8_node[7:0]),
		.sel_paraudio9	(sel_paraudio9_node[7:0]),
		.sel_paraudio10	(sel_paraudio10_node[7:0]),
		.sel_paraudio11	(sel_paraudio11_node[7:0]),
		.sel_paraudio12	(sel_paraudio12_node[7:0]),
		.sel_paraudio13	(sel_paraudio13_node[7:0]),
		.sel_paraudio14	(sel_paraudio14_node[7:0]),
		.sel_paraudio15	(sel_paraudio15_node[7:0]),
		.sel_paraudio16	(sel_paraudio16_node[7:0]),
	
		.audio1			(audio1I[23:0]), 
		.audio2			(audio2I[23:0]), 
		.audio3			(audio3I[23:0]),  
		.audio4			(audio4I[23:0]),  
		.audio5			(audio5I[23:0]),  
		.audio6			(audio6I[23:0]),  
		.audio7			(audio7I[23:0]),  
		.audio8			(audio8I[23:0]),  
		.audio9			(audio9I[23:0]), 
		.audio10		(audio10I[23:0]), 
		.audio11		(audio11I[23:0]),
		.audio12		(audio12I[23:0]),
		.audio13		(audio13I[23:0]),
		.audio14		(audio14I[23:0]),
		.audio15		(audio15I[23:0]),
		.audio16		(audio16I[23:0]),
		
		.ext_aes1a		(aes1a_out_node[23:0]),
		.ext_aes1b		(aes1b_out_node[23:0]),
		.ext_aes2a		(aes2a_out_node[23:0]),
		.ext_aes2b		(aes2b_out_node[23:0]),
		/*.ext_aes3a		(),
		.ext_aes3b		(),
		.ext_aes4a		(),
		.ext_aes4b		(),
		.ext_aes5a		(),
		.ext_aes5b		(),
		.ext_aes6a		(),
		.ext_aes6b		(),
		.ext_aes7a		(),
		.ext_aes7b		(),
		.ext_aes8a		(),
		.ext_aes8b		(),*/
		
		.dolby1			(audio1DI[23:0]),
		.dolby2			(audio2DI[23:0]),
		.dolby3			(audio3DI[23:0]),
		.dolby4			(audio4DI[23:0]),
		.dolby5			(audio5DI[23:0]),
		.dolby6			(audio6DI[23:0]),
		.dolby7			(audio7DI[23:0]),
		.dolby8			(audio8DI[23:0]),
		
		.extsrc_aes1a	(aes1a_src_out_node[23:0]),
		.extsrc_aes1b	(aes1b_src_out_node[23:0]),
		.extsrc_aes2a	(aes2a_src_out_node[23:0]),
		.extsrc_aes2b	(aes2b_src_out_node[23:0]),
		/*.extsrc_aes3a	(),
		.extsrc_aes3b	(),
		.extsrc_aes4a	(),
		.extsrc_aes4b	(),
		.extsrc_aes5a	(),
		.extsrc_aes5b	(),
		.extsrc_aes6a	(),
		.extsrc_aes6b	(),
		.extsrc_aes7a	(),
		.extsrc_aes7b	(),
		.extsrc_aes8a	(),
		.extsrc_aes8b	(),*/
			
		.paraudio1		(audio1E[23:0]), 
		.paraudio2		(audio2E[23:0]),
		.paraudio3		(audio3E[23:0]),
		.paraudio4		(audio4E[23:0]),
		.paraudio5		(audio5E[23:0]),
		.paraudio6		(audio6E[23:0]),
		.paraudio7		(audio7E[23:0]),
		.paraudio8		(audio8E[23:0]),
		.paraudio9		(audio9E[23:0]),
		.paraudio10		(audio10E[23:0]),
		.paraudio11		(audio11E[23:0]),
		.paraudio12		(audio12E[23:0]),
		.paraudio13		(audio13E[23:0]),
		.paraudio14		(audio14E[23:0]),
		.paraudio15		(audio15E[23:0]),
		.paraudio16		(audio16E[23:0])
	); 
	
	
/////////////////////////////////////////////////////////
// Egress DTS Audio to daughter board				   //
/////////////////////////////////////////////////////////
reg [7:0] ch1_sel_in_node, ch2_sel_in_node, ch3_sel_in_node, ch4_sel_in_node;
reg [7:0] ch5_sel_in_node, ch6_sel_in_node, ch7_sel_in_node, ch8_sel_in_node;

	egress_dts_multimerge egress_dts_multimerge_inst
    (
		.pclk			(PLL1705_AUDIO_CLOCK),
		.reset_n		(fpga_reset_pclk_n),
		.lrclk			(i2s_sdi_lrclk),
		.sclk			(i2s_sdi_sclk),
		.par_sel_audio1	(ch1_sel_in_node[7:0]),
		.par_sel_audio2	(ch2_sel_in_node[7:0]),
		.par_sel_audio3	(ch3_sel_in_node[7:0]),
		.par_sel_audio4	(ch4_sel_in_node[7:0]),
		.par_sel_audio5	(ch5_sel_in_node[7:0]),
		.par_sel_audio6	(ch6_sel_in_node[7:0]),
		.par_sel_audio7	(ch7_sel_in_node[7:0]),
		.par_sel_audio8	(ch8_sel_in_node[7:0]),
	
		.audio1			(audio1I[23:0]), 
		.audio2			(audio2I[23:0]), 
		.audio3			(audio3I[23:0]),  
		.audio4			(audio4I[23:0]),  
		.audio5			(audio5I[23:0]),  
		.audio6			(audio6I[23:0]),  
		.audio7			(audio7I[23:0]),  
		.audio8			(audio8I[23:0]),  
		.audio9			(audio9I[23:0]), 
		.audio10		(audio10I[23:0]), 
		.audio11		(audio11I[23:0]),
		.audio12		(audio12I[23:0]),
		.audio13		(audio13I[23:0]),
		.audio14		(audio14I[23:0]),
		.audio15		(audio15I[23:0]),
		.audio16		(audio16I[23:0]),
		
		.ext_aes1a		(aes1a_out_node[23:0]),
		.ext_aes1b		(aes1b_out_node[23:0]),
		.ext_aes2a		(aes2a_out_node[23:0]),
		.ext_aes2b		(aes2b_out_node[23:0]),
		
		.extsrc_aes1a	(aes1a_src_out_node[23:0]),
		.extsrc_aes1b	(aes1b_src_out_node[23:0]),
		.extsrc_aes2a	(aes2a_src_out_node[23:0]),
		.extsrc_aes2b	(aes2b_src_out_node[23:0]),
		
		.lrclk_out		(DOLBY_EAFS),
		.sclk_out		(DOLBY_EABC),
		
		.msbal_ea1		(DOLBY_EAD),
		//Ali-Rem .msbal_ea2		(DOLBY_PLE),
		//Ali-Rem .msbal_ea3		(DOLBY_PLS),
		//Ali-Rem .msbal_ea4		(DOLBY_PGP)
	
	);
	/*	
   //removed by plo to implement 16 x 40 emb audio selector
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE12
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[0]  ), plo
      .sel        (1'b1  ),
		
      .audio1     (audio1I[23:0]  ), 
      .audio2     (audio2I[23:0]  ), 
      .audio3     (audio1DI[23:0] ),  
      .audio4     (audio2DI[23:0] ),  
      
      .audioA	  (audio1E[23:0]  ),
      .audioB 	  (audio2E[23:0]  )
      );
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE34
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[1]  ), //plo
      .sel        (1'b1 ),
		
      .audio1     (audio3I[23:0]  ), 
      .audio2     (audio4I[23:0]  ), 
      .audio3     (audio3DI[23:0] ),  
      .audio4     (audio4DI[23:0] ),  
      
      .audioA	  (audio3E[23:0]  ),
      .audioB 	  (audio4E[23:0]  )
      ); 
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE56
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[2]  ), //plo
      .sel        (1'b1),
      .audio1     (audio5I[23:0]  ), 
      .audio2     (audio6I[23:0]  ), 
      .audio3     (audio5DI[23:0] ),  
      .audio4     (audio6DI[23:0] ),  
      
      .audioA	  (audio5E[23:0]  ),
      .audioB 	  (audio6E[23:0]  )
      ); 
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE78
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b1 ),
      
      .audio1     (audio7I[23:0]  ), 
      .audio2     (audio8I[23:0]  ), 
      .audio3     (audio7DI[23:0] ),  
      .audio4     (audio8DI[23:0] ),  
	
      .audioA	  (audio7E[23:0]  ),
      .audioB 	  (audio8E[23:0]  )
		
      );
   
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE9_10
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b0  ),
      
      .audio1     (audio9I[23:0]  ), 
      .audio2     (audio10I[23:0] ), 
      .audio3     (audio1I[23:0]  ),  
      .audio4     (audio2I[23:0]  ),  
      
      .audioA	  (audio9E[23:0]  ),
      .audioB 	  (audio10E[23:0] )
      );
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE11_12
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b0  ),
      
      .audio1     (audio11I[23:0] ), 
      .audio2     (audio12I[23:0] ), 
      .audio3     (audio3I[23:0]  ),  
      .audio4     (audio4I[23:0]  ),  
      
      .audioA	  (audio11E[23:0] ), //plo comment temp
      .audioB 	  (audio12E[23:0] ) // plo comment twemp
      ); 
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE13_14
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b0  ),
      
      .audio1     (audio13I[23:0] ), 
      .audio2     (audio14I[23:0] ), 
      .audio3     (audio5I[23:0]  ),  
      .audio4     (audio6I[23:0]  ),  
      
      .audioA	  (audio13E[23:0] ), // plo comment temp
      .audioB 	  (audio14E[23:0] )   // plo comment temp
      ); 
   
   ///SDI out
   par_sel_1of2 par_sel_1of2_sdiE15_16
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b0  ),
      
      .audio1     (audio15I[23:0] ), 
      .audio2     (audio16I[23:0] ), 
      .audio3     (audio7I[23:0]  ),  
      .audio4     (audio8I[23:0]  ),  
      
      .audioA	  (audio15E[23:0] ),
      .audioB 	  (audio16E[23:0] )
      );
    // end of commenting by plo*/
   
   //plo removed, aes switch fabric to follow sdi switching
   //AES out
   reg [23:0] audio1AE;
   reg [23:0] audio2AE;
   reg [23:0] audio3AE;
   reg [23:0] audio4AE;
   reg [23:0] audio5AE;
   reg [23:0] audio6AE;
   reg [23:0] audio7AE;
   reg [23:0] audio8AE;
   
   /*
   /// Switch fabric for AES Egress
   par_sel_1of2 par_sel_1of2_aesE12
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[8]  ), plo
      .sel        (1'b1),
		
      .audio1     (audio1I[23:0]  ), 
      .audio2     (audio2I[23:0]  ), 
      .audio3     (audio1DI[23:0] ),  
      .audio4     (audio2DI[23:0] ),
      
      .audioA     (audio1AE[23:0] ),
      .audioB     (audio2AE[23:0] )
      );
   
   /// Switch fabric for AES Egress
   par_sel_1of2 par_sel_1of2_aesE34
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[9]  ),plo
      .sel        (1'b1),
		
      .audio1     (audio3I[23:0]  ), 
      .audio2     (audio4I[23:0]  ), 
      .audio3     (audio3DI[23:0] ),  
      .audio4     (audio4DI[23:0] ),  
      
      .audioA     (audio3AE[23:0] ),
      .audioB     (audio4AE[23:0] )
      ); 
   
   /// Switch fabric for AES Egress
   par_sel_1of2 par_sel_1of2_aesE56
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      //.sel        (i2s_select[10] ), plo
		.sel        (1'b1),
      
		
      .audio1     (audio5I[23:0]  ), 
      .audio2     (audio6I[23:0]  ), 
      .audio3     (audio5DI[23:0] ),  
      .audio4     (audio6DI[23:0] ), 
      
      .audioA     (audio5AE[23:0] ),
      .audioB     (audio6AE[23:0] )
      );
   
   /// Switch fabric for AES Egress
   par_sel_1of2 par_sel_1of2_aesE78
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk           ),
      .sel        (1'b1 ),
      
      .audio1     (audio7I[23:0]  ), 
      .audio2     (audio8I[23:0]  ), 
      .audio3     (audio7DI[23:0]  ),  
      .audio4     (audio8DI[23:0]  ),    
		
      .audioA     (audio7AE[23:0]  ),
      .audioB     (audio8AE[23:0]  )
      );*/
   
 
   
   
   /* rem plo
   ///call switch fabric for DOLBY   
   par_sel_1of8 par_sel_1of8_dolby1 // FOR DOLBY
     (
      .reset_n	  (fpga_reset_pclk_n),
      .pclk   	  (pclk          ),
      .par_sel    (sel_dolby[3:2]), //
		
      .audio1     (audio1I[23:0] ), 
      .audio2     (audio2I[23:0] ), 
      .audio3     (audio3I[23:0] ),  
      .audio4     (audio4I[23:0] ),  
      .audio5     (audio5I[23:0] ),  
      .audio6     (audio6I[23:0] ),  
      .audio7     (audio7I[23:0] ),  
      .audio8     (audio8I[23:0] ),  
      .audio9     (audio9I[23:0] ), 
      .audio10    (audio10I[23:0]), 
      .audio11    (audio11I[23:0]),
      .audio12    (audio12I[23:0]),
      .audio13    (audio13I[23:0]),
      .audio14    (audio14I[23:0]),
      .audio15    (audio15I[23:0]),
      .audio16    (audio16I[23:0]),
   
      .parAudioA  (audio9E[23:0]),
      .parAudioB  (audio10E[23:0])
      );*/
   
   reg [23:0] audio1DE;
   reg [23:0] audio2DE;
   reg [23:0] audio3DE;
   reg [23:0] audio4DE;
   reg [23:0] audio5DE;
   reg [23:0] audio6DE;
   reg [23:0] audio1DI;
   reg [23:0] audio2DI;
   reg [23:0] audio3DI;
   reg [23:0] audio4DI;
   reg [23:0] audio5DI;
   reg [23:0] audio6DI;
   reg [23:0] audio7DI;
   reg [23:0] audio8DI;
   reg [23:0] audio9DI;
   reg [23:0] audio10DI;
   
   /***********************************************************/
   // DOLBY DECODER
   /***********************************************************/

   wire [31:0] data1x;
   wire [31:0] data2x;
   wire [31:0] data3;
   wire [31:0] data4;
   wire [31:0] data5;
   wire [31:0] data6;
   wire [31:0] data7;
   wire [31:0] data8;

   wire [31:0] ddaa;
   wire [31:0] ddab;   
   wire [31:0] ddba;
   wire [31:0] ddbb;
   wire [31:0] ddca;
   wire [31:0] ddcb;   
   wire [31:0] ddda;
   wire [31:0] dddb;
   wire [31:0] ddma;
   wire [31:0] ddmb;
   wire        ctl_fsynch;

   assign      audio1DI[23:0]  = ddaa[31:8];
   assign      audio2DI[23:0]  = ddab[31:8];
   assign      audio3DI[23:0]  = ddba[31:8];
   assign      audio4DI[23:0]  = ddbb[31:8];
   assign      audio5DI[23:0]  = ddca[31:8];
   assign      audio6DI[23:0]  = ddcb[31:8];
   assign      audio7DI[23:0]  = ddda[31:8];
   assign      audio8DI[23:0]  = dddb[31:8];
   assign      audio9DI[23:0]  = ddma[31:8];
   assign      audio10DI[23:0] = ddmb[31:8]; 
   
  /****************************************************/   
  /* INGRESS AUDIO									  //
  /****************************************************/ 
   assign AD1895_MCLK2_IN = AD1895_MCLK1_IN;
   assign AD1895_MCLK1_IN = PLL1705_XT1;
   
   
   /* commented by peter, implemented parallel to msbal daughter board egress core
   wire        dolby_eafs_wb;
   wire        dolby_eabc_wb;
   
   ///call parall to Left Justified to dolby
   par_ser_lj  dolby_decoder1
     (
      .lrclk     (i2s_sdi_lrclk),
      .sclk      (i2s_sdi_sclk ),
      .audio1    (audio1I[23:0]),
      .audio2    (audio2I[23:0]),
      .data      (data_1       ),
      .lrclk_out (DOLBY_EAFS   ),  //dolby_eafs_wb), // source for EAFS
      .sclk_out  (DOLBY_EABC   )   //dolby_eabc_wb)  // source for EABC
   );
   
   ///call parall to Left Justified to dolby
   par_ser_lj  dolby_decoder32
     (
      .lrclk     (i2s_sdi_lrclk),
      .sclk      (i2s_sdi_sclk ),
      .audio1    (audio3I[23:0]),
      .audio2    (audio4I[23:0]),
      .data      (data_2),
      .lrclk_out (),
      .sclk_out  ()
      );
   
   ///call parall to Left Justified to dolby
   par_ser_lj  dolby_decoder45
     (
      .lrclk     (i2s_sdi_lrclk),
      .sclk      (i2s_sdi_sclk ),
      .audio1    (audio5I[23:0]),
      .audio2    (audio6I[23:0]),
      .data      (data_3),
      .lrclk_out (),
      .sclk_out  ()
      );
   
   ///call parall to Left Justified to dolby
   par_ser_lj  dolby_decoder57
     (
      .lrclk     (i2s_sdi_lrclk),
      .sclk      (i2s_sdi_sclk ),
      .audio1    (audio7I[23:0]),
      .audio2    (audio8I[23:0]),
      .data      (data_4),
      .lrclk_out (),
      .sclk_out  ()
      ); 
   
   
   wire        dolby_ead_wb;
   ///call switch for dolby
   switch4x1  dolby_decoder56
     (
      .in1      (data_1),
      .in2      (data_2),  
      .in3      (data_3),
      .in4      (data_4),
      .sel1     (sel_dolby[2]), //(~J1[27]),
      .sel2     (sel_dolby[3]), //(~J1[28]),
      .input_mode (dts_upmix[0]),
		.out1     (DOLBY_EAD),     // dolby_ead_wb) // source for EAD
		.out2		 (DOLBY_PLE),
		.out3		 (DOLBY_PLS),
		.out4		 (DOLBY_PGP)
   );
   */ //plo

   ///left Justified to parallel from dolby
   LJ_par dolby_decoder47
     (
      .I2S_1     (DOLBY_DADA),
      .LRCK_IN   (DOLBY_EAFS),
      .SCLK      (DOLBY_EABC),
      .LRCK_OUT  (i2s_sdi_lrclk),
      
      .CH1A      (ddaa[31:0]),
      .CH1B      (ddab[31:0]),
      .zero      (zero1)
      );
   
   ///left Justified to parallel from dolby
   LJ_par dolby_decoder50
     (
      .I2S_1     (DOLBY_DADB),
      .LRCK_IN   (DOLBY_EAFS),
      .SCLK      (DOLBY_EABC),
      .LRCK_OUT  (i2s_sdi_lrclk),
      
      .CH1A      (ddba[31:0]),
      .CH1B      (ddbb[31:0]),
      .zero      (zero2)
      );
   
   ///left Justified to parallel from dolby
   LJ_par dolby_decoder51
     (
      .I2S_1     (DOLBY_DADC),
      .LRCK_IN   (DOLBY_EAFS),
      .SCLK      (DOLBY_EABC),
      .LRCK_OUT  (i2s_sdi_lrclk),
      
      .CH1A      (ddca[31:0]),
      .CH1B      (ddcb[31:0]),
      .zero      (zero3)
      );
   
   ///left Justified to parallel from dolby
   LJ_par dolby_decoder52
     (
      .I2S_1     (DOLBY_DADD),
      .LRCK_IN   (DOLBY_EAFS),
      .SCLK      (DOLBY_EABC),
      .LRCK_OUT  (i2s_sdi_lrclk),
      
      .CH1A      (ddda[31:0]),
      .CH1B      (dddb[31:0]),
      .zero      ()
      );
   
   
   ///left Justified to parallel from dolby
   /*
   LJ_par dolby_decoder53
     (
     // .I2S_1     (DOLBY_DADM),
      .LRCK_IN   (DOLBY_EAFS),
      .SCLK      (DOLBY_EABC),
      .LRCK_OUT  (i2s_sdi_lrclk),
      
      .CH1A      (ddma[31:0]),
      .CH1B      (ddmb[31:0]),
      .zero      ()
      );*/
   
   //Ali-Rem assign      AT90_FPGA2 = DOLBY_META_IN; // uncomment when spi is fixed.
   assign      META_AUX = DOLBY_META_IN; //Ali-Add
   //Ali-Rem assign      DOLBY_RESET = fpga_reset_n;
   assign      cat_map_err = zero1 & ~zero2 & ~zero3;
   assign      DOLBY_DLM0  = dialnorm_dolby[0];  //1'b1;
   assign      DOLBY_DLM1  = dialnorm_dolby[1];  //1'b1;
   assign      DOLBY_DLM2  = dialnorm_dolby[2];  //1'b1;   
   assign      DOLBY_PME   = 1'b1;
   assign      DOLBY_PRG0  = 1'b1;
   assign      DOLBY_PRG1  = 1'b1;
   assign      DOLBY_PRG2  = 1'b1;
   assign      DOLBY_MAP0  = 1'b1;  
   assign      DOLBY_MAP1  = 1'b1;
   assign      DOLBY_PDN   = 1'b1;
   assign      DOLBY_ACS   = 1'b1; 
   assign      DOLBY_PLE   = 1'b1; //DTS i2s input ch3/4
   assign      DOLBY_PLS   = 1'b1; // DTS i2s input ch5/6
   assign      DOLBY_PGP   = 1'b0; //DTS i2s input ch7/8
   //assign      DOLBY_SYNC  = 1'b0;
   assign      DOLBY_DABC  = DOLBY_EABC;
   assign      DOLBY_DAFS  = DOLBY_EAFS;
   
 endmodule // m6205c
