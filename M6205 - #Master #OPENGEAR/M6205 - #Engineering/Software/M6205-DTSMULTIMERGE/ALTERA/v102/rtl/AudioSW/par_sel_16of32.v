module par_sel_16of32
(
	input wire pclk,
	input wire reset_n,
	input wire [4:0] sel_paraudio1,
	input wire [4:0] sel_paraudio2,
	input wire [4:0] sel_paraudio3,
	input wire [4:0] sel_paraudio4,
	input wire [4:0] sel_paraudio5,
	input wire [4:0] sel_paraudio6,
	input wire [4:0] sel_paraudio7,
	input wire [4:0] sel_paraudio8,
	input wire [4:0] sel_paraudio9,
	input wire [4:0] sel_paraudio10,
	input wire [4:0] sel_paraudio11,
	input wire [4:0] sel_paraudio12,
	input wire [4:0] sel_paraudio13,
	input wire [4:0] sel_paraudio14,
	input wire [4:0] sel_paraudio15,
	input wire [4:0] sel_paraudio16,
	
	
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
	
	input wire [23:0] dolby1,
	input wire [23:0] dolby2,
	input wire [23:0] dolby3,
	input wire [23:0] dolby4,
	input wire [23:0] dolby5,
	input wire [23:0] dolby6,
	input wire [23:0] dolby7,
	input wire [23:0] dolby8,
	
	output reg [23:0] paraudio1,
	output reg [23:0] paraudio2,
	output reg [23:0] paraudio3,
	output reg [23:0] paraudio4,
	output reg [23:0] paraudio5,
	output reg [23:0] paraudio6,
	output reg [23:0] paraudio7,
	output reg [23:0] paraudio8,
	output reg [23:0] paraudio9,
	output reg [23:0] paraudio10,
	output reg [23:0] paraudio11,
	output reg [23:0] paraudio12,
	output reg [23:0] paraudio13,
	output reg [23:0] paraudio14,
	output reg [23:0] paraudio15,
	output reg [23:0] paraudio16
	
);

par_sel_2of32 par_sel_2of32_inst1
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio1),
	.sel_paraudio2	(sel_paraudio2),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
		
	.paraudio1	(paraudio1), 
	.paraudio2	(paraudio2)
);

par_sel_2of32 par_sel_2of32_inst2
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio3),
	.sel_paraudio2	(sel_paraudio4),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio3), 
	.paraudio2	(paraudio4)
);

par_sel_2of32 par_sel_2of32_inst3
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio5),
	.sel_paraudio2	(sel_paraudio6),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio5), 
	.paraudio2	(paraudio6)
);

par_sel_2of32 par_sel_2of32_inst4
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio7),
	.sel_paraudio2	(sel_paraudio8),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio7), 
	.paraudio2	(paraudio8)
);

par_sel_2of32 par_sel_2of32_inst5
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio9),
	.sel_paraudio2	(sel_paraudio10),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio9), 
	.paraudio2	(paraudio10)
);

par_sel_2of32 par_sel_2of32_inst6
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio11),
	.sel_paraudio2	(sel_paraudio12),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio11), 
	.paraudio2	(paraudio12)
);

par_sel_2of32 par_sel_2of32_inst7
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio13),
	.sel_paraudio2	(sel_paraudio14),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio13), 
	.paraudio2	(paraudio14)
);

par_sel_2of32 par_sel_2of32_inst8
(
	.pclk		(pclk),
	.reset_n		(reset_n),
	.sel_paraudio1	(sel_paraudio15),
	.sel_paraudio2	(sel_paraudio16),
	
	.audio1		(audio1),
	.audio2		(audio2), 
	.audio3		(audio3),  
	.audio4		(audio4),  
	.audio5		(audio5),  
	.audio6		(audio6),  
	.audio7		(audio7),  
	.audio8		(audio8),  
	.audio9		(audio9), 
	.audio10		(audio10), 
	.audio11		(audio11),
	.audio12		(audio12),
	.audio13		(audio13),
	.audio14		(audio14),
	.audio15		(audio15),
	.audio16		(audio16),
	
	.ext_aes1a	(ext_aes1a),
	.ext_aes1b	(ext_aes1b),
	.ext_aes2a	(ext_aes2a),
	.ext_aes2b	(ext_aes2b),
		
	.extsrc_aes1a	(extsrc_aes1a),
	.extsrc_aes1b	(extsrc_aes1b),
	.extsrc_aes2a	(extsrc_aes2a),
	.extsrc_aes2b	(extsrc_aes2b),
	
	.dolby1		(dolby1),
	.dolby2		(dolby2),
	.dolby3		(dolby3),
	.dolby4		(dolby4),
	.dolby5		(dolby5),
	.dolby6		(dolby6),
	.dolby7		(dolby7),
	.dolby8		(dolby8),
	
	.paraudio1	(paraudio15), 
	.paraudio2	(paraudio16)
);
	
endmodule