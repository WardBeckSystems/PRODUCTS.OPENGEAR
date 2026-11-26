`define CYCLONE_II
`define C2Q 0.1
`timescale 1 ns / 100 ps
module format_generator
(
   input wire p720p,       		 // 0=1080i, 1=720p
	input wire flag_3g,
   output wire [1:0] format       // 00=1080i, 01=720p, 10=1080p
);

assign format[0] = p720p;
assign format[1] = flag_3g;
   
endmodule 
