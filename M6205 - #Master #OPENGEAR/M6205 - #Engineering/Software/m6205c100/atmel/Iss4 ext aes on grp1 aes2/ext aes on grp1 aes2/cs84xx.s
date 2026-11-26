	.module cs84xx.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
	.dbsym e lock_counter _lock_counter i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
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
	.dbline 40
;  
;  CS8416_RS1_LOW;		  // place the CS8416 into reset
	cbi 0xb,1
	.dbline 42
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_LOW;		  // place the CS8416 into reset
	cbi 0xb,1
	.dbline 45
; #endif
;  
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
	.dbline 49
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 51
;  
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	sbi 0xb,1
	.dbline 53
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
	sbi 0xb,1
	.dbline 56
; #endif
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 57
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 58
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 59
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 60
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 61
;  CS8416_write_ALL(0x05,0x80); // send to address 5 - Master Mode - Left justified
	ldi R18,128
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 64
;  //CS8416_write_ALL(0x05,0x85); // send to address 5 - Master Mode - I2S output
;  //CS8416_write_ALL(0x05,0x05); // send to address 5 - Slave Mode - I2S output
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L2:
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
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 72
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x14,1
	.dbline 74
; #ifdef AES2_AVAILABLE
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x14,0
	.dbline 95
; #endif
; #ifdef AES3_AVAILABLE
;  CS8416_CS3_LOW;		  //CS LOW
; #endif
; #ifdef AES4_AVAILABLE
;  CS8416_CS4_LOW;		  //CS LOW
; #endif
; #ifdef AES5_AVAILABLE
;  CS8416_CS5_LOW;		  //CS LOW
; #endif
; #ifdef AES6_AVAILABLE
;  CS8416_CS6_LOW;		  //CS LOW
; #endif
; #ifdef AES7_AVAILABLE
;  CS8416_CS7_LOW;		  //CS LOW
; #endif
; #ifdef AES8_AVAILABLE
;  CS8416_CS8_LOW;		  //CS LOW
; #endif
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 96
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 97
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 98
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 100
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x14,1
	.dbline 102
; #ifdef AES2_AVAILABLE
;  CS8416_CS2_HIGH;			// CS HIGH
	sbi 0x14,0
	.dbline -2
L3:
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
	.dbline 126
; #endif
; #ifdef AES3_AVAILABLE
;  CS8416_CS3_HIGH;			// CS HIGH
; #endif
; #ifdef AES4_AVAILABLE
;  CS8416_CS4_HIGH;			// CS HIGH
; #endif
; #ifdef AES5_AVAILABLE
;  CS8416_CS5_HIGH;			// CS HIGH
; #endif
; #ifdef AES6_AVAILABLE
;  CS8416_CS6_HIGH;			// CS HIGH
; #endif
; #ifdef AES7_AVAILABLE
;  CS8416_CS7_HIGH;			// CS HIGH
; #endif
; #ifdef AES8_AVAILABLE
;  CS8416_CS8_HIGH;			// CS HIGH
; #endif
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 129
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x14,1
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
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x14,1
	.dbline -2
L4:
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
	.dbline 140
; }
; #ifdef AES2_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 143
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x14,0
	.dbline 144
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 145
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 146
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 147
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 148
;  CS8416_CS2_HIGH;		  //CS HIGH
	sbi 0x14,0
	.dbline -2
L5:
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
	.dbline 245
;  
; }
; #endif
; #ifdef AES3_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS3_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS3_HIGH;		  //CS HIGH
; }
; #endif
; #ifdef AES4_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS4_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS4_HIGH;		  //CS LOW
; }
; #endif
; #ifdef AES5_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS5_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS5_HIGH;		  //CS HIGH
; }
; #endif
; #ifdef AES6_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write6(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS6_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS6_HIGH;		  //CS HIGH
; }
; #endif
; #ifdef AES7_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write7(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS7_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS7_HIGH;		  //CS HIGH
; }
; #endif
; #ifdef AES8_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write8(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS8_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS8_HIGH;		  //CS HIGH
; }
; #endif
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 248
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0xb,3
	.dbline 249
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L10
L7:
	.dbline 250
;  {
	.dbline 251
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L11
X0:
	.dbline 252
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0xb,2
	xjmp L12
L11:
	.dbline 254
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0xb,2
L12:
	.dbline 256
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 258
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0xb,3
	.dbline 259
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0xb,3
	.dbline 260
;  }
L8:
	.dbline 249
	inc R20
L10:
	.dbline 249
	cpi R20,8
	brlo L7
X1:
	.dbline -2
L6:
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
	.dbline 265
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 269
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0x14,1
	.dbline 270
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 271
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 272
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 273
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x14,1
	.dbline 275
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0x14,1
	.dbline 276
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 277
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 278
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 279
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x14,1
	.dbline 281
;  
;  return data;
	.dbline -2
L13:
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
	.dbline 287
; }
; #ifdef AES2_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 291
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x14,0
	.dbline 292
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 293
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 294
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 295
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x14,0
	.dbline 297
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x14,0
	.dbline 298
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 299
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 300
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 301
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x14,0
	.dbline 303
;   
;  return data;
	.dbline -2
L14:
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
	.dbline 447
; }
; #endif
; #ifdef AES3_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS3_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS3_HIGH;		// CS HIGH
;  
;  CS8416_CS3_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS3_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES4_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS4_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS4_HIGH;		// CS HIGH
;  
;  CS8416_CS4_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS4_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES5_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS5_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS5_HIGH;		// CS HIGH
;  
;  CS8416_CS5_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS5_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES6_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read6(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS6_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS6_HIGH;		// CS HIGH
;  
;  CS8416_CS6_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS6_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES7_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read7(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS7_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS7_HIGH;		// CS HIGH
;  
;  CS8416_CS7_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS7_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES8_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read8(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS8_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS8_HIGH;		// CS HIGH
;  
;  CS8416_CS8_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS8_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 450
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0xb,3
	.dbline 451
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 453
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L19
L16:
	.dbline 454
;  {
	.dbline 456
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 458
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x9,4
	rjmp L20
X2:
	.dbline 459
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L21
L20:
	.dbline 461
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L21:
	.dbline 463
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0xb,3
	.dbline 464
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0xb,3
	.dbline 465
;  }
L17:
	.dbline 453
	inc R18
L19:
	.dbline 453
	cpi R18,8
	brlo L16
X3:
	.dbline 466
;  return data_in;
	.dbline -2
L15:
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
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 470
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 471
;  unsigned char status=0;
	clr R20
	.dbline 472
;  unsigned char i=0;
	.dbline 474
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 475
;  if (i == 0)
	tst R16
	brne L23
X4:
	.dbline 476
;  	status &= ~BIT0;				// signal is locked
	andi R20,254
	xjmp L24
L23:
	.dbline 478
;  else
;  	status |= BIT0;					// signal is not locked
	ori R20,1
L24:
	.dbline 480
; #ifdef AES2_AVAILABLE
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 481
;  if (i == 0)
	tst R16
	brne L25
X5:
	.dbline 482
;  	status &= ~BIT1;				// signal is locked
	andi R20,253
	xjmp L26
L25:
	.dbline 484
;  else
;  	status |= BIT1;					// signal is not locked
	ori R20,2
L26:
	.dbline 528
; #endif
; #ifdef AES3_AVAILABLE
;  i = CS8416_read3(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT2;				// signal is locked
;  else
;  	status |= BIT2;					// signal is not locked
; #endif
; #ifdef AES4_AVAILABLE
;  i = CS8416_read4(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT3;				// signal is locked
;  else
;  	status |= BIT3;					// signal is not locked
; #endif
; #ifdef AES5_AVAILABLE
;  i = CS8416_read5(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT4;				// signal is locked
;  else
;  	status |= BIT4;					// signal is not locked*/
; #endif
; #ifdef AES6_AVAILABLE
;  i = CS8416_read6(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT5;				// signal is locked
;  else
;  	status |= BIT5;					// signal is not locked*/
; #endif
; #ifdef AES7_AVAILABLE
;  i = CS8416_read7(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT6;				// signal is locked
;  else
;  	status |= BIT6;					// signal is not locked*/
; #endif
; #ifdef AES8_AVAILABLE
;  i = CS8416_read8(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT7;				// signal is locked
;  else
;  	status |= BIT7;					// signal is not locked*/
; #endif
;  return status;
	mov R16,R20
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 564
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
	.dbline 565
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L28
X6:
	lds R24,_lock_status
	cpi R24,1
	breq L28
X7:
	.dbline 565
	.dbline 567
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 569
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X14
	xjmp L29
X14:
X8:
	.dbline 570
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 571
; 	}
	xjmp L29
L28:
	.dbline 573
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L32
X9:
	lds R24,_lock_status
	cpi R24,1
	brne L32
X10:
	.dbline 573
	.dbline 575
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 576
; 	}
	xjmp L33
L32:
	.dbline 578
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	breq L34
X11:
	lds R24,_lock_status
	cpi R24,1
	breq L34
X12:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L34
X13:
	.dbline 578
	.dbline 580
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 582
;  #ifdef AES2_AVAILABLE
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 587
;  #endif
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 589
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 591
;  #ifdef AES2_AVAILABLE
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 597
;  #endif
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 598
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 599
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 605
; 	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	//frame_sync = NO;	 
; 	//buffer_full = NO;	 
;  	}
	xjmp L35
L34:
	.dbline 607
; 
;   else { 
	.dbline 610
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 611
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 612
; 	}	
L35:
L33:
L29:
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\ISS4EX~1\EXTAES~1\cs84xx.c
_Adata::
	.blkb 1
	.dbsym e Adata _Adata c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
; }
