	.module cs84xx.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
	.dbsym e lock_counter _lock_counter i
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 38
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "cs84xx.h"
; 
; unsigned char Aformat, Astatus, Adata, lock_status=0;
; unsigned int lock_counter=0;
; 
; void init_CS8416(void);
; void CS8416_write_ALL(unsigned char address, unsigned char data);
; void CS8416_write1(unsigned char address, unsigned char data);
; void CS8416_write2(unsigned char address, unsigned char data);
; void CS8416_write3(unsigned char address, unsigned char data);
; void CS8416_write4(unsigned char address, unsigned char data);
; void CS8416_write5(unsigned char address, unsigned char data);
; void CS8416_write6(unsigned char address, unsigned char data);
; void CS8416_write7(unsigned char address, unsigned char data);
; void CS8416_write8(unsigned char address, unsigned char data);
; void CS8416_write_data(unsigned char data_out);
; unsigned char CS8416_read_data(void);
; unsigned char CS8416_read1(unsigned char address);
; unsigned char CS8416_read2(unsigned char address);
; unsigned char CS8416_read3(unsigned char address);
; unsigned char CS8416_read4(unsigned char address);
; unsigned char CS8416_read5(unsigned char address);
; unsigned char CS8416_read6(unsigned char address);
; unsigned char CS8416_read7(unsigned char address);
; unsigned char CS8416_read8(unsigned char address);
; unsigned char CS8416_READ_LOCK_ALL(void);
; void RESET_CS8416(void);
; 
; /****************************************************/
; //  CS8416 SUBROUTINES
; /****************************************************/
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 39
;  CS8416_RS1_LOW;		  // place the CS8416 into reset
	cbi 0x5,3
	.dbline 44
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_LOW;		  // place the CS8416 into reset
; #endif
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 45
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 46
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 47
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 48
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 50
;  
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	sbi 0x5,3
	.dbline 55
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
; #endif
; 
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 56
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 57
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 58
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 59
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 61
;  //CS8416_write_ALL(0x05,0x85); // send to address 5 - I2S output
;  CS8416_write_ALL(0x05,0x05); // send to address 5 - I2S output
	ldi R18,5
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 62
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write_ALL _CS8416_write_ALL fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write_ALL::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 69
;  //CS8416_write_ALL(0x18,0xC0); // send to address 18
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 72
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0xb,1
	.dbline 73
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0xb,2
	.dbline 74
;  CS8416_CS3_LOW;		  //CS LOW
	cbi 0xb,3
	.dbline 75
;  CS8416_CS4_LOW;		  //CS LOW
	cbi 0xb,4
	.dbline 76
;  CS8416_CS5_LOW;		  //CS LOW
	cbi 0xe,0
	.dbline 77
;  CS8416_CS6_LOW;		  //CS LOW
	cbi 0xe,1
	.dbline 78
;  CS8416_CS7_LOW;		  //CS LOW
	cbi 0xe,2
	.dbline 79
;  CS8416_CS8_LOW;		  //CS LOW
	cbi 0xe,3
	.dbline 81
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 82
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 83
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 84
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 86
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0xb,1
	.dbline 87
;  CS8416_CS2_HIGH;			// CS HIGH
	sbi 0xb,2
	.dbline 88
;  CS8416_CS3_HIGH;			// CS HIGH
	sbi 0xb,3
	.dbline 89
;  CS8416_CS4_HIGH;			// CS HIGH
	sbi 0xb,4
	.dbline 90
;  CS8416_CS5_HIGH;			// CS HIGH
	sbi 0xe,0
	.dbline 91
;  CS8416_CS6_HIGH;			// CS HIGH
	sbi 0xe,1
	.dbline 92
;  CS8416_CS7_HIGH;			// CS HIGH
	sbi 0xe,2
	.dbline 93
;  CS8416_CS8_HIGH;			// CS HIGH
	sbi 0xe,3
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write1 _CS8416_write1 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write1::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 99
; 
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 102
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0xb,1
	.dbline 103
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 104
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 105
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 106
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 107
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0xb,1
	.dbline -2
L5:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write2 _CS8416_write2 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write2::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 112
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 115
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0xb,2
	.dbline 116
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 117
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 118
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 119
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 120
;  CS8416_CS2_HIGH;		  //CS HIGH
	sbi 0xb,2
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write3 _CS8416_write3 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write3::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 126
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 129
;  unsigned char header;
;  
;  CS8416_CS3_LOW;		  //CS LOW
	cbi 0xb,3
	.dbline 130
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 131
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 132
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 133
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 134
;  CS8416_CS3_HIGH;		  //CS HIGH
	sbi 0xb,3
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write4 _CS8416_write4 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write4::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 139
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 142
;  unsigned char header;
;  
;  CS8416_CS4_LOW;		  //CS LOW
	cbi 0xb,4
	.dbline 143
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 144
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 145
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 146
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 147
;  CS8416_CS4_HIGH;		  //CS LOW
	sbi 0xb,4
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write5 _CS8416_write5 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write5::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 152
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 155
;  unsigned char header;
;  
;  CS8416_CS5_LOW;		  //CS LOW
	cbi 0xe,0
	.dbline 156
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 157
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 158
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 159
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 160
;  CS8416_CS5_HIGH;		  //CS HIGH
	sbi 0xe,0
	.dbline -2
L9:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write6 _CS8416_write6 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write6::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 165
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write6(unsigned char address, unsigned char data)
; {
	.dbline 168
;  unsigned char header;
;  
;  CS8416_CS6_LOW;		  //CS LOW
	cbi 0xe,1
	.dbline 169
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 170
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 171
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 172
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 173
;  CS8416_CS6_HIGH;		  //CS HIGH
	sbi 0xe,1
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write7 _CS8416_write7 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write7::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 178
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write7(unsigned char address, unsigned char data)
; {
	.dbline 181
;  unsigned char header;
;  
;  CS8416_CS7_LOW;		  //CS LOW
	cbi 0xe,2
	.dbline 182
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 183
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 184
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 185
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 186
;  CS8416_CS7_HIGH;		  //CS HIGH
	sbi 0xe,2
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write8 _CS8416_write8 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write8::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 191
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write8(unsigned char address, unsigned char data)
; {
	.dbline 194
;  unsigned char header;
;  
;  CS8416_CS8_LOW;		  //CS LOW
	cbi 0xe,3
	.dbline 195
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 196
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 197
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 198
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 199
;  CS8416_CS8_HIGH;		  //CS HIGH
	sbi 0xe,3
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write_data _CS8416_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_CS8416_write_data::
	st -y,R20
	.dbline -1
	.dbline 205
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 208
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x14,0
	.dbline 209
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L17
L14:
	.dbline 210
;  {
	.dbline 211
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L18
X0:
	.dbline 212
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x14,1
	xjmp L19
L18:
	.dbline 214
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x14,1
L19:
	.dbline 216
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 218
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x14,0
	.dbline 219
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x14,0
	.dbline 220
;  }
L15:
	.dbline 209
	inc R20
L17:
	.dbline 209
	cpi R20,8
	brlo L14
X1:
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read1 _CS8416_read1 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read1::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 225
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 229
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0xb,1
	.dbline 230
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 231
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 232
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 233
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0xb,1
	.dbline 235
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0xb,1
	.dbline 236
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 237
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 238
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 239
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0xb,1
	.dbline 241
;  
;  return data;
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read2::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 246
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 250
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0xb,2
	.dbline 251
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 252
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 253
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 254
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0xb,2
	.dbline 256
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0xb,2
	.dbline 257
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 258
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 259
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 260
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0xb,2
	.dbline 262
;   
;  return data;
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read3 _CS8416_read3 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read3::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 267
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 271
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS3_LOW;		// CS LOW
	cbi 0xb,3
	.dbline 272
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 273
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 274
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 275
;  CS8416_CS3_HIGH;		// CS HIGH
	sbi 0xb,3
	.dbline 277
;  
;  CS8416_CS3_LOW;		// CS LOW
	cbi 0xb,3
	.dbline 278
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 279
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 280
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 281
;  CS8416_CS3_HIGH;		// CS HIGH
	sbi 0xb,3
	.dbline 283
;   
;  return data;
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read4 _CS8416_read4 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read4::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 288
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 292
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS4_LOW;		// CS LOW
	cbi 0xb,4
	.dbline 293
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 294
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 295
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 296
;  CS8416_CS4_HIGH;		// CS HIGH
	sbi 0xb,4
	.dbline 298
;  
;  CS8416_CS4_LOW;		// CS LOW
	cbi 0xb,4
	.dbline 299
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 300
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 301
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 302
;  CS8416_CS4_HIGH;		// CS HIGH
	sbi 0xb,4
	.dbline 304
;   
;  return data;
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read5 _CS8416_read5 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read5::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 309
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 313
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS5_LOW;		// CS LOW
	cbi 0xe,0
	.dbline 314
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 315
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 316
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 317
;  CS8416_CS5_HIGH;		// CS HIGH
	sbi 0xe,0
	.dbline 319
;  
;  CS8416_CS5_LOW;		// CS LOW
	cbi 0xe,0
	.dbline 320
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 321
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 322
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 323
;  CS8416_CS5_HIGH;		// CS HIGH
	sbi 0xe,0
	.dbline 325
;   
;  return data;
	.dbline -2
L24:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read6 _CS8416_read6 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read6::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 330
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read6(unsigned char address)
; {
	.dbline 334
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS6_LOW;		// CS LOW
	cbi 0xe,1
	.dbline 335
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 336
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 337
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 338
;  CS8416_CS6_HIGH;		// CS HIGH
	sbi 0xe,1
	.dbline 340
;  
;  CS8416_CS6_LOW;		// CS LOW
	cbi 0xe,1
	.dbline 341
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 342
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 343
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 344
;  CS8416_CS6_HIGH;		// CS HIGH
	sbi 0xe,1
	.dbline 346
;   
;  return data;
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read7 _CS8416_read7 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read7::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 351
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read7(unsigned char address)
; {
	.dbline 355
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS7_LOW;		// CS LOW
	cbi 0xe,2
	.dbline 356
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 357
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 358
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 359
;  CS8416_CS7_HIGH;		// CS HIGH
	sbi 0xe,2
	.dbline 361
;  
;  CS8416_CS7_LOW;		// CS LOW
	cbi 0xe,2
	.dbline 362
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 363
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 364
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 365
;  CS8416_CS7_HIGH;		// CS HIGH
	sbi 0xe,2
	.dbline 367
;   
;  return data;
	.dbline -2
L26:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read8 _CS8416_read8 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read8::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 372
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read8(unsigned char address)
; {
	.dbline 376
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS8_LOW;		// CS LOW
	cbi 0xe,3
	.dbline 377
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 378
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 379
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 380
;  CS8416_CS8_HIGH;		// CS HIGH
	sbi 0xe,3
	.dbline 382
;  
;  CS8416_CS8_LOW;		// CS LOW
	cbi 0xe,3
	.dbline 383
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 384
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 385
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 386
;  CS8416_CS8_HIGH;		// CS HIGH
	sbi 0xe,3
	.dbline 388
;   
;  return data;
	.dbline -2
L27:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 394
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 397
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x14,0
	.dbline 398
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 400
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L32
L29:
	.dbline 401
;  {
	.dbline 403
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 405
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x9,0
	rjmp L33
X2:
	.dbline 406
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L34
L33:
	.dbline 408
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L34:
	.dbline 410
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x14,0
	.dbline 411
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x14,0
	.dbline 412
;  }
L30:
	.dbline 400
	inc R18
L32:
	.dbline 400
	cpi R18,8
	brlo L29
X3:
	.dbline 413
;  return data_in;
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_LOCK_ALL::
	xcall push_xgset303C
	.dbline -1
	.dbline 417
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 418
;  unsigned char status=0;
	clr R20
	.dbline 419
;  unsigned char i=0;
	.dbline 421
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 422
;  if (i == 0)
	tst R16
	brne L36
X4:
	.dbline 423
;  	status &= ~BIT0;				// signal is locked
	andi R20,254
	xjmp L37
L36:
	.dbline 425
;  else
;  	status |= BIT0;					// signal is not locked
	ori R20,1
L37:
	.dbline 427
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 428
;  if (i == 0)
	tst R16
	brne L38
X5:
	.dbline 429
;  	status &= ~BIT1;				// signal is locked
	andi R20,253
	xjmp L39
L38:
	.dbline 431
;  else
;  	status |= BIT1;					// signal is not locked
	ori R20,2
L39:
	.dbline 433
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 434
;  if (i == 0)
	tst R16
	brne L40
X6:
	.dbline 435
;  	status &= ~BIT2;				// signal is locked
	andi R20,251
	xjmp L41
L40:
	.dbline 437
;  else
;  	status |= BIT2;					// signal is not locked
	ori R20,4
L41:
	.dbline 439
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 440
;  if (i == 0)
	tst R16
	brne L42
X7:
	.dbline 441
;  	status &= ~BIT3;				// signal is locked
	andi R20,247
	xjmp L43
L42:
	.dbline 443
;  else
;  	status |= BIT3;					// signal is not locked
	ori R20,8
L43:
	.dbline 445
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R12,R16
	mov R10,R12
	.dbline 446
;  if (i == 0)
	tst R16
	brne L44
X8:
	.dbline 447
;  	status &= ~BIT4;				// signal is locked
	andi R20,239
	xjmp L45
L44:
	.dbline 449
;  else
;  	status |= BIT4;					// signal is not locked*/
	ori R20,16
L45:
	.dbline 451
;  
;  i = CS8416_read6(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read6
	mov R12,R16
	mov R10,R12
	.dbline 452
;  if (i == 0)
	tst R16
	brne L46
X9:
	.dbline 453
;  	status &= ~BIT5;				// signal is locked
	andi R20,223
	xjmp L47
L46:
	.dbline 455
;  else
;  	status |= BIT5;					// signal is not locked*/
	ori R20,32
L47:
	.dbline 457
; 
;  i = CS8416_read7(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read7
	mov R12,R16
	mov R10,R12
	.dbline 458
;  if (i == 0)
	tst R16
	brne L48
X10:
	.dbline 459
;  	status &= ~BIT6;				// signal is locked
	andi R20,191
	xjmp L49
L48:
	.dbline 461
;  else
;  	status |= BIT6;					// signal is not locked*/
	ori R20,64
L49:
	.dbline 463
; 
;  i = CS8416_read8(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read8
	mov R12,R16
	mov R10,R12
	.dbline 464
;  if (i == 0)
	tst R16
	brne L50
X11:
	.dbline 465
;  	status &= ~BIT7;				// signal is locked
	andi R20,127
	xjmp L51
L50:
	.dbline 467
;  else
;  	status |= BIT7;					// signal is not locked*/
	ori R20,128
L51:
	.dbline 469
; 
;  return status;
	mov R16,R20
	.dbline -2
L35:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 505
; }
; /*****************************************************************
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
;  unsigned char status=0;
;  unsigned char i=0;
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x01;					// signal is not PCM audio
;  else
;  	status &= ~0x01;				// signal is PCM audio
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x02;					// signal is not PCM audio
;  else
;  	status &= ~0x02;				// signal is PCM audio
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x04;					// signal is not PCM audio
;  else
;  	status &= ~0x04;				// signal is PCM audio
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;   	status |= 0x08;					// signal is not PCM audio
;  else
;  	status &= ~0x08;				// signal is PCM audio
; 
;  return status;
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 506
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L53
X12:
	lds R24,_lock_status
	cpi R24,1
	breq L53
X13:
	.dbline 506
	.dbline 508
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 510
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X20
	xjmp L54
X20:
X14:
	.dbline 511
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 512
; 	}
	xjmp L54
L53:
	.dbline 514
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L57
X15:
	lds R24,_lock_status
	cpi R24,1
	brne L57
X16:
	.dbline 514
	.dbline 516
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 517
; 	}
	xjmp L58
L57:
	.dbline 519
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	breq L59
X17:
	lds R24,_lock_status
	cpi R24,1
	breq L59
X18:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L59
X19:
	.dbline 519
	.dbline 521
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 522
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 526
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 528
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 529
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 534
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 535
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 536
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 542
; 	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	//frame_sync = NO;	 
; 	//buffer_full = NO;	 
;  	}
	xjmp L60
L59:
	.dbline 544
; 
;   else { 
	.dbline 547
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 548
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 549
; 	}	
L60:
L58:
L54:
	.dbline -2
L52:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\cs84xx.c
_Adata::
	.blkb 1
	.dbsym e Adata _Adata c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
; }
