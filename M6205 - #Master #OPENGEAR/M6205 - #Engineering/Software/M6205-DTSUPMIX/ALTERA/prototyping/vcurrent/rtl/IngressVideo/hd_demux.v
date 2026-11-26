//
//
//     
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module hd_demux
  (
   output wire  [63:32]  stupid,        
   input wire         pclk ,
   input wire         reset_n       ,
   input wire         eav           , 
   input wire         lrclk         ,
   input wire [9:0]   hanc_data_c   ,

   output reg [23:0]  audio1, 
   output reg [23:0]  audio2, 
   output reg [23:0]  audio3, 
   output reg [23:0]  audio4,   
   output reg [23:0]  audio5, 
   output reg [23:0]  audio6, 
   output reg [23:0]  audio7, 
   output reg [23:0]  audio8,   
   output reg [23:0]  audio9, 
   output reg [23:0]  audio10, 
   output reg [23:0]  audio11, 
   output reg [23:0]  audio12,   
   output reg [23:0]  audio13, 
   output reg [23:0]  audio14, 
   output reg [23:0]  audio15, 
   output reg [23:0]  audio16,   
  
   output reg [3:0]  group_det_hd
   
   );
   
   wire   group1          ;
   wire   group1_pres     ;
   wire   group2          ;
   wire   group2_pres     ;
   wire   group3          ;
   wire   group3_pres     ;
   wire   group4          ;
   wire   group4_pres     ;

   assign group_det_hd[0] = group1_pres ;
   assign group_det_hd[1] = group2_pres ;
   assign group_det_hd[2] = group3_pres ;
   assign group_det_hd[3] = group4_pres ;
  
   assign stupid[62:39]  = hd_fifo1[62:39];
//   assign stupid[63]     = rdempty_1a;

   assign audio1[23:0]  = hd_fifo1[62:39];
   assign audio2[23:0]  = hd_fifo1[30:7];
   assign audio3[23:0]  = hd_fifo2[62:39];
   assign audio4[23:0]  = hd_fifo2[30:7];
   assign audio5[23:0]  = hd_fifo3[62:39];
   assign audio6[23:0]  = hd_fifo3[30:7];
   assign audio7[23:0]  = hd_fifo4[62:39];
   assign audio8[23:0]  = hd_fifo4[30:7]; 
   assign audio9[23:0]  = hd_fifo5[62:39];
   assign audio10[23:0] = hd_fifo5[30:7];
   assign audio11[23:0] = hd_fifo6[62:39];
   assign audio12[23:0] = hd_fifo6[30:7];
   assign audio13[23:0] = hd_fifo7[62:39];
   assign audio14[23:0] = hd_fifo7[30:7];
   assign audio15[23:0] = hd_fifo8[62:39];
   assign audio16[23:0] = hd_fifo8[30:7]; 
 
 
   wire  [63:0]  audioa	  ;
   wire  [63:0]  audiob	  ;
   wire  [63:0]  hd_fifo1;
   wire  [63:0]  hd_fifo2;
   wire  [63:0]  hd_fifo3;
   wire  [63:0]  hd_fifo4;
   wire  [63:0]  hd_fifo5;
   wire  [63:0]  hd_fifo6;
   wire  [63:0]  hd_fifo7;
   wire  [63:0]  hd_fifo8;
  

   wire [12:0] 	 clock_phase_data1;
   
   
   /***********************************************************/
   // audio group detyector HD
   /***********************************************************/
   audio_group_detector_HD  audio_group_detector_HD_inst
     (
      
      .clock             (pclk  ), 
      
      .eav	         (eav	         ),
      .data              (hanc_data_c    ),  
      .group1            (group1         ),
      .group1_pres       (group1_pres    ),
      .group2            (group2         ),
      .group2_pres       (group2_pres    ),
      .group3            (group3         ),
      .group3_pres       (group3_pres    ),
      .group4            (group4         ),
      .group4_pres       (group4_pres    ),       	              
      .audio1	         (audioa[63:0]	 ),
      .audio2	         (audiob[63:0]	 ),
                   	              
      .clock_phase1	 (clock_phase_data1[12:0]),
      .clock_phase2	 (),
      .clock_phase3	 (),
      .clock_phase4	 ()
		
      );
   
   /***********************************************************/
   // lpm fifo
   /***********************************************************/
   wire 	 rdreq1Delay;
   wire 	 rdreq2Delay;
   wire 	 rdreq3Delay;
   wire 	 rdreq4Delay;
   
   always @(posedge pclk or negedge reset_n) begin
      if (reset_n == 1'b0) begin
	 rdreq1Delay <= 1'b0;
	 rdreq2Delay <= 1'b0;
	 rdreq3Delay <= 1'b0;
	 rdreq4Delay <= 1'b0; 
      end else begin 
	 rdreq1Delay <= rdreq1;
	 rdreq2Delay <= rdreq2;
	 rdreq3Delay <= rdreq3;
	 rdreq4Delay <= rdreq4;
      end 
   end
 /*
   assign 	 rdreq1Delay = rdreq1;
   assign 	 rdreq2Delay = rdreq2;
   assign 	 rdreq3Delay = rdreq3;
   assign 	 rdreq4Delay = rdreq4;
*/   
   //*********** group 1   aes pairs  1 and 2   ********
   
   lpm_fifo_DC0  lpm_fifo_DC_inst1_a
     (
      .aclr  (aclr1),
      .rdclk (lrclk),
      .rdreq (rdreq1Delay),
      .wrclk (group1),
      .wrreq (group1_pres),
      .data  (audioa[63:0]),
      
    //  .rdempty (rdempty_1a),
      .wrfull  (wrfull_1a),
     
      .q       (hd_fifo1[63:0])
      );   

   lpm_fifo_DC0  lpm_fifo_DC_inst1_b
     (
      
      .aclr  (aclr1),
      .rdclk (lrclk),
      .rdreq (rdreq1Delay),
      .wrclk (group1),
      .wrreq (group1_pres),
      .data  (audiob[63:0]),

     // .rdempty (),
      .wrfull (wrfull_1b),
      .q      (hd_fifo2[63:0])
      );   
   
   hd_fifo_ctl hd_fifo_ctl_inst1
     (
      .full_1      (wrfull_1a),
      .full_2      (wrfull_1b),
      .group_clock (group1),
      .group_pres  (group1_pres),
      .reset       (reset_n),
      
      .aclr        (aclr1),
      .read_en     (rdreq1)
      );


   //*********** group 2 aes pairs   3 and 4   ********

   lpm_fifo_DC0  lpm_fifo_DC_inst2_a
     (
      
      .aclr  (aclr2),
      .rdclk (lrclk),
      .rdreq (rdreq2Delay),
      .wrclk (group2),
      .wrreq (group2_pres),
      .data  (audioa[63:0]),

     // .rdempty (),
      .wrfull (wrfull_2a),
      .q      (hd_fifo3[63:0])
      );   

   lpm_fifo_DC0  lpm_fifo_DC_inst2_b
     (  
      .aclr  (aclr2),
      .rdclk (lrclk),
      .rdreq (rdreq2Delay),
      .wrclk (group2),
      .wrreq (group2_pres),
      .data  (audiob[63:0]),

    //  .rdempty (),
      .wrfull (wrfull_2b),
      .q      (hd_fifo4[63:0])
      );   
   
   hd_fifo_ctl hd_fifo_ctl2_inst2
     (
      .full_1      (wrfull_2a),
      .full_2      (wrfull_2b),
      .group_clock (group2),
      .group_pres  (group2_pres),
      .reset       (reset_n),
      
      .aclr        (aclr2),
      .read_en     (rdreq2)
      );


   //*********** group 3 aes pairs  5 and 6   ********
   lpm_fifo_DC0  lpm_fifo_DC_inst5a
     (
      .aclr  (aclr3),
      .rdclk (lrclk),
      .rdreq (rdreq3Delay),
      .wrclk (group3),
      .wrreq (group3_pres),
      .data  (audioa[63:0]),
      
     // .rdempty (),
      .wrfull (wrfull_3a),
      .q      (hd_fifo5[63:0])
      );   

   lpm_fifo_DC0  lpm_fifo_DC_inst6b
     (
      
      .aclr  (aclr3),
      .rdclk (lrclk),
      .rdreq (rdreq3Delay),
      .wrclk (group3),
      .wrreq (group3_pres),
      .data  (audiob[63:0]),

     // .rdempty (),
      .wrfull (wrfull_3b),
      .q      (hd_fifo6[63:0])
      );   
   
   hd_fifo_ctl hd_fifo_ctl_inst3
     (
      .full_1      (wrfull_3a),
      .full_2      (wrfull_3b),
      .group_clock (group3),
      .group_pres  (group3_pres),
      .reset       (reset_n),
      
      .aclr        (aclr3),
      .read_en     (rdreq3)
      );


   //*********** group 4 aes pairs  7 and 8   ********

   lpm_fifo_DC0  lpm_fifo_DC_inst7a
     (
      .aclr  (aclr4),
      .rdclk (lrclk),
      .rdreq (rdreq4Delay),
      .wrclk (group4),
      .wrreq (group4_pres),
      .data  (audioa[63:0]),

     // .rdempty (),
      .wrfull (wrfull_4a),
      .q      (hd_fifo7[63:0])
      );   

   lpm_fifo_DC0  lpm_fifo_DC_inst8b
     (  
      .aclr  (aclr4),
      .rdclk (lrclk),
      .rdreq (rdreq4Delay),
      .wrclk (group4),
      .wrreq (group4_pres),
      .data  (audiob[63:0]),

     // .rdempty (),
      .wrfull (wrfull_4b),
      .q      (hd_fifo8[63:0])
      );   
   
   hd_fifo_ctl hd_fifo_ctl2_inst4
     (
      .full_1      (wrfull_4a),
      .full_2      (wrfull_4b),
      .group_clock (group4),
      .group_pres  (group4_pres),
      .reset       (reset_n),
      
      .aclr        (aclr4),
      .read_en     (rdreq4)
      );
 
   
endmodule // m6205c
