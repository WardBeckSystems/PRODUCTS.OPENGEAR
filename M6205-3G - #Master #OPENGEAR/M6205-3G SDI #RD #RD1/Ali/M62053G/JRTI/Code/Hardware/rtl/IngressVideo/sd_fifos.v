//
//
//     
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module sd_fifos
  (
   input wire         pclk ,

   input wire         audio_clk ,
   input wire         hanc_space,
   input wire         wrreqa,
   input wire         wrreqb,
   input wire [29:0]  audio_data,
   input wire         status_in,
   input wire         reset_lock,

   output reg [23:0]  audio_outputa,
   output reg [23:0]  audio_outputb,

   output reg         status_out
   
   );
   
  
   /***********************************************************/
   // lpm fifo
   /***********************************************************/

   wire         aclr1;
   wire [29:0]  q1a;
   wire [29:0] 	q1b;
   wire [7:0] 	wrusedw1;
   wire [7:0] 	wrusedw2;


   //*********** group x   aes pairs  1 and 2   ********
   
   lpm_fifo1  lpm_fifo1_inst1_a
     (
      .aclr  (aclr),
      .rdclk (rdclk),
      .rdreq (rdreq),
      .wrclk (pclk),
      .wrreq (wrreqa),
      .data  (audio_data[29:0]),
      
      .wrusedw (wrusedw1[7:0]),
      .q      (q1a[29:0])
      );   

   lpm_fifo1  lpm_fifo1_inst1_b
     (
      
      .aclr  (aclr),
      .rdclk (rdclk),
      .rdreq (rdreq),
      .wrclk (pclk),
      .wrreq (wrreqb),
      .data  (audio_data[29:0]),
      
      .wrusedw (wrusedw2[7:0]),
      .q      (q1b[29:0])
      );   
   
   sd_fifo_ctl sd_fifo_ctl_inst1
     (
      .audio_clk    (audio_clk ),
      .fifo_wr      (wrreqa    ),
      .h_space      (hanc_space),
      .reset        (reset_lock),
      .input1       (wrusedw1  ),
      .input2       (wrusedw2  ),
     
      .EQ           (status_out),
      .fifo_reset   (aclr),
      .read_clk     (rdclk),
      .read_en      (rdreq)
      );

   sd_fifo_dff sd_fifo_dff_inst1
     (
      .audio_clk (audio_clk),
      .mute      (status_in),
      .input1    (q1a[29:0]),
      .input2    (q1b[29:0]),
      .output1   (audio_outputa),
      .output2   (audio_outputb)
      );
   
   
  

 
		 
endmodule // m6205c
