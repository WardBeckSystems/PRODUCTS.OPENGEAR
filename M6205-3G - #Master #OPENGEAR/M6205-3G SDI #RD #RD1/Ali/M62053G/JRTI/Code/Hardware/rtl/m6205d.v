//
//
//     top level verilog code for M6205ce v4.00
//
//     3G-SDI Embedded Audio Processor with Dolby E/AC-3 Decoding
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module m6205d(

	    // BANK1  
	    //CS8416 interface on BANK 1
	      output reg         CS8416_OUT1,
	      input wire         CS8416_CLK1,
	      input wire         CS8416_SEL1,      
	      input wire         CS8416_IN1 ,
	      input wire         CS8416_GPIO_1,
	      input wire         CS8416_RMCLK1,
	      input wire         CS8416_RMCLK2,
	      
	      output reg         CS8416_AES1,
	      
	      input wire         CS8416_OUT2,
	      output reg         CS8416_CLK2,
	      input wire         CS8416_SEL2,
	      output reg         CS8416_IN2,
	      input wire         CS8416_GPIO_2,
	      output reg         CS8416_AES2,
	      output reg         CS8416_AES_2,	      

	      // DSP interface on BANK 1
	      input wire         DSP_SPI_CLK,
	      input wire         DSP_FLAG0,	      
	      output reg         DSP_DAI_P1,
	      output reg         DSP_DAI_P2,
	      output reg         DSP_DAI_P3,
	      input wire         DSP_DAI_P4,
	      
	      input wire         DSP_DAI_P5, // UNUSED, added for debuging
	      input wire         DSP_DAI_P6, // UNUSED, added for debuging
	      input wire         DSP_DAI_P7, // UNUSED, added for debuging
	      
	      output reg         DSP_DAI_P8,
	      output reg         DSP_DAI_P9,
	      output reg         DSP_DAI_P10,
	      output reg         DSP_DAI_P11,
	      
	      input wire         DSP_DAI_P17,
	      input wire         DSP_DAI_P18,
	      
	      // BANK 2
// FPGA_ASDI
// FPGA_NCS 	      
	      //AD1895 on BANK 2
	      input wire AD1895_SDATA_IN1,
	      input wire AD1895_SCLK_IN1,	      
	      input wire AD1895_LRCLK_IN1,
	      output reg AD1895_BYPASS_1,
	      output reg AD1895_MCLK1_IN,
	      input wire AD1895_SDATA1_O,
	      output reg AD1895_SCLK1_O,
	      output reg AD1895_LRCLK1_O,
	      input wire AD1895_MCLK1_OUT,
	      input wire AD1895_SDATA_IN2,
	      input wire AD1895_SCLK_IN2,      
	      input wire AD1895_LRCLK_IN2,
	      output reg AD1895_BYPASS_2,
	      output reg AD1895_MCLK2_IN,
	      input wire AD1895_SDATA2_O,
	      output reg AD1895_SCLK2_O,
	      output reg AD1895_LRCLK2_O,
	      input wire AD1895_MCLK2_OUT,
	      

	      //ICS662 on BANK 2
	      output reg ICS662_SEL3,
	      output reg ICS662_SEL2,
	      output reg ICS662_SEL1,
	      output reg ICS662_SEL0,
	      output reg ICS662_REF_IN,
	      input wire ICS662_HDCLK,

//FPGA_DCLK
//FPGA_CNF_DATA
//FPGA_NCE
	      

              //BANK 3 Receiver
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


	      //BANK4 
	      input wire [19:0] RECEIVER_DOUT,
	      input wire [5:0]  RECEIVER_STAT,	      
	      input wire        RECEIVER_PCLK_PLL,	      
   	      

	      //BANK 5 Meta, LED, GPIO, AES
	      output reg META,
	      output reg META_AUX,
	      output reg FPGA_AES_OUT1,
	      output reg FPGA_AES_OUT2,
	      output reg FPGA_AES_OUT3,
	      output reg FPGA_AES_OUT4,
	      output reg FPGA_AES_OUT5,
	      output reg FPGA_AES_OUT6,     
	      output reg FPGA_AES_OUT7,
	      output reg FPGA_AES_OUT8,
	      output reg FPGA_GPIO2_N,
	      input wire FPGA_GPIO2_P,
	      output reg FPGA_GPIO1_N,
	      input wire FPGA_GPIO1_P,
	      output reg FPGA_GPIO2_AUX_N,
	      input wire FPGA_GPIO2_AUX_P,
	      output reg FPGA_GPIO1_AUX_N,
	      input wire FPGA_GPIO1_AUX_P,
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


	      

	      //BANK 6 Serializer
	      output reg SERIALIZER_F,
	      output reg SERIALIZER_V,
	      output reg SERIALIZER_H,
	      output reg SERIALIZER_CS_N,
	      output reg SERIALIZER_SDIN,
	      output reg SERIALIZER_SCLK,
	      output reg SERIALIZER_RESET_N,
	      output reg SERIALIZER_STANDBY,
	      output reg SERIALIZER_TIM_861,
	      output reg SERIALIZER_SMPTE_BYPASS_N,
	      output reg SERIALIZER_DVB_ASI,
	      output reg SERIALIZER_SEL0,
	      output reg SERIALIZER_SEL1,
	      output reg SERIALIZER_IOPROC,
	      output reg SERIALIZER_20BIT_10BIT,
	      output reg SERIALIZER_SDO_EN,
	      output reg SERIALIZER_DETECT_TRS,
	      output reg SERIALIZER_ANC_BLANK,
	      
	      output reg [19:0]   SERIALIZER_DIN,
	   // output reg          SERIALIZER_PCLK,
	      
	      
	      input wire SERIALIZER_SDOUT,
	      input wire SERIALIZER_LOCKED,
	     

	      
	      
	      //BANK 7 VCO MICRO PLL1705 CAN
	      
	      input wire FPGA_RESET_N,    //GLOBAL RESET
	      
	      input wire VCO_OUT1,
	      input wire VCO_OUT2,
	      output reg VCO_DN1,
	      output reg VCO_DN2,
	      output reg VCO_UP1,
	      output reg VCO_UP2,

	      input wire CBL_EQ_MUTE,
	      input wire CBL_EQ_BYPASS,
	      input wire CBL_EQ_CD_N,
	      
	      input wire  FPGA_OUT1_RX,
	      input wire  FPGA_OUT2_RX,
	      input wire  FPGA_OUT3_RX,
	      input wire  FPGA_OUT4_RX,
	      
	      input wire PLL1705_AUDIO_CLOCK,
	      output reg PLL1705_XT1,
	      
	      output reg AT90_FPGA12, 
	      output reg AT90_FPGA11,
	      input wire AT90_FPGA10, 
	      input wire AT90_FPGA9,
	      input wire AT90_FPGA8, 
	      input wire AT90_FPGA3,
	      output reg AT90_FPGA2, 
	      input wire AT90_FPGA1,
	      output reg AT90_FPGA0,
	     
	      //output reg CAN_DRV_TX,
	      input wire CAN_DRV_TX,  // input for debug only		
	      input wire CAN_DRV_RX,
	      //output reg CAN_DRV_TX_EN_N,
	      input wire CAN_DRV_TX_EN_N, // input for debug only
	      
	      //BANK 8 Dolby

	      output reg DOLBY_RESET,
	      output reg DOLBY_MAP0,
	      output reg DOLBY_MAP1,
	      output reg DOLBY_PME,
	      output reg DOLBY_PRG0,
	      output reg DOLBY_PRG1,	      
	      output reg DOLBY_PRG2,
	      output reg DOLBY_PDN,
	      output reg DOLBY_ACS,
	      output reg DOLBY_DLM0,
	      output reg DOLBY_DLM1,
	      output reg DOLBY_DLM2,
	      output reg DOLBY_PLE,
	      output reg DOLBY_PLS,
	      output reg DOLBY_PGP,
	      
	      input  wire DOLBY_DADA,
	      input  wire DOLBY_DADB,	      
	      output reg  DOLBY_EAD,
	      output reg  DOLBY_EAFS,
	      output reg  DOLBY_EABC,
	      input  wire DOLBY_DADM,
	      input  wire DOLBY_DADC,
	      output reg  DOLBY_DAFS,
	      input  wire DOLBY_DADD,
	      output reg  DOLBY_DABC,
	      input  wire DOLBY_MSD,
	      input  wire DOLBY_MSFS,
	      input  wire DOLBY_MSBC,
	      input  wire DOLBY_META_IN,
	      output reg  DOLBY_SYNC,
	      input wire  DOLBY_ERR
	    );
   

   

   /************************************************************************/
   // fpga_reset_n is the meta stable hardened reset for the fpga
   // FPGA_RESET_N is the asynchronous reset
   // RECEIVER_PCLK is not free running it is devived from the video stream
   // all functions will go into reset asynchronously when FPGA_RESET_N is aserted
   // functions that require RECEIVER_PCLK will not come out of reset until RECEIVER_PCLK is present
   // Functions will come out of reset scynchronously
   /***********************************************************************/
   
   wire              RECEIVER_PCLK;
   
   wire 	     fpga_reset_n;
   wire 	     fpga_reset_pclk_n;
   wire 	     fpga_reset_n_mh;  // in between two flops used to metastable harden the reset pin
   wire 	     fpga_reset_pclk_n_mh; // in between two flops used to metastable harden the reset pin 
   wire 	     serializer_pll_locked;
   wire 	     SERIALIZER_PHASE1;
   wire 	     SERIALIZER_PHASE2;

   
   
  always @(posedge VCO_OUT1 or negedge FPGA_RESET_N) begin   // metastable harden the the reset
          if (FPGA_RESET_N == 0) begin             
	     fpga_reset_n    <= 1'b0; 
	  end else begin 
	     fpga_reset_n_mh <= FPGA_RESET_N;
 	     fpga_reset_n    <= fpga_reset_n_mh;  
	  end
  end
   
  always @(posedge RECEIVER_PCLK_PLL or negedge FPGA_RESET_N) begin   // metastable harden the the reset
          if (FPGA_RESET_N == 0) begin             
	     fpga_reset_pclk_n    <= 1'b0; 
	  end else begin 
	     fpga_reset_pclk_n_mh <= FPGA_RESET_N;
 	     fpga_reset_pclk_n    <= fpga_reset_pclk_n_mh;  
	  end
  end   



   wire RECEIVER_PCLK_90;
   wire RECEIVER_PCLK_180;
   wire RECEIVER_PCLK_270;
   wire PLL_OUT;
   reg [7:0] count_out;
   
   
   always @(posedge PLL_OUT or negedge FPGA_RESET_N) begin
      if (FPGA_RESET_N == 0) begin             
	 count_out    <= 8'h00; 
      end else begin 
	 count_out <= count_out +1;
	 
      end
   end

   
   //assign RECEIVER_PCLK = RECEIVER_PCLK_PLL;
    // or
serializer_pll serializer_pll_inst
  (
   //.areset   (~fpga_reset_pclk_n),
   .inclk0   (RECEIVER_PCLK_PLL),
   .c0       (PLL_OUT ),
   .c1       (RECEIVER_PCLK),
   //.c1       (RECEIVER_PCLK_180),
   //.c2       (RECEIVER_PCLK_270),
   .locked   (serializer_pll_locked)
   );


   
   
   /***********************************************************/
   // SERDES I/O STATUS
   /***********************************************************/
   wire [9:0] 	     y_data_in;        // half of the RECEIVER_DOUT bus 
   wire [9:0] 	     c_data_in;        // half of the RECEIVER_DOUT bus 
   wire [9:0] 	     sd_hd_out_y;      // half of the SERIALIZER_DIN bus 
   wire [9:0] 	     sd_hd_out_c;      // half of the SERIALIZER_DIN bus
   wire [9:0] 	     y_data_out_HD;    // 
   wire [9:0] 	     y_data_out_SD;    // 
   wire 	     sdi_lock;
   wire 	     sd_lock;
   wire 	     hd_lock;
   wire              loopback;
   wire              bypass_dsp;
   wire [7:0] 	     audio_aes;	     
   wire [7:0] 	     audio_sdi;	     
   wire [7:0] 	     audio_dolby;	     
   wire [7:0] 	     dialnorm_dolby;	     
   wire [7:0] 	     sel_dolby;	     

 
  always @(posedge RECEIVER_PCLK or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         y_data_in[9:0] <= 10'h0;
	 c_data_in[9:0] <= 10'h0;
	 SERIALIZER_DIN[19:0] <= 20'h0;
	 
      end else begin 
	 if (loopback == 1'b1) begin
	    SERIALIZER_DIN[19:0] <= RECEIVER_DOUT[19:0]; 
	    SERIALIZER_F         <= RECEIVER_STAT[2];
	    SERIALIZER_V         <= RECEIVER_STAT[1];
	    SERIALIZER_H         <= RECEIVER_STAT[0];
	    SERIALIZER_SEL1      <= RECEIVER_STAT[5];
	    SERIALIZER_SEL0      <= RECEIVER_STAT[4];
	    SERIALIZER_SMPTE_BYPASS_N <= RECEIVER_SMTPE_BYPASS;
	    //FPGA_AES_OUT2             <= FPGA_OUT1_RX;
	 end else  begin
	    // out of reset ( mission mode)
	    SERIALIZER_F         <= RECEIVER_STAT[2];
	    SERIALIZER_V         <= RECEIVER_STAT[1];
	    SERIALIZER_H         <= RECEIVER_STAT[0];    
	    SERIALIZER_SEL1      <= RECEIVER_STAT[5];
	    SERIALIZER_SEL0      <= RECEIVER_STAT[4];
	    //lpm dff  inst 4
	    y_data_in[9:0] <= RECEIVER_DOUT[19:10]; // these signals are flopped again in the module that uses them
	    //y_data_in[9:0] <= RECEIVER_DOUT[9:0]; // these signals are flopped again in the module that uses them
	    //lpm dff  inst 3	 
	    c_data_in[9:0] <= RECEIVER_DOUT[9:0];
	    //c_data_in[9:0] <= RECEIVER_DOUT[19:10];
	    //lpm dff  inst 25
	    SERIALIZER_DIN[19:10] <= sd_hd_out_y[9:0];
	    //lpm dff  inst 9
	    SERIALIZER_DIN[9:0]   <= sd_hd_out_c[9:0];	 
	 end // else: !if(loopback == 1'b1)
      end // else: !if(fpga_reset_n == 0)
  end // always @ (posedge RECEIVER_PCLK or negedge fpga_reset_n)

 
   
lock59 serdes_inst28
  (
   .lock59         (lock59),
   .rc_bypass59    (RECEIVER_SMTPE_BYPASS),  //is this right?
   .smpte_bypass59 (RECEIVER_RC_BYP_N),
   .SD_HD          (sd_hd),

   .lock           (sdi_lock),
   .SD_lock        (sd_lock),
   .HD_lock        (hd_lock)
   );
     
   /***********************************************************/
   // DECODERS
   /***********************************************************/
   wire [9:0] c_data_out_HD;   // one half of 20 bit bus
   wire [9:0] audio_hanc_SD;   //
   wire [9:0] video_data_out;
   wire [9:0] video_line_SD;
   wire [9:0] y_data_dec_HD;
   wire [9:0] c_data_dec_HD;
   wire       lock_720;
   wire [9:0] c_hanc_data;
   wire [9:0] y_vanc_data;
   
   /***************************************************/  
   assign     sd_hd         = RECEIVER_STAT[4];
   assign     lock59        = RECEIVER_STAT[3];
   assign     RECEIVER_20BIT_10BIT   = ~sd_hd;
   assign     SERIALIZER_20BIT_10BIT = ~sd_hd;
 
 


  //sel2x1x10  inst39 
   //assign sd_hd_out_c[9:0] = (sd_hd)? c_data_out_HD[9:0] :10'b0001000000 ;
   //assign sd_hd_out_c[9:0] =  c_data_out_HD[9:0];  // per 20bit_10bit change
   assign sd_hd_out_c[9:0] = (sd_hd)? 10'b0001000000 : c_data_out_HD[9:0] ;
 

   //sel2x1x10  inst41 
   //assign sd_hd_out_y[9:0] = (sd_hd)? y_data_out_HD[9:0] : y_data_out_SD[9:0];  
   assign sd_hd_out_y[9:0] = (sd_hd)? y_data_out_SD[9:0] : y_data_out_HD[9:0]; // pre 20bit 10bit 

   /**************************************************/
   
   //sel2x1x10  inst42  
   //assign y_data_out_SD[9:0] = (h_switch)? video_data_out[9:0] : audio_hanc_SD[9:0];
   assign y_data_out_SD[9:0] = (h_switch)? audio_hanc_SD[9:0] : video_data_out[9:0]; //pre 20bit 10bit
   
   //lpm_compare1  inst29
   assign line_equate = (video_line_SD[9:0] == 10'd22) ? 1'b1 : 1'b0; // line22_sd
   
   //sel2x1x10  inst37  
   //assign y_data_out_HD[9:0] = (meta_flag)? y_data_dec_HD[9:0] : 10'b0001000000;
   assign y_data_out_HD[9:0] = (meta_flag)?  10'b0001000000 : y_data_dec_HD[9:0];
   //assign y_data_out_HD[9:0] = y_data_dec_HD[9:0];

   
   //sel2x1x10  inst38 
   //assign c_data_out_HD[9:0] = (hanc_switch_HD)? c_data_dec_HD[9:0] : audio_hanc_c[9:0];  
   assign c_data_out_HD[9:0] = (hanc_switch_HD) ? audio_hanc_c[9:0]: c_data_dec_HD[9:0];  
   
   
   /***********************************************************/
   // MUXERS
   /***********************************************************/
   wire [23:0] audio1;
   wire [23:0] audio2;  
   wire [23:0] audio3;
   wire [23:0] audio4;
   wire [23:0] audio5;
   wire [23:0] audio6;
   wire [23:0] audio7;
   wire [23:0] audio8;
   wire [23:0] audio9;
   wire [23:0] audio10;
   wire [23:0] audio11;
   wire [23:0] audio12;
   wire [23:0] audio13;
   wire [23:0] audio14;  
   wire [23:0] audio15;
   wire [23:0] audio16;
   wire [9:0]  audio_hanc_y;
   wire [9:0]  audio_hanc_c;
   wire [1:0]  group_enable;
   wire [15:0] chnl_active_hd;
   wire [4:0]  chnl_active_sd;
   wire [24:0] audio_sdi1;
   wire [24:0] audio_sdi2;
   wire [24:0] audio_sdi3;
   wire [24:0] audio_sdi4;
   wire [24:0] audio_sdi5;
   wire [24:0] audio_sdi6;
   wire [24:0] audio_sdi7;
   wire [24:0] audio_sdi8;
   wire [24:0] audio_sdi9;
   wire [24:0] audio_sdi10;
   wire [24:0] audio_sdi11;
   wire [24:0] audio_sdi12;
   wire [24:0] audio_sdi13;
   wire [24:0] audio_sdi14;
   wire [24:0] audio_sdi15;
   wire [24:0] audio_sdi16;

//altw 18 ff  for data
//altw 18 00  for dolby
   
   
   assign      audio_sdi1[23:0]  = (audio_sdi[0]) ? data1x[23:0]  : ddaa[31:8] ;
   assign      audio_sdi2[23:0]  = (audio_sdi[0]) ? data2x[23:0]  : ddab[31:8] ;
   assign      audio_sdi3[23:0]  = (audio_sdi[0]) ? data3[23:0]   : ddba[31:8] ;
   assign      audio_sdi4[23:0]  = (audio_sdi[0]) ? data4[23:0]   : ddbb[31:8] ;
   assign      audio_sdi5[23:0]  = (audio_sdi[2]) ? data5[23:0]   : ddaa[31:8] ;
   assign      audio_sdi6[23:0]  = (audio_sdi[2]) ? data6[23:0]   : ddab[31:8] ;
   assign      audio_sdi7[23:0]  = (audio_sdi[2]) ? data7[23:0]   : ddba[31:8] ;
   assign      audio_sdi8[23:0]  = (audio_sdi[2]) ? data8[23:0]   : ddbb[31:8] ;
   
   assign      audio_sdi9[23:0]  = (audio_sdi[4]) ? data9[23:0]   : ddaa[31:8] ;
   assign      audio_sdi10[23:0] = (audio_sdi[4]) ? data10[23:0]  : ddab[31:8] ;
   assign      audio_sdi11[23:0] = (audio_sdi[4]) ? data11[23:0]  : ddba[31:8] ;
   assign      audio_sdi12[23:0] = (audio_sdi[4]) ? data12[23:0]  : ddbb[31:8] ;
   assign      audio_sdi13[23:0] = (audio_sdi[6]) ? data13[23:0]  : ddaa[31:8] ;
   assign      audio_sdi14[23:0] = (audio_sdi[6]) ? data14[23:0]  : ddab[31:8] ;
   assign      audio_sdi15[23:0] = (audio_sdi[6]) ? data15[23:0]  : ddba[31:8] ;
   assign      audio_sdi16[23:0] = (audio_sdi[6]) ? data16[23:0]  : ddbb[31:8] ;

   
   /****************************************************/   
   HD_mux MUXERS1
     (		
		.pclk           (RECEIVER_PCLK),
		.reset          (fpga_reset_n ),
		.lrclk          (lrclk        ),
		.c              (c            ),
		.z              (z            ),
		
		.HD1_           (audio_sdi1[23:0]),
		.HD2_           (audio_sdi2[23:0]),
		.HD3_           (audio_sdi3[23:0] ),
		.HD4_           (audio_sdi4[23:0] ),
		.HD5_           (audio_sdi5[23:0] ),
		.HD6_           (audio_sdi6[23:0] ),
		.HD7_           (audio_sdi7[23:0] ),
		.HD8_           (audio_sdi8[23:0] ),
		.HD9_           (audio_sdi9[23:0] ),
		.HD10_          (audio_sdi10[23:0]),
		.HD11_          (audio_sdi11[23:0]),
		.HD12_          (audio_sdi12[23:0]),
		.HD13_          (audio_sdi13[23:0]),
		.HD14_          (audio_sdi14[23:0]),
		.HD15_          (audio_sdi15[23:0]),
		.HD16_          (audio_sdi16[23:0]),

/*
		.HD1_           (ddaa[31:8]),
		.HD2_           (ddaa[31:8]),
		.HD3_           (ddaa[31:8] ),
		.HD4_           (ddaa[31:8] ),
		.HD5_           (ddaa[31:8] ),
		.HD6_           (ddaa[31:8] ),
		.HD7_           (ddaa[31:8] ),
		.HD8_           (ddaa[31:8] ),
		.HD9_           (ddaa[31:8] ),
		.HD10_          (ddaa[31:8]),
		.HD11_          (ddaa[31:8]),
		.HD12_          (ddaa[31:8]),
		.HD13_          (ddaa[31:8]),
		.HD14_          (ddaa[31:8]),
		.HD15_          (ddaa[31:8]),
		.HD16_          (ddaa[31:8]),
*/
/*
		.HD1_           (ddaa[31:8]),  //(data1x[23:0]),
		.HD2_           (ddab[31:8]),  //(data2x[23:0]),
		.HD3_           (ddba[31:8]),  //(data3[23:0] ),
		.HD4_           (ddbb[31:8]),  //(data4[23:0] ),
		.HD5_           (data5[23:0] ),
		.HD6_           (data6[23:0] ),
		.HD7_           (data7[23:0] ),
		.HD8_           (data8[23:0] ),
		.HD9_           (data9[23:0] ),
		.HD10_          (data10[23:0]),
		.HD11_          (data11[23:0]),
		.HD12_          (data12[23:0]),
		.HD13_          (data13[23:0]),
		.HD14_          (data14[23:0]),
		.HD15_          (data15[23:0]),
		.HD16_          (data16[23:0]),

*/
		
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
		.pclk_in          (RECEIVER_PCLK  ),
		.reset            (fpga_reset_n   ),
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

   /***********************************************************/
   // DOLBY DETECTOR
   /***********************************************************/

   wire [32:0] p3;
   wire [32:0] extAES1A;
   wire [32:0] extAES1B;
   wire [32:0] extAES2A;
   wire [32:0] extAES2B;   
   wire [3:0]  extaes1detect;
   wire [3:0]  extaes2detect;
   wire [31:0] J1;

non_audio_detector2 dolby90
  (
   .inputa      (extAES1A[30:7]),
   .inputb      (extAES1B[30:7]),
   .lrclk       (lrclk),
   .status      (p2[15:12])  //(extaes1detect[3:0])
   );
   
non_audio_detector2 dolby91
  (
   .inputa      (extAES2A[30:7]),
   .inputb      (extAES2B[30:7]),
   .lrclk       (lrclk),
   .status      (p2[11:8])  //(extaes2detect[3:0])
   );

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
     
/****************************************************/   
   wire        dolby_eafs_wb;
   wire        dolby_eabc_wb;
   

par_ser_lj  dolby_decoder1
  (
   .lrclk     (lrclk),
   .sclk      (sclk ),
   .audio1    (data1x[23:0]),
   .audio2    (data2x[23:0]),
   .data      (data_1),
   .lrclk_out (dolby_eafs_wb), // source for EAFS
   .sclk_out  (dolby_eabc_wb)  // source for EABC
   );


   //altw 19 00 for RECEIVER
   //altw 19 ff for dolby
 
   assign      DOLBY_EAFS = (audio_dolby[0]) ? dolby_eafs_wb : RECEIVER_WCLK;
   assign      DOLBY_EABC = (audio_dolby[0]) ? dolby_eabc_wb : ~RECEIVER_ACLK;
  
   
   
par_ser_lj  dolby_decoder32
  (
   .lrclk     (lrclk),
   .sclk      (sclk ),
   .audio1    (data3[23:0]),
   .audio2    (data4[23:0]),
   .data      (data_2),
   .lrclk_out (),
   .sclk_out  ()
   );
   
par_ser_lj  dolby_decoder45
  (
   .lrclk     (lrclk),
   .sclk      (sclk ),
   .audio1    (data5[23:0]),
   .audio2    (data6[23:0]),
   .data      (data_3),
   .lrclk_out (),
   .sclk_out  ()
   );
   
par_ser_lj  dolby_decoder57
  (
   .lrclk     (lrclk),
   .sclk      (sclk ),
   .audio1    (data7[23:0]),
   .audio2    (data8[23:0]),
   .data      (data_4),
   .lrclk_out (),
   .sclk_out  ()
   ); 


   wire        dolby_ead_wb;
   
switch4x1  dolby_decoder56
  (
   .in1      (data_1),
   .in2      (data_2),  
   .in3      (data_3),
   .in4      (data_4),
   .sel1     (sel_dolby[2]), //(~J1[27]),
   .sel2     (sel_dolby[3]), //(~J1[28]),
   .out1     (dolby_ead_wb) // source for EAD
   );
   
   //altw 19 00 for RECEIVER
   //altw 19 ff for dolby
   assign      DOLBY_EAD = (audio_dolby[0]) ? dolby_ead_wb : RECEIVER_AOUT_1_2;

   
LJ_par dolby_decoder47
  (
   .I2S_1     (DOLBY_DADA),
   .LRCK_IN   (DOLBY_EAFS),
   .SCLK      (DOLBY_EABC),
   .LRCK_OUT  (lrclk),

   .CH1A      (ddaa[31:0]),
   .CH1B      (ddab[31:0]),
   .zero      (zero1)
   );
   
LJ_par dolby_decoder50
  (
   .I2S_1     (DOLBY_DADB),
   .LRCK_IN   (DOLBY_EAFS),
   .SCLK      (DOLBY_EABC),
   .LRCK_OUT  (lrclk),

   .CH1A      (ddba[31:0]),
   .CH1B      (ddbb[31:0]),
   .zero      (zero2)
   );

LJ_par dolby_decoder51
  (
   .I2S_1     (DOLBY_DADC),
   .LRCK_IN   (DOLBY_EAFS),
   .SCLK      (DOLBY_EABC),
   .LRCK_OUT  (lrclk),

   .CH1A      (ddca[31:0]),
   .CH1B      (ddcb[31:0]),
   .zero      (zero3)
   );
   
LJ_par dolby_decoder52
  (
   .I2S_1     (DOLBY_DADD),
   .LRCK_IN   (DOLBY_EAFS),
   .SCLK      (DOLBY_EABC),
   .LRCK_OUT  (lrclk),

   .CH1A      (ddda[31:0]),
   .CH1B      (dddb[31:0]),
   .zero      ()
   );


LJ_par dolby_decoder53
  (
   .I2S_1     (DOLBY_DADM),
   .LRCK_IN   (DOLBY_EAFS),
   .SCLK      (DOLBY_EABC),
   .LRCK_OUT  (lrclk),

   .CH1A      (ddma[31:0]),
   .CH1B      (ddmb[31:0]),
   .zero      ()
   );


   assign AT90_FPGA2 = DOLBY_ERR;
   assign META        = DOLBY_META_IN;
   //assign DOLBY_RESET = AT90_FPGA1;
   assign DOLBY_RESET = fpga_reset_n;
   assign cat_map_err = zero1 & ~zero2 & ~zero3;
   //assign DOLBY_DLM0  = ~J1[16];
   //assign DOLBY_DLM1  = ~J1[16];
   //assign DOLBY_DLM2  = ~J1[16];
   
   assign DOLBY_DLM0  = dialnorm_dolby[0];  //1'b1;
   assign DOLBY_DLM1  = dialnorm_dolby[1];  //1'b1;
   assign DOLBY_DLM2  = dialnorm_dolby[2];  //1'b1;   
   assign DOLBY_PME   = 1'b1;
   assign DOLBY_PRG0  = 1'b1;
   assign DOLBY_PRG1  = 1'b1;
   assign DOLBY_PRG2  = 1'b1;
   assign DOLBY_PLS   = 1'b1; 
   assign DOLBY_MAP0  = 1'b1;  
   assign DOLBY_MAP1  = 1'b1;
   assign DOLBY_PDN   = 1'b1;
   assign DOLBY_ACS   = 1'b1; 
   assign DOLBY_PLE   = 1'b1;
   assign DOLBY_PGP   = 1'b0;
   assign DOLBY_SYNC  = 1'b0;
   assign DOLBY_DABC  = DOLBY_EABC;
   assign DOLBY_DAFS  = DOLBY_EAFS;
   

   /***********************************************************/
   // CONTROL META DATA INTERFACE
   /***********************************************************/
   wire [10:0] video_line;
   wire [9:0]  meta_data_out;
   wire [31:0] status;
   wire        cat_error;
   wire [31:0] p2;
   wire [9:0]  meta_data_out_fifo;
   wire [31:0] sd_demux_status;
   wire [3:0]  group_det_hd;
   wire        cnt_fsynch;
   wire        q_in1;
   wire        q_in2;
  
   
/****************************************************/   
meta_data_detector  cntl_inst17
  (
   .clock           (RECEIVER_PCLK),
   .y_vanc_data_in  (y_vanc_data[9:0]),
   .Video_line      (video_line[10:0]),
   .meta_flag       (meta_flag),
   .sdi_lock        (sdi_lock),
   .sd_lock         (sd_lock),
   .fr50_lock       (fr50_lock ),
   .fr60_lock       (fr60_lock ),
   .lock_1080       (lock_1080 ),
   .lock_720         (lock_720   ),
   .vanc_meta_detect(vanc_meta_detect ),
   .lock_525        (NTSC_lock),	  
   .lock_625        (PAL_lock),
   .det1001         (det1001),
   .fr30_lock       (fr30_lock ),
   .fr25_lock       (fr25_lock ),
   .fr24_lock       (fr24_lock ),
   .reset           (fpga_reset_n),

   .meta_data_out   (meta_data_out[9:0]),
   .status          (status[31:0]),
   .write_flag      (write_flag  ),
   .test            (test)  // I think this is an error in the old design

   );

lpm_fifo0 cntl_inst8
  (
   .data    (meta_data_out[9:0]),
   .wrreq   (write_flag),
   .wrclk   (RECEIVER_PCLK),
   .rdreq   (fifo_read_en),
   .rdclk   (fifo_read_clock),
   .wrempty (wrempty),
   .q       (meta_data_out_fifo[9:0]),
   .rdempty (rdempty)
   );


cntrl_tdm_if
  (
   .fsin            (AT90_FPGA8),    // from atmel
   .sclkin          (AT90_FPGA9),    // from atmel
   .datain          (AT90_FPGA10),   // from atmel
   .datain2         (DSP_DAI_P4),    // from sharc
   .p1              (status[31:0]),
   .p2              (p2[31:0]),
   .p3              (sd_demux_status[31:0]),
   .p4              (p3[31:0]),
   .meta_data       (meta_data_out_fifo[7:0]),

   .fsout           (DSP_DAI_P1), //to sharc
   .sclkout         (DSP_DAI_P2), //to sharc
   .dataout         (DSP_DAI_P3), //to sharc
   .test            ( ),
   .dataout2        (AT90_FPGA11), //to atmel from sharc
   .J1              (J1[31:0]),
   .fifo_read_en    (fifo_read_en),
   .fifo_read_clock (fifo_read_clock)
   );
   

     //lpm_compare0  inst10
   assign aeb = (video_line[10:0] == 11'd22) ? 1'b1 : 1'b0;
 
   assign FPGA_GPIO1_N  = J1[24];
   assign FPGA_GPIO2_N  = J1[25];
   
   assign p2[31]        = tdm_sync2;    
   assign p2[30]        = tdm_sync1; 
   assign p2[29]        = cat_map_err;    
   assign p2[28]        = cat_error;  
   assign p2[27]        = sd_out_grp1_det; 
   assign p2[26]        = sd_fifo_full;  
   assign p2[25]        = FPGA_GPIO1_P; 
   assign p2[24]        = FPGA_GPIO2_P;   
   assign p2[23:16]     = 8'h79;
  // assign p2[15:12]     = extaes1detect[3:0];
  // assign p2[11:8]      = extaes2detect[3:0];

   
   assign p2[7:4]       = 4'h7;
   assign p2[3]         = group_det_hd[3];
   assign p2[2]         = group_det_hd[2];
   assign p2[1]         = group_det_hd[1];
   assign p2[0]         = group_det_hd[0];

   assign ctl_fsynch = AT90_FPGA8;
   
   
 always @(posedge aeb ) begin 
      if (ctl_fsynch == 0) begin 
	 //reset state
         q_in1 <= 1'b0;
      end else begin
	 // out of reset ( mission mode)
	 q_in1 <= 1'b1;
      end
 end
   
always @(negedge line_equate  ) begin 
      if (ctl_fsynch == 0) begin 
	 //reset state
         q_in2 <= 1'b0;
      end else begin
	 // out of reset ( mission mode)
	 q_in2 <= 1'b1;
      end
 end
   
 //switch2x1  inst61
 assign AT90_FPGA0  = (sd_hd) ? q_in1 : q_in2;

   
   /***********************************************************/
   // Audio IO and Clocks
   /***********************************************************/
   wire [31:0] data9;
   wire [31:0] data10;
   wire [31:0] data11;
   wire [31:0] data12;
   wire [31:0] data13;
   wire [31:0] data14;
   wire [31:0] data15;
   wire [31:0] data16;
 
   wire [31:0] aes1A;
   wire [31:0] aes2A;
   wire [31:0] aes1B;
   wire [31:0] aes2B;

   wire [9:0]  SD_hanc;

   /****************************************************/
 /*  
   audio_tdm  audio_inst40
     (
      .mclk     (PLL1705_AUDIO_CLOCK),
      .sclk	(sclk),
      .lrclk	(lrclk),
      .HD1_	(data1x[23:0] ), 
      .HD2_	(data2x[23:0] ), 
      .HD3_	(data3[23:0] ), 
      .HD4_	(data4[23:0] ), 
      .HD5_	(data5[23:0] ), 
      .HD6_	(data6[23:0] ), 
      .HD7_	(data7[23:0] ), 
      .HD8_	(data8[23:0] ), 
      .HD9_	(data9[23:0] ), 
      .HD10_	(data10[23:0] ),
      .HD11_	(data11[23:0] ),
      .HD12_	(data12[23:0] ),
      .HD13_	(data13[23:0] ),
      .HD14_    (data14[23:0] ),
      .HD15_    (data15[23:0] ),
      .HD16_    (data16[23:0] ),
      .AES1_chA (ddma[31:8]    ),
      .AES1_chB (ddmb[31:8]    ),
      .TDM_IN1  (DSP_DAI_P17   ),
      .TDM_IN2  (DSP_DAI_P18   ),
      .cntl     (           ),

      .TDM_OUT1  (DSP_DAI_P10),
      .TDM_OUT2  (DSP_DAI_P11),
      .TDM_FSYNC (DSP_DAI_P8),
      .TDM_SCLK  (DSP_DAI_P9),
      
      .OUT1_     (audio1[23:0]),
      .OUT2_     (audio2[23:0]),
      .OUT3_     (audio3[23:0]),
      .OUT4_     (audio4[23:0]),
      .OUT5_     (audio5[23:0]),
      .OUT6_     (audio6[23:0]),
      .OUT7_     (audio7[23:0]),
      .OUT8_     (audio8[23:0]),
      .OUT9_     (audio9[23:0]),
      .OUT10_    (audio10[23:0]),
      .OUT11_    (audio11[23:0]),
      .OUT12_    (audio12[23:0]),
      .OUT13_    (audio13[23:0]),
      .OUT14_    (audio14[23:0]),
      .OUT15_    (audio15[23:0]),
      .OUT16_    (audio16[23:0]),

      .AES1      (FPGA_AES_OUT1),
      .AES2	 (FPGA_AES_OUT2),
      .AES3	 (FPGA_AES_OUT3),
      .AES4	 (FPGA_AES_OUT4),
      .AES5	 (FPGA_AES_OUT5),
      .AES6	 (FPGA_AES_OUT6),
      .AES7	 (FPGA_AES_OUT7),
      .AES8	 (FPGA_AES_OUT8),
      .AES9	 (     ),
      
      .sync1	 (tdm_sync1     ),
      .sync2	 (tdm_sync2     )
      );
 
*/
 audio_par_aes_4  audio_par_aes_4_inst
     (
      .lrclk	(lrclk),
      .mclk     (PLL1705_AUDIO_CLOCK),
      .sclk	(sclk),
  
      .audio1z    (audio1[23:0] ),
      .audio2z    (audio2[23:0] ),
      .audio3z    (audio3[23:0] ),
      .audio4z    (audio4[23:0] ),
      .audio5z    (audio5[23:0] ),
      .audio6z    (audio6[23:0] ),
      .audio7z    (audio7[23:0] ),
      .audio8z    (audio8[23:0] ),

      .out1      (FPGA_AES_OUT5),
      .out2	 (FPGA_AES_OUT6),
      .out3	 (FPGA_AES_OUT7),
      .out4	 (FPGA_AES_OUT8)
        
      );
  
   aud24x5_tdm_original  aud24x5_tdm_original_inst0
     (
      .sclk	  (sclk        ),  
      .lrclk	  (lrclk       ),
      .mclk       (PLL1705_AUDIO_CLOCK),
      .audio1_x   (24'h123456  ),
      .audio2_x	  (data1x[23:0]), 
      .audio3_x	  (data2x[23:0]), 
      .audio4_x	  (data3[23:0] ), 
      .audio5_x	  (data4[23:0] ), 
      .audio6_x	  (data5[23:0] ), 
      .audio7_x	  (data6[23:0] ), 
      .audio8_x	  (data7[23:0] ), 
      .audio9_x	  (data8[23:0] ), 
      .audio10_x  (data9[23:0] ), //ddaa

      .tdm_fsynch (DSP_DAI_P8  ),
      .tdm_data   (DSP_DAI_P10 ),
      .tdm_sclk   (DSP_DAI_P9  )

      );


   wire        DSP_DAI_P17_BP;
   assign      DSP_DAI_P17_BP = (bypass_dsp) ? DSP_DAI_P17 : DSP_DAI_P10;
   
   wire        DSP_DAI_P18_BP;
   assign      DSP_DAI_P18_BP = (bypass_dsp) ? DSP_DAI_P18 : DSP_DAI_P11;
   	  
  
   tdm_24x5x2  tdm_24x5x2_inst
     (
      .mclk             (PLL1705_AUDIO_CLOCK),
      .tdm_data1        (DSP_DAI_P17_BP        ),
      .tdm_data2        (DSP_DAI_P18_BP        ),
      .tdm_fsynch       (TDM_FSYNCH         ),

      .sync1	        (tdm_sync1          ),
      .sync2	        (tdm_sync2          ),
      
      .audio1x    (audio1[23:0]),
      .audio2x    (audio2[23:0]),
      .audio3x    (audio3[23:0]),
      .audio4x    (audio4[23:0]),
      .audio5x    (audio5[23:0]),
      .audio6x    (audio6[23:0]),
      .audio7x    (audio7[23:0]),
      .audio8x    (audio8[23:0]),
      .audio9x    (audio9[23:0]),
      .audio10x   (audio10[23:0]),
      .audio11x   (audio11[23:0]),
      .audio12x   (audio12[23:0]),
      .audio13x   (audio13[23:0]),
      .audio14x   (audio14[23:0]),
      .audio15x   (audio15[23:0]),
      .audio16x   (audio16[23:0])
      );   

 
  aud24x5_tdm_original  aud24x5_tdm_original_inst1
     (
      .sclk	  (sclk        ), 
      .lrclk	  (lrclk),
      .mclk       (PLL1705_AUDIO_CLOCK),
      .audio1_x   (data10[23:0]),
      .audio2_x	  (data11[23:0]), 
      .audio3_x	  (data12[23:0]), 
      .audio4_x	  (data13[23:0] ), 
      .audio5_x	  (data14[23:0] ), 
      .audio6_x	  (data15[23:0] ), 
      .audio7_x	  (data16[23:0] ), 
      .audio8_x	  (24'h123456   ), 
      .audio9_x	  (24'h654321   ), 
      .audio10_x  (24'hABCDEF   ),
      .tdm_fsynch (  ),
      .tdm_data   (DSP_DAI_P11_DSP  ),
      .tdm_sclk   (  )

      );
 
  
   det1001 audio_inst75
     (
      .refclk  (VCO_OUT1),
      .pclk    (pll_c0),
      .out1    (ICS662_SEL3),
      .out2    (det1001)
      );
   
   switch2x1 audio_inst73
     (
      .in1   (ICS662_HDCLK),
      .in2   (RECEIVER_PCLK),
      .sel   (sd_hd),
      .out1  (PLL1705_XT1)
      );
  
   I2S_par2 audio_inst77
     (
      .I2S_1     (AD1895_SDATA_IN1),
      .LRCK_IN   (AD1895_SCLK_IN1),
      .SCLK      (AD1895_LRCLK_IN1),
      .LRCK_OUT  (AD1895_SCLK_IN1),
      .CH1A      (extAES1A[31:0]),
      .CH1B      (extAES1B[31:0]),
      .ZERO      ()
      );
   	
   I2S_par2 audio_inst89
     (
      .I2S_1     (AD1895_SDATA_IN2),
      .LRCK_IN   (AD1895_SCLK_IN2 ),
      .SCLK      (AD1895_LRCLK_IN2),
      .LRCK_OUT  (AD1895_SCLK_IN2 ),
      .CH1A      (extAES2A[31:0]  ),
      .CH1B      (extAES2B[31:0]  ),
      .ZERO      ()
      );   
  
   I2S_par2 audio_inst33
     (
      .I2S_1     (AD1895_SDATA1_O),
      .LRCK_IN   (lrclk ),
      .SCLK      (sclk  ),
      .LRCK_OUT  (lrclk ),
      .CH1A      (aes1A[31:0]),
      .CH1B      (aes1B[31:0]),
      .ZERO      ()
      );
   	
   I2S_par2 audio_inst60
     (
      .I2S_1     (AD1895_SDATA2_O),
      .LRCK_IN  (lrclk),
      .SCLK      (sclk),
      .LRCK_OUT (lrclk),
      .CH1A      (aes2A[31:0]),
      .CH1B      (aes2B[31:0]),
      .ZERO      ()
      );
   
/****************************************************/   
   I2S_clk_gen_cuz  audio_inst35
     (
      .FS256X     (PLL1705_AUDIO_CLOCK),
      .reset      (fpga_reset_n),
      .FSYNCH     (lrclk),
      .SCLK       (sclk),
      .C          (c),
      .U          (u),
      .Z          (z)
      );

   assign VCO_DN1 = 1'b0;
   assign VCO_DN2 = 1'b0;
   assign VCO_UP1 = 1'b0;
   assign VCO_UP2 = 1'b0;
   
   assign CS8416_AES1  =  FPGA_OUT1_RX;
   assign CS8416_AES2  =  FPGA_OUT2_RX;
   assign CS8416_AES_2 =  FPGA_OUT3_RX;
   assign CS8416_AES_2 =  FPGA_OUT3_RX;
   
   assign ICS662_SEL0 =  1'b1;
   assign ICS662_SEL1 =  1'b1;
   assign ICS662_SEL2 =  1'b1;
   
   assign ICS662_REF_IN = RECEIVER_PCLK;

   assign AD1895_LRCLK1_O = lrclk;
   assign AD1895_LRCLK2_O = lrclk;
     
   assign AD1895_SCLK1_O = sclk;
   assign AD1895_SCLK2_O = sclk;
   
   assign AD1895_BYPASS_1 = sclk;
   assign AD1895_BYPASS_2 = sclk;

   assign AD1895_MCLK_IN1 = PLL1705_AUDIO_CLOCK;
   assign AD1895_MCLK_IN2 = PLL1705_AUDIO_CLOCK;
  

   /***********************************************************/
   // Ingress
   /***********************************************************/
  
 ingress ingress_inst
   (
    .RECEIVER_PCLK (RECEIVER_PCLK ),
    .y_data_in     (y_data_in[9:0]),
    .c_data_in     (c_data_in[9:0]),
    .hd_lock       (hd_lock       ),
    .sd_lock       (sd_lock       ),
    .sd_hd         (sd_hd         ),
    .fpga_reset_n  (fpga_reset_n  ),                 
//    .c_hanc_data   (c_hanc_data[9:0]),
    .lrclk         (lrclk         ),
//    .eav           (eav           ),    		  
    .y_data_dec_HD (y_data_dec_HD[9:0]),
    .c_data_dec_HD (c_data_dec_HD[9:0]),
    .video_line    (video_line[10:0]  ),
    .hblanking_HD  (hblanking_HD  ),
    .hanc_switch_HD(hanc_switch_HD),
    .hanc_space_HD (hanc_space_HD ),
        	       	         
    .meta_flag     (meta_flag     ),
    .y_vanc_data   (y_vanc_data[9:0]  ),
    .vertical      (vertical      ),
    .fr24_lock     (fr24_lock     ),
    .fr25_lock     (fr25_lock     ),
    .fr30_lock     (fr30_lock     ),
    .fr50_lock     (fr50_lock     ),
    .fr60_lock     (fr60_lock     ),
    .lock_1080     (lock_1080     ),
    .lock_720      (lock_720      ),
    .error1	   (error1	  ),

    .vanc_meta_detect (vanc_meta_detect),
    .line1	      (line1	       ),   
    .test1	      (test1	       ), 
                   
    .video_data_out  (video_data_out[9:0] ),  
    .SD_hanc         (SD_hanc[9:0]        ),       
    .video_line_SD   (video_line_SD[9:0]  ),   
    .horizontal      (horizontal          ),  
    .h_switch        (h_switch            ),  
    .PAL_lock        (PAL_lock            ),  
    .NTSC_lock       (NTSC_lock           ),      
    
    .group_det_hd(group_det_hd), 
    .srclock1    (srclock1    ),	 
    .TP1         (TP1         ),		 
    .TP2         (TP2         ),           
    
    .data1x      (data1x[23:0] ), 
    .data2x      (data2x[23:0] ), 
    .data3       (data3[23:0]  ), 
    .data4       (data4[23:0]  ), 
    .data5       (data5[23:0]  ), 
    .data6       (data6[23:0]  ), 
    .data7       (data7[23:0]  ), 
    .data8       (data8[23:0]  ), 
    .data9       (data9[23:0]  ), 
    .data10	 (data10[23:0] ),
    .data11	 (data11[23:0] ),
    .data12	 (data12[23:0] ),
    .data13	 (data13[23:0] ),
    .data14	 (data14[23:0] ),
    .data15	 (data15[23:0] ),
    .data16	 (data16[23:0] ),

    .p3          (p3[31:0]),
    
    .ddaa      (ddaa[31:8]),
    .ddab      (ddab[31:8]),
    .ddba      (ddba[31:8]),
    .ddbb      (ddbb[31:8]),
    .ddca      (ddca[31:8]),
    .ddcb      (ddcb[31:8]),
    .ddda      (ddda[31:8]),
    .dddb      (dddb[31:8]),	
    
    .sd_demux_status(sd_demux_status),
    .sd_test1          (sd_test1       ),	       
    .sd_test2          (sd_test2       ),	       
    .sd_test3          (sd_test3       ),	       
    .sd_test4          (sd_test4       )
    );





   
   
   /***********************************************************/
   // SERDES I/O STATUS
   /***********************************************************/
   
   wire   sd_hd;
   wire   lock59;
   
   /***********************************************************/
   // CS8416  Inerface
   /***********************************************************/


   assign 	     CS8416_CLK2 = ~CS8416_SEL2 & CS8416_CLK1 & CS8416_SEL1 ;
   assign 	     CS8416_IN2  = ~CS8416_SEL2 & CS8416_IN1  & CS8416_SEL1; 
   assign 	     CS8416_OUT1 = ~CS8416_SEL2?CS8416_OUT2:1'bz ;
   
   
   
  /***********************************************************/
   // SPI  Inerface
   /***********************************************************/
   
   //wire   sd_hd;
   //wire   lock59;
   wire [7:0] 	     dolby_stat;
   
   
   //assign SERIALIZER_SCLK = FPGA_LED_CLK;  
   //assign RECEIVER_STANDBY     = 1'b0;
   //assign RECEIVER_SDO_EN      = 1'b0;
   //assign RECEIVER_AUDIO_EN	  = 1'b1;
   //assign RECEIVER_IPROC_EN	  = 1'b1;
   //assign RECEIVER_20BIT_10BIT = 1'b1;
   //assign RECEIVER_TIM_861	  = 1'b0;
   //assign RECEIVER_SW_EN	  = 1'b0;
   
   
   assign RECEIVER_SCLK   = FPGA_LED_CLK;
   assign SERIALIZER_SCLK = FPGA_LED_CLK;
   assign dolby_stat[0]   = DOLBY_ERR;
   assign dolby_stat[1]   = DOLBY_RESET;
   assign dolby_stat[2]   = DOLBY_MAP0;
   assign dolby_stat[3]   = DOLBY_MAP1; 
   assign dolby_stat[4]   = DOLBY_PRG0;
   assign dolby_stat[5]   = DOLBY_PRG1;
   assign dolby_stat[6]   = DOLBY_PRG2;
   assign dolby_stat[7]   = DOLBY_PDN; 
   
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
      .SERIALIZER_SEL0      	 (/*SERIALIZER_SEL0*/    	),
      .SERIALIZER_SEL1      	 (/*SERIALIZER_SEL1*/      	),
      .SERIALIZER_SDO_EN    	 (SERIALIZER_SDO_EN    	),
      .SERIALIZER_ANC_BLANK 	 (SERIALIZER_ANC_BLANK 	),
      .SERIALIZER_IOPROC    	 (SERIALIZER_IOPROC    	),
      .SERIALIZER_RESET_N    	 (SERIALIZER_RESET_N   	),
    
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

      .CS8416_SEL2               (/*CS8416_SEL2 */          ),
  

      .loopback         (loopback),
      .audio_aes        (audio_aes[7:0]),
      .audio_sdi        (audio_sdi[7:0]),
      .audio_dolby      (audio_dolby[7:0]),
      .dialnorm_dolby   (dialnorm_dolby[7:0]),
      .sel_dolby        (sel_dolby[7:0]),
    
      .dolby_stat       (dolby_stat[7:0]),

		     
      .bypass_dsp       (bypass_dsp),
     
      .sd_hd            (),
      .hd_lock          (),
      .lock59           ()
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

   always @(posedge RECEIVER_PCLK) begin
      if (data8[23:0] == data9[23:0]) begin
	 test_out1 <= 1;
      end else begin
	 test_out1 <=0;
      end
      if (J1[31:0] == 32'h00000000) begin 
	 test_out2 <= 1;
      end else begin
	 test_out2 <=0;
      end
   end

   
   assign     LED11 = clock4_cnt[24];// vco2
  // assign     LED10 = clock3_cnt[27];
  // assign     LED9  = clock1_cnt[24]; // vco1
  // assign     LED8  = clock2_cnt[27]; //pclk
   
   //assign     TP1   = VCO_OUT1;
   //assign     TP2   = SERIALIZER_DIN[2];
   assign     TP3   = RECEIVER_AOUT_1_2;
   assign     TP4   = RECEIVER_AOUT_3_4;
   assign     TP5   = RECEIVER_AOUT_5_6;
   assign     TP6   = test_out1;              //  serializer_pll_locked;
   assign     TP7   = test_out2;
   
   always @(posedge VCO_OUT1 or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         clock1_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 27 MHZ
	 clock1_cnt <= clock1_cnt +1;
      end
   end
   
   always @(posedge RECEIVER_PCLK  or negedge fpga_reset_n ) begin // 150 MHZ
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         clock2_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 148.5 MHZ
	 clock2_cnt <= clock2_cnt+ 1;
      end
   end

  always @(posedge RECEIVER_PCLK_PLL  or negedge fpga_reset_n ) begin // 150 MHZ
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         clock3_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 148.5 MHZ
	 clock3_cnt <= clock3_cnt+ 1;
      end
   end


  always @(posedge VCO_OUT2 or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         clock4_cnt <= 1'b0;
	 
      end else begin
	 // out of reset ( mission mode)) begin // 27 MHZ
	 clock4_cnt <= clock4_cnt +1;
      end
   end

   


   /***********************************************************/
   // SFL
   /***********************************************************/  
   serial_flash_loader	serial_flash_loader_inst
     (
      .noe_in ( 1'b0 )
      );
   
   /***********************************************************/
   // AES output
   /***********************************************************/
   wire ch1_2;
   wire ch3_4;
   wire ch5_6;
   wire ch7_8;
   wire i2s1;
   wire i2s2;
   wire i2s3;
   wire i2s4;   
   wire i2s_mclk;
   wire i2s_sclk;
   wire i2s_lrclk;
   wire dada;
   wire dadb;
   wire dadc;
   wire dadd;
   //wire lrdelay8;
   reg [7:0] lrdelay8_reg;

   always @(posedge RECEIVER_ACLK or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         dada <= 1'b0;
	 dadb <= 1'b0;
	 dadc <= 1'b0;
	 dadd <= 1'b0;
      end else begin
	 dada <= DOLBY_DADA;
	 dadb <= DOLBY_DADB;
	 dadc <= DOLBY_DADC;
	 dadd <= DOLBY_DADD;
      end // else: !if(fpga_reset_n == 0)
   end // always @ (posedge RECEIVER_ACLK or negedge fpga_reset_n)
   
   
   always @(posedge sclk or negedge fpga_reset_n) begin 
      if (fpga_reset_n == 0) begin              // except or reset_n
	 //reset state
         lrdelay8_reg <= 0;
      end else begin 
	 lrdelay8_reg[7:1] <= lrdelay8_reg[6:0];
	 lrdelay8_reg[0]   <= DOLBY_DAFS;
      end // else: !if(fpga_reset_n == 0)
   end // always @ (posedge RECEIVER_ACLK or negedge fpga_reset_n)  
   
   i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst1_2
     (
      .data      (ch1_2),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (data1x[23:0]),
      .audio2    (data2x[23:0])
      );

  i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst9_10
     (
      .data      (ch9_10),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (ddaa[31:8]),
      .audio2    (ddab[31:8])
      );
  
   i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst3_4
     (
      .data      (ch3_4),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (data3[23:0]),
      .audio2    (data4[23:0])
      );
   
  i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst11_12
     (
      .data      (ch11_12),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (ddba[31:8]),
      .audio2    (ddbb[31:8])
      );
   
  i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst5_6
     (
      .data      (ch5_6),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (data5[23:0]),
      .audio2    (data6[23:0])
      );

 i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst13_14
     (
      .data      (ch13_14),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (ddaa[31:8]),
      .audio2    (ddab[31:8])
      );

   
   i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst7_8
     (
      .data      (ch7_8),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (data7[23:0]),
      .audio2    (data8[23:0])
      );
 i2s_48_par_ser_reva i2ss_48_par_ser_reva_inst15_16
     (
      .data      (ch15_16),
      .lrclk_out (),
      .sclk_out  (),
      .lrclk     (lrclk),
      .sclk      (sclk),
      .audio1    (ddba[31:8]),
      .audio2    (ddbb[31:8])
      );


   //altw 17 00 for ch
   //altw 17 01 for RECEIVER_AOUT
  
   assign i2s1 = (audio_aes[0]) ? ch1_2 : ch9_10;    //DOLBY_DADA;  // dada;
   assign i2s2 = (audio_aes[0]) ? ch3_4 : ch11_12;   //DOLBY_DADB;  // dadb;
   
   assign i2s3 = (audio_aes[2]) ? ch5_6 : ch13_14;   //DOLBY_DADC;  // dadc ;
   assign i2s4 = (audio_aes[2]) ? ch7_8 : ch15_16;   //DOLBY_DADD;  // dadd ;

   //assign i2s_mclk  = (audio_aes[0]) ? PLL1705_AUDIO_CLOCK  : PLL1705_AUDIO_CLOCK;  //RECEIVER_AMCLK ;   
   //assign i2s_lrclk = (audio_aes[0]) ? dolby_eafs_wb : RECEIVER_WCLK  ;   //  RECEIVER_WCLK ;
   //assign i2s_sclk  = (audio_aes[0]) ? ~sclk  : sclk;                   //RECEIVER_ACLK ;

   assign i2s_mclk  = PLL1705_AUDIO_CLOCK  ;  //RECEIVER_AMCLK ;   
   assign i2s_lrclk = dolby_eafs_wb        ;  //  RECEIVER_WCLK ;
   assign i2s_sclk  = ~sclk                ;  //RECEIVER_ACLK ;



   
   i2sx4_aes i2sx4_aes_inst
     (
      .mclk	(i2s_mclk),    //(PLL1705_AUDIO_CLOCK), //(RECEIVER_AMCLK),
      .lrclk	(i2s_lrclk),   //(lrclk),  //(RECEIVER_WCLK),
      .sclk	(i2s_sclk),    //(sclk) ,  //(RECEIVER_ACLK),
      .i2s1	(i2s1),   //(RECEIVER_AOUT_1_2),
      .i2s2	(i2s2),   //(RECEIVER_AOUT_3_4),
      .i2s3	(i2s3),   //(RECEIVER_AOUT_5_6),
      .i2s4	(i2s4),   //(RECEIVER_AOUT_7_8),
      .u1	(1'b0),
      .c1	(1'b0),
      .v1	(1'b0),
      .aes1	(FPGA_AES_OUT1),
      .aes2	(FPGA_AES_OUT2),
      .aes3	(FPGA_AES_OUT3),
      .aes4	(FPGA_AES_OUT4),    
      .tcb	(), 
      .test  	(),   
      );

   
endmodule // m6205c
