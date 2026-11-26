module par_sel_2of40
(
	input wire pclk,
	input wire reset_n,
	input wire [7:0] sel_paraudio1,
	input wire [7:0] sel_paraudio2,
	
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
	input wire [23:0] ext_aes3a,
	input wire [23:0] ext_aes3b,
	input wire [23:0] ext_aes4a,
	input wire [23:0] ext_aes4b,
	input wire [23:0] ext_aes5a,
	input wire [23:0] ext_aes5b,
	input wire [23:0] ext_aes6a,
	input wire [23:0] ext_aes6b,
	input wire [23:0] ext_aes7a,
	input wire [23:0] ext_aes7b,
	input wire [23:0] ext_aes8a,
	input wire [23:0] ext_aes8b,
	
	input wire [23:0] dolby1,
	input wire [23:0] dolby2,
	input wire [23:0] dolby3,
	input wire [23:0] dolby4,
	input wire [23:0] dolby5,
	input wire [23:0] dolby6,
	input wire [23:0] dolby7,
	input wire [23:0] dolby8,
	
	input wire [23:0] extsrc_aes1a,
	input wire [23:0] extsrc_aes1b,
	input wire [23:0] extsrc_aes2a,
	input wire [23:0] extsrc_aes2b,
	input wire [23:0] extsrc_aes3a,
	input wire [23:0] extsrc_aes3b,
	input wire [23:0] extsrc_aes4a,
	input wire [23:0] extsrc_aes4b,
	input wire [23:0] extsrc_aes5a,
	input wire [23:0] extsrc_aes5b,
	input wire [23:0] extsrc_aes6a,
	input wire [23:0] extsrc_aes6b,
	input wire [23:0] extsrc_aes7a,
	input wire [23:0] extsrc_aes7b,
	input wire [23:0] extsrc_aes8a,
	input wire [23:0] extsrc_aes8b,
	
	output reg [23:0] paraudio1, 
	output reg [23:0] paraudio2 
	
);

always @(posedge pclk or negedge reset_n) begin   // metastable harden the the reset
	
	if (reset_n == 1'b0)begin
		
		paraudio1 <= 23'h000000; 
		paraudio2 <= 23'h000000; 
		
	end
	else begin
		/*** parAudio1 output ***/
		case (sel_paraudio1[7:0]) 
			
			// audiox select
			8'b00000000: begin //ch1 select
			paraudio1 <= audio1;
			end
			8'b00000001: begin //ch2 select
			paraudio1 <= audio2;
			end
			8'b00000010: begin //ch3 select
			paraudio1 <=audio3;
			end
			8'b00000011: begin //ch4 select
			paraudio1 <=audio4;
			end
			8'b00000100: begin //ch5 select
			paraudio1 <=audio5;
			end
			8'b00000101: begin //ch6 select
			paraudio1 <=audio6;
			end
			8'b00000110: begin //ch7 select 
			paraudio1 <=audio7;
			end
			8'b00000111: begin //ch8 select 
			paraudio1<=audio8;
			end
			8'b00001000: begin //ch9 select
			paraudio1 <=audio9;
			end
			8'b00001001: begin //ch10 select
			paraudio1 <=audio10;
			end
			8'b00001010: begin //ch11 select
			paraudio1 <=audio11;
			end
			8'b00001011: begin //ch12 select
			paraudio1 <=audio12;
			end
			8'b00001100: begin //ch13 select
			paraudio1 <=audio13;
			end
			8'b00001101: begin //ch14 select
			paraudio1 <=audio14;
			end
			8'b00001110: begin //ch15 select
			paraudio1 <=audio15;
			end
			8'b00001111: begin //ch16 select
			paraudio1 <=audio16;
			end
			
			//external AES non-SRC audio selector
			8'b00010000: begin //ext aes1a select
			paraudio1 <= ext_aes1a;
			end
			8'b00010001: begin //ext aes1b select
			paraudio1 <= ext_aes1b;
			end
			8'b00010010: begin //ext aes2a select
			paraudio1 <= ext_aes2a;
			end
			8'b00010011: begin //ext aes2b select
			paraudio1 <= ext_aes2b;
			end
			8'b00010100: begin //ext aes3a select
			paraudio1 <=ext_aes3a;
			end
			8'b00010101: begin //ext aes3b select
			paraudio1 <=ext_aes3b;
			end
			8'b00010110: begin //ext aes4a select
			paraudio1 <=ext_aes4a;
			end
			8'b00010111: begin //ext aes4b select
			paraudio1<=ext_aes4b;
			end
			8'b00011000: begin //ext aes5a select
			paraudio1 <=ext_aes5a;
			end
			8'b00011001: begin //ext aes5b select
			paraudio1 <=ext_aes5b;
			end
			8'b00011010: begin //ext aes6a select
			paraudio1 <=ext_aes6a;
			end
			8'b00011011: begin //ext aes6b select
			paraudio1 <=ext_aes6b;
			end
			8'b00011100: begin //ext aes7a select
			paraudio1 <=ext_aes7a;
			end
			8'b00011101: begin //ext aes7b select
			paraudio1 <=ext_aes7b;
			end
			8'b00011110: begin //ext aes8a select
			paraudio1 <=ext_aes8a;
			end
			8'b00011111: begin //ext aes8b select
			paraudio1 <=ext_aes8b;
			end
			
			//8 chan dolby selector
			8'b00100000: begin //ch1 select
			paraudio1 <= dolby1;
			end
			8'b00100001: begin //ch2 select
			paraudio1 <= dolby2;
			end
			8'b00100010: begin //ch3 select
			paraudio1 <= dolby3;
			end
			8'b00100011: begin //ch4 select
			paraudio1 <= dolby4;
			end
			8'b00100100: begin //ch5 select
			paraudio1 <= dolby5;
			end
			8'b00100101: begin //ch6 select
			paraudio1 <= dolby6;
			end
			8'b00100110: begin //ch7 select 
			paraudio1 <= dolby7;
			end
			8'b00100111: begin //ch8 select 
			paraudio1<= dolby8;
			end
			
			//external AES SRC enabled audio selector
			8'b00101000: begin //ext aes1a select
			paraudio1 <= extsrc_aes1a;
			end
			8'b00101001: begin //ext aes1b select
			paraudio1 <= extsrc_aes1b;
			end
			8'b00101010: begin //ext aes2a select
			paraudio1 <= extsrc_aes2a;
			end
			8'b00101011: begin //ext aes2b select
			paraudio1 <= extsrc_aes2b;
			end
			8'b00101100: begin //ext aes3a select
			paraudio1 <=extsrc_aes3a;
			end
			8'b00101101: begin //ext aes3b select
			paraudio1 <=extsrc_aes3b;
			end
			8'b00101110: begin //ext aes4a select
			paraudio1 <=extsrc_aes4a;
			end
			8'b00101111: begin //ext aes4b select
			paraudio1<=extsrc_aes4b;
			end
			8'b00110000: begin //ext aes5a select
			paraudio1 <=extsrc_aes5a;
			end
			8'b00110001: begin //ext aes5b select
			paraudio1 <=extsrc_aes5b;
			end
			8'b00110010: begin //ext aes6a select
			paraudio1 <=extsrc_aes6a;
			end
			8'b00110011: begin //ext aes6b select
			paraudio1 <=extsrc_aes6b;
			end
			8'b00110100: begin //ext aes7a select
			paraudio1 <=extsrc_aes7a;
			end
			8'b00110101: begin //ext aes7b select
			paraudio1 <=extsrc_aes7b;
			end
			8'b00110110: begin //ext aes8a select
			paraudio1 <=extsrc_aes8a;
			end
			8'b00110111: begin //ext aes8b select
			paraudio1 <=extsrc_aes8b;
			end
		endcase //case (par_sel[3:0]	
			
			
			/*** parAudio2 output ***/
		case (sel_paraudio2[7:0]) 
			
			// audiox select
			8'b00000000: begin //ch1 select
			paraudio2 <= audio1;
			end
			8'b00000001: begin //ch2 select
			paraudio2 <= audio2;
			end
			8'b00000010: begin //ch3 select
			paraudio2 <=audio3;
			end
			8'b00000011: begin //ch4 select
			paraudio2 <=audio4;
			end
			8'b00000100: begin //ch5 select
			paraudio2 <=audio5;
			end
			8'b00000101: begin //ch6 select
			paraudio2 <=audio6;
			end
			8'b00000110: begin //ch7 select 
			paraudio2 <=audio7;
			end
			8'b00000111: begin //ch8 select 
			paraudio2<=audio8;
			end
			8'b00001000: begin //ch9 select
			paraudio2 <=audio9;
			end
			8'b00001001: begin //ch10 select
			paraudio2 <=audio10;
			end
			8'b00001010: begin //ch11 select
			paraudio2 <=audio11;
			end
			8'b00001011: begin //ch12 select
			paraudio2 <=audio12;
			end
			8'b00001100: begin //ch13 select
			paraudio2 <=audio13;
			end
			8'b00001101: begin //ch14 select
			paraudio2 <=audio14;
			end
			8'b00001110: begin //ch15 select
			paraudio2 <=audio15;
			end
			8'b00001111: begin //ch16 select
			paraudio2 <=audio16;
			end
			
			//external AES non-SRC audio selector
			8'b00010000: begin //ext aes1a select
			paraudio2 <= ext_aes1a;
			end
			8'b00010001: begin //ext aes1b select
			paraudio2 <= ext_aes1b;
			end
			8'b00010010: begin //ext aes2a select
			paraudio2 <= ext_aes2a;
			end
			8'b00010011: begin //ext aes2b select
			paraudio2 <= ext_aes2b;
			end
			8'b00010100: begin //ext aes3a select
			paraudio2 <=ext_aes3a;
			end
			8'b00010101: begin //ext aes3b select
			paraudio2 <=ext_aes3b;
			end
			8'b00010110: begin //ext aes4a select
			paraudio2 <=ext_aes4a;
			end
			8'b00010111: begin //ext aes4b select
			paraudio2<=ext_aes4b;
			end
			8'b00011000: begin //ext aes5a select
			paraudio2 <=ext_aes5a;
			end
			8'b00011001: begin //ext aes5b select
			paraudio2 <=ext_aes5b;
			end
			8'b00011010: begin //ext aes6a select
			paraudio2 <=ext_aes6a;
			end
			8'b00011011: begin //ext aes6b select
			paraudio2 <=ext_aes6b;
			end
			8'b00011100: begin //ext aes7a select
			paraudio2 <=ext_aes7a;
			end
			8'b00011101: begin //ext aes7b select
			paraudio2 <=ext_aes7b;
			end
			8'b00011110: begin //ext aes8a select
			paraudio2 <=ext_aes8a;
			end
			8'b00011111: begin //ext aes8b select
			paraudio2 <=ext_aes8b;
			end
			
			//8 chan dolby selector
			8'b00100000: begin //ch1 select
			paraudio2 <= dolby1;
			end
			8'b00100001: begin //ch2 select
			paraudio2 <= dolby2;
			end
			8'b00100010: begin //ch3 select
			paraudio2 <= dolby3;
			end
			8'b00100011: begin //ch4 select
			paraudio2 <= dolby4;
			end
			8'b00100100: begin //ch5 select
			paraudio2 <= dolby5;
			end
			8'b00100101: begin //ch6 select
			paraudio2 <= dolby6;
			end
			8'b00100110: begin //ch7 select 
			paraudio2 <= dolby7;
			end
			8'b00100111: begin //ch8 select 
			paraudio2<= dolby8;
			end
			
			//external AES SRC enabled audio selector
			8'b00101000: begin //ext aes1a select
			paraudio2 <= extsrc_aes1a;
			end
			8'b00101001: begin //ext aes1b select
			paraudio2 <= extsrc_aes1b;
			end
			8'b00101010: begin //ext aes2a select
			paraudio2 <= extsrc_aes2a;
			end
			8'b00101011: begin //ext aes2b select
			paraudio2 <= extsrc_aes2b;
			end
			8'b00101100: begin //ext aes3a select
			paraudio2 <=extsrc_aes3a;
			end
			8'b00101101: begin //ext aes3b select
			paraudio2 <=extsrc_aes3b;
			end
			8'b00101110: begin //ext aes4a select
			paraudio2 <=extsrc_aes4a;
			end
			8'b00101111: begin //ext aes4b select
			paraudio2<=extsrc_aes4b;
			end
			8'b00110000: begin //ext aes5a select
			paraudio2 <=extsrc_aes5a;
			end
			8'b00110001: begin //ext aes5b select
			paraudio2 <=extsrc_aes5b;
			end
			8'b00110010: begin //ext aes6a select
			paraudio2 <=extsrc_aes6a;
			end
			8'b00110011: begin //ext aes6b select
			paraudio2 <=extsrc_aes6b;
			end
			8'b00110100: begin //ext aes7a select
			paraudio2 <=extsrc_aes7a;
			end
			8'b00110101: begin //ext aes7b select
			paraudio2 <=extsrc_aes7b;
			end
			8'b00110110: begin //ext aes8a select
			paraudio2 <=extsrc_aes8a;
			end
			8'b00110111: begin //ext aes8b select
			paraudio2 <=extsrc_aes8b;
			end
			
	

				
		endcase //case (par_sel[3:0]		
	end //if (reset_n == 1'b0)
end //always @(posedge pclk or negedge reset_n) begin

endmodule 
