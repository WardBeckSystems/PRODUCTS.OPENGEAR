module egress_dts_multimerge
(
	input wire pclk,
	input wire reset_n,
	input wire lrclk,
	input wire sclk,
	
	input wire [7:0] par_sel_audio1,
	input wire [7:0] par_sel_audio2,
	input wire [7:0] par_sel_audio3,
	input wire [7:0] par_sel_audio4,
	input wire [7:0] par_sel_audio5,
	input wire [7:0] par_sel_audio6,
	input wire [7:0] par_sel_audio7,
	input wire [7:0] par_sel_audio8,
	
	input wire [23:0] audio1, // 0000000
	input wire [23:0] audio2, // 0000001
	input wire [23:0] audio3,  
	input wire [23:0] audio4,  
	input wire [23:0] audio5,  
	input wire [23:0] audio6,  
	input wire [23:0] audio7,  
	input wire [23:0] audio8,  
	input wire [23:0] audio9, 
	input wire [23:0] audio10, 
	input wire [23:0] audio11,
	input wire [23:0] audio12,
	input wire [23:0] audio13,
	input wire [23:0] audio14,
	input wire [23:0] audio15,
	input wire [23:0] audio16,
	
	input wire [23:0] ext_aes1a,
	input wire [23:0] ext_aes1b,
	input wire [23:0] ext_aes2a,
	input wire [23:0] ext_aes2b,
	
	input wire [23:0] extsrc_aes1a,
	input wire [23:0] extsrc_aes1b,
	input wire [23:0] extsrc_aes2a,
	input wire [23:0] extsrc_aes2b,
	
	output reg	msbal_ea1, 
	output reg	msbal_ea2,
	output reg	msbal_ea3,
	output reg	msbal_ea4,
	
	output reg lrclk_out,
	output reg sclk_out
	
);

	// audio switching //
	reg [23:0] paraudio1_node, paraudio2_node, paraudio3_node, paraudio4_node;
	reg [23:0] paraudio5_node, paraudio6_node, paraudio7_node, paraudio8_node;
	
	par_sel_16of40 par_sel_16of40_inst_egress_dts
	(
		.pclk			(pclk),
		.reset_n		(reset_n),
		.sel_paraudio1	(par_sel_audio1[7:0]),
		.sel_paraudio2	(par_sel_audio2[7:0]),
		.sel_paraudio3	(par_sel_audio3[7:0]),
		.sel_paraudio4	(par_sel_audio4[7:0]),
		.sel_paraudio5	(par_sel_audio5[7:0]),
		.sel_paraudio6	(par_sel_audio6[7:0]),
		.sel_paraudio7	(par_sel_audio7[7:0]),
		.sel_paraudio8	(par_sel_audio8[7:0]),
	
		.audio1			(audio1[23:0]), 
		.audio2			(audio2[23:0]), 
		.audio3			(audio3[23:0]),  
		.audio4			(audio4[23:0]),  
		.audio5			(audio5[23:0]),  
		.audio6			(audio6[23:0]),  
		.audio7			(audio7[23:0]),  
		.audio8			(audio8[23:0]),  
		.audio9			(audio9[23:0]), 
		.audio10		(audio10[23:0]), 
		.audio11		(audio11[23:0]),
		.audio12		(audio12[23:0]),
		.audio13		(audio13[23:0]),
		.audio14		(audio14[23:0]),
		.audio15		(audio15[23:0]),
		.audio16		(audio16[23:0]),
		
		.ext_aes1a		(ext_aes1a[23:0]),
		.ext_aes1b		(ext_aes1b[23:0]),
		.ext_aes2a		(ext_aes2a[23:0]),
		.ext_aes2b		(ext_aes2b[23:0]),
		
		.extsrc_aes1a	(extsrc_aes1a[23:0]),
		.extsrc_aes1b	(extsrc_aes1b[23:0]),
		.extsrc_aes2a	(extsrc_aes2a[23:0]),
		.extsrc_aes2b	(extsrc_aes2b[23:0]),
		
		.paraudio1	(paraudio1_node), 
		.paraudio2	(paraudio2_node),
		.paraudio3	(paraudio3_node), 
		.paraudio4	(paraudio4_node),
		.paraudio5	(paraudio5_node), 
		.paraudio6	(paraudio6_node),
		.paraudio7	(paraudio7_node), 
		.paraudio8	(paraudio8_node)
			
	);
	
	// parallel audio to MSB Aligned serial audio for daughter board //
	
	par_ser_lj par_ser_lj_inst1
	(
		.lrclk     (lrclk),
		.sclk      (sclk ),
		.audio1    (paraudio1_node[23:0]),
		.audio2    (paraudio2_node[23:0]),
		.data      (msbal_ea1),
		.lrclk_out (lrclk_out),
		.sclk_out  (sclk_out)
	);
	par_ser_lj par_ser_lj_inst2
	(
		.lrclk     (lrclk),
		.sclk      (sclk ),
		.audio1    (paraudio3_node[23:0]),
		.audio2    (paraudio4_node[23:0]),
		.data      (msbal_ea2),
		.lrclk_out (),
		.sclk_out  ()
	);
	par_ser_lj par_ser_lj_inst3
	(
		.lrclk     (lrclk),
		.sclk      (sclk ),
		.audio1    (paraudio5_node[23:0]),
		.audio2    (paraudio6_node[23:0]),
		.data      (msbal_ea3),
		.lrclk_out (),
		.sclk_out  ()
	);
	par_ser_lj par_ser_lj_inst4
	(
		.lrclk     (lrclk),
		.sclk      (sclk ),
		.audio1    (paraudio7_node[23:0]),
		.audio2    (paraudio8_node[23:0]),
		.data      (msbal_ea4),
		.lrclk_out (),
		.sclk_out  ()
	);
	
endmodule 