// By:	 	Peter Lo
// Name:	ingressaudio.v
// Desc:	Processes external audio input


module ingressaudio_lj_to_par 
(
	// clocks usign pclk source
	input wire lrclk,
	input wire sclk,
	
	// non sample rate converted audio, after cs8416
	input wire ext_aes1,  	//i2s audio to parallel audio conversion
	input wire ext_lrclk1,
	input wire ext_sclk1,
	
	input wire ext_aes2,	// i2s audio to parallel audio conversion
	input wire ext_lrclk2,
	input wire ext_sclk2,
	
	input wire ext_lj_aes1,	// left justified audio to parallel audio conversion
	input wire ext_lj_lrclk1,
	input wire ext_lj_sclk1,
	
	input wire ext_lj_aes2,	// left justified audio to parallel audio conversion
	input wire ext_lj_lrclk2,
	input wire ext_lj_sclk2,
	
	output reg [23:0] aes1a_out,
	output reg [23:0] aes1b_out,
	output reg [23:0] aes2a_out,
	output reg [23:0] aes2b_out,
	
	output reg [23:0] ljtopar_aes1a_out,
	output reg [23:0] ljtopar_aes1b_out,
	output reg [23:0] ljtopar_aes2a_out,
	output reg [23:0] ljtopar_aes2b_out,
	
	// after ad1895 src converter
	input wire ext_aes1_src,
	input wire ext_aes2_src,
	
	output reg [23:0] aes1a_src_out,
	output reg [23:0] aes1b_src_out,
	output reg [23:0] aes2a_src_out,
	output reg [23:0] aes2b_src_out,
	
	output reg [7:0] aes1_aes2_status
);

	
	// external aes 1, non src
	reg [23:0] aes1a_out_node, aes1b_out_node;
	assign aes1a_out = aes1a_out_node[23:0]; 
	assign aes1b_out = aes1b_out_node[23:0];
	
	i2s_par2 i2s_par2_inst1
	(
		.I2S_1		(ext_aes1),
		.LRCK_IN	(ext_lrclk1),
		.SCLK		(ext_sclk1),
		.LRCK_OUT	(lrclk),
		.CH1A		(aes1a_out_node[23:0]),
		.CH1B		(aes1b_out_node[23:0])	
	);
	
	// external aes 2, non src
	reg [23:0] aes2a_out_node, aes2b_out_node;
	assign aes2a_out = aes2a_out_node[23:0]; 
	assign aes2b_out = aes2b_out_node[23:0];
	
	i2s_par2 i2s_par2_inst2
	(
		.I2S_1		(ext_aes2),
		.LRCK_IN	(ext_lrclk2),
		.SCLK		(ext_sclk2),
		.LRCK_OUT	(lrclk),
		.CH1A		(aes2a_out_node[23:0]),
		.CH1B		(aes2b_out_node[23:0])	
	);
	
	
	// left justified to parallel aes 1, non src
	reg [23:0] ljtopar_aes1a_out_node, ljtopar_aes1b_out_node;
	assign ljtopar_aes1a_out = ljtopar_aes1a_out_node[23:0]; 
	assign ljtopar_aes1b_out = ljtopar_aes1b_out_node[23:0];
	
	leftjustified_to_par_audio leftjustified_to_par_audio_inst1
	(
		.LJAUDIO_1	(ext_lj_aes1),
		.LRCK_IN	(ext_lj_lrclk1),
		.SCLK		(ext_lj_sclk1),
		.LRCK_OUT	(lrclk),
		.CH1A		(ljtopar_aes1a_out_node[23:0]),
		.CH1B		(ljtopar_aes1b_out_node[23:0])	
	);
	
	// left justified to parallel aes 2, non src
	reg [23:0] ljtopar_aes2a_out_node, ljtopar_aes2b_out_node;
	assign ljtopar_aes2a_out = ljtopar_aes2a_out_node[23:0]; 
	assign ljtopar_aes2b_out = ljtopar_aes2b_out_node[23:0];
	
	leftjustified_to_par_audio leftjustified_to_par_audio_inst2
	(
		.LJAUDIO_1	(ext_lj_aes2),
		.LRCK_IN	(ext_lj_lrclk2),
		.SCLK		(ext_lj_sclk2),
		.LRCK_OUT	(lrclk),
		.CH1A		(ljtopar_aes2a_out_node[23:0]),
		.CH1B		(ljtopar_aes2b_out_node[23:0])	
	);
	
	
	// external aes 1, src converted
	reg [23:0] aes1a_src_out_node, aes1b_src_out_node;
	assign aes1a_src_out = aes1a_src_out_node[23:0]; 
	assign aes1b_src_out = aes1b_src_out_node[23:0];
	
	i2s_par2 i2s_par2_inst3
	(
		.I2S_1		(ext_aes1_src),
		.LRCK_IN	(lrclk),
		.SCLK		(sclk),
		.LRCK_OUT	(lrclk),
		.CH1A		(aes1a_src_out_node[23:0]),
		.CH1B		(aes1b_src_out_node[23:0])
	);
	
	// external aes 2, src converted
	reg [23:0] aes2a_src_out_node, aes2b_src_out_node;
	assign aes2a_src_out = aes2a_src_out_node[23:0]; 
	assign aes2b_src_out = aes2b_src_out_node[23:0];
	
	i2s_par2 i2s_par2_inst4
	(
		.I2S_1		(ext_aes2_src),
		.LRCK_IN	(lrclk),
		.SCLK		(sclk),
		.LRCK_OUT	(lrclk),
		.CH1A		(aes2a_src_out_node[23:0]),
		.CH1B		(aes2b_src_out_node[23:0])	
	);
	
	// External Audio Status. Non audio detection
	non_audio_detector2 non_audio_detector2_inst1 //AES1
	(
		.inputa	(ljtopar_aes1a_out[23:0]),
		.inputb (ljtopar_aes1b_out[23:0]),
		.lrclk	(lrclk),
		.status	(aes1_aes2_status[3:0])
	);
	
	non_audio_detector2 non_audio_detector2_inst2 //AES2
	(
		.inputa	(ljtopar_aes2a_out[23:0]),
		.inputb (ljtopar_aes2b_out[23:0]),
		.lrclk	(lrclk),
		.status	(aes1_aes2_status[7:4])
	);
	
	
	
endmodule

	