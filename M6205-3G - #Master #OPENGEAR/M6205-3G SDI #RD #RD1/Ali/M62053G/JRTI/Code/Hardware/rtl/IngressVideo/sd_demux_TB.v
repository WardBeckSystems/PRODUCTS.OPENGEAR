//
//
//     
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module sd_demux
  (
   input wire         pclk ,
   input wire         reset_n       ,
   
   input wire         audio_clk     ,
   input wire         hanc_space    ,
   input wire         sd_hd         ,
   input wire         sd_lock       ,
   input wire [9:0]   hanc_data     ,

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
  
   output reg [31:0]  status
   
   );
   
   wire        group1     ;
   wire        group2     ;
   wire        group3     ;
   wire        group4     ;
   wire [29:0] audio_data ;
   wire [15:0] chnl_detect;

   assign reset_lock = (reset_n & sd_lock);

   assign status[16] = 1'b0;
   assign status[17] = 1'b0;
   assign status[18] = 1'b0;
   assign status[19] = 1'b0;  
   assign status[20] = 1'b0;
   assign status[21] = 1'b1;
   assign status[22] = 1'b0;
   assign status[23] = 1'b1;
   
   /***********************************************************/
   // group detector SD
   /***********************************************************/
   group_detector_SD  group_detector_SD_inst
     (
      .clock             (pclk  ), 
      .reset             (reset_lock     ),
      .data              (hanc_data      ), 
 
      .group1            (group1         ),
      .group2            (group2         ),
      .group3            (group3         ),
      .group4            (group4         ),
      .audio_data	 (audio_data[29:0]),
      .audio_data_frame	 (audio_data_frame),
      .chnl_detect       (chnl_detect[15:0])
		
      );

   /***********************************************************/
   // chact_sd
   /***********************************************************/
   chact_sd  chact_SD_inst
     (
      .audio_clk         (pclk  ), 
      .chnl_detects       (chnl_detect[15:0]),

      .output1           (status[15:0])
      );

   /***********************************************************/
   // group selector SD
   /***********************************************************/
   group_selector_SD  group_selector_SD_inst
     (
      .data21            (audio_data[21]  ), 
      .data22            (audio_data[22]  ), 
      .sample_frame	 (audio_data_frame),

      .g1                (group1         ),
      .g2                (group2         ),
      .g3                (group3         ),
      .g4                (group4         ),

      
      .fifo_write0	 (fifo_write0),
      .fifo_write1	 (fifo_write1),
      .fifo_write2	 (fifo_write2),
      .fifo_write3	 (fifo_write3),   
      .fifo_write4	 (fifo_write4),
      .fifo_write5	 (fifo_write5),
      .fifo_write6	 (fifo_write6),
      .fifo_write7	 (fifo_write7),  		
      .fifo_write8	 (fifo_write8),
      .fifo_write9	 (fifo_write9),
      .fifo_write10	 (fifo_write10),
      .fifo_write11	 (fifo_write11),   
      .fifo_write12	 (fifo_write12),
      .fifo_write13	 (fifo_write13),
      .fifo_write14	 (fifo_write14),
      .fifo_write15	 (fifo_write15), 
      
      );
   
   sd_fifos sd_fifos_inst1
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write0),
      .wrreqb        (fifo_write1),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[0]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio1),
      .audio_outputb (audio2),
      .status_out    (status[24])
      
      );

   sd_fifos sd_fifos_inst2
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write2),
      .wrreqb        (fifo_write3),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[2]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio3),
      .audio_outputb (audio4),
      .status_out    (status[25])
      
      );


    sd_fifos sd_fifos_inst3
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write4),
      .wrreqb        (fifo_write5),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[4]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio5),
      .audio_outputb (audio6),
      .status_out    (status[26])
    
      );

   sd_fifos sd_fifos_inst4
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write6),
      .wrreqb        (fifo_write7),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[6]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio7),
      .audio_outputb (audio8),
      .status_out    (status[27])
    
      );  

    sd_fifos sd_fifos_inst5
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write8),
      .wrreqb        (fifo_write9),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[8]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio9),
      .audio_outputb (audio10),
      .status_out    (status[28])
     
      );

   sd_fifos sd_fifos_inst6
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write10),
      .wrreqb        (fifo_write11),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[10]),
      .reset_lock    (reset_lock),

      .audio_outputa (audio11),
      .audio_outputb (audio12),
      .status_out    (status[29])
     
      );


    sd_fifos sd_fifos_inst7
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write12),
      .wrreqb        (fifo_write13),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[12]),
      .reset_lock    (reset_lock),
     
      .audio_outputa (audio13),
      .audio_outputb (audio14),
      .status_out    (status[30])
     
      );

   sd_fifos sd_fifos_inst8
     (
      .pclk          (pclk),
      .audio_clk     (audio_clk),
      .hanc_space    (hanc_space),
      .wrreqa        (fifo_write14),
      .wrreqb        (fifo_write15),
      .audio_data    (audio_data[29:0]),
      .status_in     (status[14]),
      .reset_lock    (reset_lock),
      
      .audio_outputa (audio15),
      .audio_outputb (audio16),
      .status_out    (status[31])
     
      );  

    
endmodule // m6205c
