	.module cs84xx.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
_pAstatus::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
	.dbsym e pAstatus _pAstatus c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
	.dbsym e lock_counter _lock_counter i
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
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
; unsigned char Aformat, Astatus, pAstatus = 0xFF, Adata, lock_status=0;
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
	sbi 0x8,5
	.dbline 44
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
; #endif
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 45
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 47
;  //CS8416_write_ALL(0x01,0x06); // send to address 1 - 128fs
;  CS8416_write_ALL(0x02,0x08); // send to address 2
	ldi R18,8
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 48
;  CS8416_write_ALL(0x03,0x88); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,136
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 49
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 50
;  CS8416_write_ALL(0x05,0xB0); // send to address 5 - Master Mode - aes output
	ldi R18,176
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 53
;  //CS8416_write_ALL(0x05,0x85); // send to address 5 - Master Mode - I2S output
;  //CS8416_write_ALL(0x05,0x05); // send to address 5 - Slave Mode - I2S output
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
	.dbline 58
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 61
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 84
; #ifdef AES2_AVAILABLE
;  CS8416_CS2_LOW;		  //CS LOW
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
	.dbline 85
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 86
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 87
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 89
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,4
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
	.dbline 115
; #ifdef AES2_AVAILABLE
;  CS8416_CS2_HIGH;			// CS HIGH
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
	.dbline 118
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 119
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 120
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 121
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 122
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 123
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,4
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
	.dbline 234
; }
; #ifdef AES2_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS2_HIGH;		  //CS HIGH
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
	.dbline 237
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 238
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L10
L7:
	.dbline 239
;  {
	.dbline 240
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L11
X0:
	.dbline 241
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x8,1
	xjmp L12
L11:
	.dbline 243
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x8,1
L12:
	.dbline 245
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 247
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x8,2
	.dbline 248
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x8,2
	.dbline 249
;  }
L8:
	.dbline 238
	inc R20
L10:
	.dbline 238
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
	.dbline 254
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 258
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0x8,4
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
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,4
	.dbline 264
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0x8,4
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
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,4
	.dbline 270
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
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 436
; }
; #ifdef AES2_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS2_HIGH;		// CS HIGH
;  
;  CS8416_CS2_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS2_HIGH;		// CS HIGH
;   
;  return data;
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
	.dbline 439
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 440
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 442
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L18
L15:
	.dbline 443
;  {
	.dbline 445
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 447
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x6,3
	rjmp L19
X2:
	.dbline 448
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L20
L19:
	.dbline 450
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L20:
	.dbline 452
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x8,2
	.dbline 453
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x8,2
	.dbline 454
;  }
L16:
	.dbline 442
	inc R18
L18:
	.dbline 442
	cpi R18,8
	brlo L15
X3:
	.dbline 455
;  return data_in;
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;              i -> R10
;         status -> R20
	.even
_CS8416_READ_LOCK_ALL::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 459
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 460
;  unsigned char status=0;
	clr R20
	.dbline 461
;  unsigned char i=0;
	.dbline 463
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 464
;  if (i == 0)
	tst R16
	brne L22
X4:
	.dbline 465
;  	status &= ~BIT0;				// signal is locked
	andi R20,254
	xjmp L23
L22:
	.dbline 467
;  else
;  	status |= BIT0;					// signal is not locked
	ori R20,1
L23:
	.dbline 517
; #ifdef AES2_AVAILABLE
;  i = CS8416_read2(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~BIT1;				// signal is locked
;  else
;  	status |= BIT1;					// signal is not locked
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
L21:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r status 20 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 553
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
	.dbline 554
;  if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L25
X5:
	lds R24,_lock_status
	cpi R24,1
	breq L25
X6:
	.dbline 554
	.dbline 556
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 558
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X13
	xjmp L26
X13:
X7:
	.dbline 559
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 560
; 	}
	xjmp L26
L25:
	.dbline 562
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L29
X8:
	lds R24,_lock_status
	cpi R24,1
	brne L29
X9:
	.dbline 562
	.dbline 564
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 565
; 	}
	xjmp L30
L29:
	.dbline 567
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	breq L31
X10:
	lds R24,_lock_status
	cpi R24,1
	breq L31
X11:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L31
X12:
	.dbline 567
	.dbline 569
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 574
;  	//CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 576
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 582
;  	//CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 583
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 584
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 590
; 	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	//frame_sync = NO;	 
; 	//buffer_full = NO;	 
;  	}
	xjmp L32
L31:
	.dbline 592
; 
;   else { 
	.dbline 595
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 596
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 597
; 	}	
L32:
L30:
L26:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\cs84xx.c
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
