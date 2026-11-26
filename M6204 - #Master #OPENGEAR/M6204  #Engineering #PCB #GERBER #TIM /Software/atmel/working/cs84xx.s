	.module cs84xx.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
	.dbsym e lock_counter _lock_counter i
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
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
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	sbi 0x11,3
	.dbline 42
;  //CS8416_RS2_HIGH;		  // take CS8416 out of reset
; 
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 43
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 44
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 45
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 46
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 48
;  //CS8416_write_ALL(0x05,0x85); // send to address 5 - I2S output
;  CS8416_write_ALL(0x05,0x05); // send to address 5 - I2S output
	ldi R18,5
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 49
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L1:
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
	.dbline 56
;  //CS8416_write_ALL(0x18,0xC0); // send to address 18
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 59
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0xb,1
	.dbline 60
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0xb,2
	.dbline 61
;  CS8416_CS3_LOW;		  //CS LOW
	cbi 0xb,3
	.dbline 62
;  CS8416_CS4_LOW;		  //CS LOW
	cbi 0xb,4
	.dbline 63
;  CS8416_CS5_LOW;		  //CS LOW
	cbi 0xe,0
	.dbline 64
;  CS8416_CS6_LOW;		  //CS LOW
	cbi 0xe,1
	.dbline 65
;  CS8416_CS7_LOW;		  //CS LOW
	cbi 0xe,2
	.dbline 66
;  CS8416_CS8_LOW;		  //CS LOW
	cbi 0xe,3
	.dbline 68
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 69
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 70
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 71
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 73
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0xb,1
	.dbline 74
;  CS8416_CS2_HIGH;			// CS HIGH
	sbi 0xb,2
	.dbline 75
;  CS8416_CS3_HIGH;			// CS HIGH
	sbi 0xb,3
	.dbline 76
;  CS8416_CS4_HIGH;			// CS HIGH
	sbi 0xb,4
	.dbline 77
;  CS8416_CS5_HIGH;			// CS HIGH
	sbi 0xe,0
	.dbline 78
;  CS8416_CS6_HIGH;			// CS HIGH
	sbi 0xe,1
	.dbline 79
;  CS8416_CS7_HIGH;			// CS HIGH
	sbi 0xe,2
	.dbline 80
;  CS8416_CS8_HIGH;			// CS HIGH
	sbi 0xe,3
	.dbline -2
L2:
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
	.dbline 86
; 
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 89
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0xb,1
	.dbline 90
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 91
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 92
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 93
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 94
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0xb,1
	.dbline -2
L3:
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
	.dbline 99
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 102
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0xb,2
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
;  CS8416_CS2_HIGH;		  //CS HIGH
	sbi 0xb,2
	.dbline -2
L4:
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
	.dbline 113
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 116
;  unsigned char header;
;  
;  CS8416_CS3_LOW;		  //CS LOW
	cbi 0xb,3
	.dbline 117
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 118
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 119
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 120
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 121
;  CS8416_CS3_HIGH;		  //CS HIGH
	sbi 0xb,3
	.dbline -2
L5:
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
	.dbline 126
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 129
;  unsigned char header;
;  
;  CS8416_CS4_LOW;		  //CS LOW
	cbi 0xb,4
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
;  CS8416_CS4_HIGH;		  //CS LOW
	sbi 0xb,4
	.dbline -2
L6:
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
	.dbline 139
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 142
;  unsigned char header;
;  
;  CS8416_CS5_LOW;		  //CS LOW
	cbi 0xe,0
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
;  CS8416_CS5_HIGH;		  //CS HIGH
	sbi 0xe,0
	.dbline -2
L7:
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
	.dbline 152
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write6(unsigned char address, unsigned char data)
; {
	.dbline 155
;  unsigned char header;
;  
;  CS8416_CS6_LOW;		  //CS LOW
	cbi 0xe,1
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
;  CS8416_CS6_HIGH;		  //CS HIGH
	sbi 0xe,1
	.dbline -2
L8:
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
	.dbline 165
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write7(unsigned char address, unsigned char data)
; {
	.dbline 168
;  unsigned char header;
;  
;  CS8416_CS7_LOW;		  //CS LOW
	cbi 0xe,2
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
;  CS8416_CS7_HIGH;		  //CS HIGH
	sbi 0xe,2
	.dbline -2
L9:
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
	.dbline 178
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write8(unsigned char address, unsigned char data)
; {
	.dbline 181
;  unsigned char header;
;  
;  CS8416_CS8_LOW;		  //CS LOW
	cbi 0xe,3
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
;  CS8416_CS8_HIGH;		  //CS HIGH
	sbi 0xe,3
	.dbline -2
L10:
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
	.dbline 192
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 195
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x14,0
	.dbline 196
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L15
L12:
	.dbline 197
;  {
	.dbline 198
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L16
X0:
	.dbline 199
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x14,1
	xjmp L17
L16:
	.dbline 201
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x14,1
L17:
	.dbline 203
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 205
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x14,0
	.dbline 206
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x14,0
	.dbline 207
;  }
L13:
	.dbline 196
	inc R20
L15:
	.dbline 196
	cpi R20,8
	brlo L12
X1:
	.dbline -2
L11:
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
	.dbline 212
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 216
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0xb,1
	.dbline 217
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 218
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 219
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 220
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0xb,1
	.dbline 222
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0xb,1
	.dbline 223
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 224
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 225
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 226
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0xb,1
	.dbline 228
;  
;  return data;
	.dbline -2
L18:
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
	.dbline 233
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 237
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0xb,2
	.dbline 238
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 239
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 240
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 241
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0xb,2
	.dbline 243
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0xb,2
	.dbline 244
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 245
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 246
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 247
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0xb,2
	.dbline 249
;   
;  return data;
	.dbline -2
L19:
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
	.dbline 254
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 258
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS3_LOW;		// CS LOW
	cbi 0xb,3
	.dbline 259
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 260
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 261
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 262
;  CS8416_CS3_HIGH;		// CS HIGH
	sbi 0xb,3
	.dbline 264
;  
;  CS8416_CS3_LOW;		// CS LOW
	cbi 0xb,3
	.dbline 265
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 266
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 267
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 268
;  CS8416_CS3_HIGH;		// CS HIGH
	sbi 0xb,3
	.dbline 270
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
	.dbline 275
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 279
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS4_LOW;		// CS LOW
	cbi 0xb,4
	.dbline 280
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 281
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 282
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 283
;  CS8416_CS4_HIGH;		// CS HIGH
	sbi 0xb,4
	.dbline 285
;  
;  CS8416_CS4_LOW;		// CS LOW
	cbi 0xb,4
	.dbline 286
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 287
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 288
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 289
;  CS8416_CS4_HIGH;		// CS HIGH
	sbi 0xb,4
	.dbline 291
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
	.dbline 296
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 300
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS5_LOW;		// CS LOW
	cbi 0xe,0
	.dbline 301
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 302
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 303
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 304
;  CS8416_CS5_HIGH;		// CS HIGH
	sbi 0xe,0
	.dbline 306
;  
;  CS8416_CS5_LOW;		// CS LOW
	cbi 0xe,0
	.dbline 307
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 308
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 309
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 310
;  CS8416_CS5_HIGH;		// CS HIGH
	sbi 0xe,0
	.dbline 312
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
	.dbline 317
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read6(unsigned char address)
; {
	.dbline 321
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS6_LOW;		// CS LOW
	cbi 0xe,1
	.dbline 322
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 323
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 324
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 325
;  CS8416_CS6_HIGH;		// CS HIGH
	sbi 0xe,1
	.dbline 327
;  
;  CS8416_CS6_LOW;		// CS LOW
	cbi 0xe,1
	.dbline 328
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 329
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 330
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 331
;  CS8416_CS6_HIGH;		// CS HIGH
	sbi 0xe,1
	.dbline 333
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
	.dbline 338
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read7(unsigned char address)
; {
	.dbline 342
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS7_LOW;		// CS LOW
	cbi 0xe,2
	.dbline 343
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 344
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 345
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 346
;  CS8416_CS7_HIGH;		// CS HIGH
	sbi 0xe,2
	.dbline 348
;  
;  CS8416_CS7_LOW;		// CS LOW
	cbi 0xe,2
	.dbline 349
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 350
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 351
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 352
;  CS8416_CS7_HIGH;		// CS HIGH
	sbi 0xe,2
	.dbline 354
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
	.dbline 359
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read8(unsigned char address)
; {
	.dbline 363
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS8_LOW;		// CS LOW
	cbi 0xe,3
	.dbline 364
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 365
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 366
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 367
;  CS8416_CS8_HIGH;		// CS HIGH
	sbi 0xe,3
	.dbline 369
;  
;  CS8416_CS8_LOW;		// CS LOW
	cbi 0xe,3
	.dbline 370
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 371
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 372
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 373
;  CS8416_CS8_HIGH;		// CS HIGH
	sbi 0xe,3
	.dbline 375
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
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 381
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 384
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x14,0
	.dbline 385
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 387
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L30
L27:
	.dbline 388
;  {
	.dbline 390
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 392
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x9,0
	rjmp L31
X2:
	.dbline 393
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L32
L31:
	.dbline 395
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L32:
	.dbline 397
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x14,0
	.dbline 398
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x14,0
	.dbline 399
;  }
L28:
	.dbline 387
	inc R18
L30:
	.dbline 387
	cpi R18,8
	brlo L27
X3:
	.dbline 400
;  return data_in;
	.dbline -2
L26:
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
	.dbline 404
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 405
;  unsigned char status=0;
	clr R20
	.dbline 406
;  unsigned char i=0;
	.dbline 408
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 409
;  if (i == 0)
	tst R16
	brne L34
X4:
	.dbline 410
;  	status &= ~BIT0;				// signal is locked
	andi R20,254
	xjmp L35
L34:
	.dbline 412
;  else
;  	status |= BIT0;					// signal is not locked
	ori R20,1
L35:
	.dbline 414
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 415
;  if (i == 0)
	tst R16
	brne L36
X5:
	.dbline 416
;  	status &= ~BIT1;				// signal is locked
	andi R20,253
	xjmp L37
L36:
	.dbline 418
;  else
;  	status |= BIT1;					// signal is not locked
	ori R20,2
L37:
	.dbline 420
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 421
;  if (i == 0)
	tst R16
	brne L38
X6:
	.dbline 422
;  	status &= ~BIT2;				// signal is locked
	andi R20,251
	xjmp L39
L38:
	.dbline 424
;  else
;  	status |= BIT2;					// signal is not locked
	ori R20,4
L39:
	.dbline 426
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 427
;  if (i == 0)
	tst R16
	brne L40
X7:
	.dbline 428
;  	status &= ~BIT3;				// signal is locked
	andi R20,247
	xjmp L41
L40:
	.dbline 430
;  else
;  	status |= BIT3;					// signal is not locked
	ori R20,8
L41:
	.dbline 432
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R12,R16
	mov R10,R12
	.dbline 433
;  if (i == 0)
	tst R16
	brne L42
X8:
	.dbline 434
;  	status &= ~BIT4;				// signal is locked
	andi R20,239
	xjmp L43
L42:
	.dbline 436
;  else
;  	status |= BIT4;					// signal is not locked*/
	ori R20,16
L43:
	.dbline 438
;  
;  i = CS8416_read6(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read6
	mov R12,R16
	mov R10,R12
	.dbline 439
;  if (i == 0)
	tst R16
	brne L44
X9:
	.dbline 440
;  	status &= ~BIT5;				// signal is locked
	andi R20,223
	xjmp L45
L44:
	.dbline 442
;  else
;  	status |= BIT5;					// signal is not locked*/
	ori R20,32
L45:
	.dbline 444
; 
;  i = CS8416_read7(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read7
	mov R12,R16
	mov R10,R12
	.dbline 445
;  if (i == 0)
	tst R16
	brne L46
X10:
	.dbline 446
;  	status &= ~BIT6;				// signal is locked
	andi R20,191
	xjmp L47
L46:
	.dbline 448
;  else
;  	status |= BIT6;					// signal is not locked*/
	ori R20,64
L47:
	.dbline 450
; 
;  i = CS8416_read8(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read8
	mov R12,R16
	mov R10,R12
	.dbline 451
;  if (i == 0)
	tst R16
	brne L48
X11:
	.dbline 452
;  	status &= ~BIT7;				// signal is locked
	andi R20,127
	xjmp L49
L48:
	.dbline 454
;  else
;  	status |= BIT7;					// signal is not locked*/
	ori R20,128
L49:
	.dbline 456
; 
;  return status;
	mov R16,R20
	.dbline -2
L33:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 492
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
	.dbline 493
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L51
X12:
	lds R24,_lock_status
	cpi R24,1
	breq L51
X13:
	.dbline 493
	.dbline 495
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 497
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X20
	xjmp L52
X20:
X14:
	.dbline 498
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 499
; 	}
	xjmp L52
L51:
	.dbline 501
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L55
X15:
	lds R24,_lock_status
	cpi R24,1
	brne L55
X16:
	.dbline 501
	.dbline 503
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 504
; 	}
	xjmp L56
L55:
	.dbline 506
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	breq L57
X17:
	lds R24,_lock_status
	cpi R24,1
	breq L57
X18:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L57
X19:
	.dbline 506
	.dbline 508
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 509
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 513
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 515
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 516
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 521
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 522
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 523
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 529
; 	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	//frame_sync = NO;	 
; 	//buffer_full = NO;	 
;  	}
	xjmp L58
L57:
	.dbline 531
; 
;   else { 
	.dbline 534
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 535
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 536
; 	}	
L58:
L56:
L52:
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\cs84xx.c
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
