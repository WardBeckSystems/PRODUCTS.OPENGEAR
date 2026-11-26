	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v100\altera.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v100\altera.c
_data_sync_verified::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v100\altera.c
	.dbsym e data_sync_verified _data_sync_verified c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v100\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 35
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "altera.h"
; 
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; void write_data(unsigned char data_out);
; void ALTERA_RESET(unsigned int delay);
; void ALTERA_read_write(void);
; unsigned char ALTERA_read_write_data(unsigned char data_out);
; 
; //unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER_METADATA], ALTERA_BUFFER_in[ALTERA_BUFFER_METADATA];
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; 
; #ifdef EVERYTHING
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; 
; unsigned char pALTERA13 = 0x00;
; #endif
; 
; unsigned char data_sync_verified = NO;
; unsigned int altera_buffer_constant;
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 37
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x14,2
	xjmp L5
L4:
	.dbline 39
;  
;  while (delay != 0){
	.dbline 40
;   WDR();
	wdr
	.dbline 41
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 42
;   }
L5:
	.dbline 39
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline 44
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
	cbi 0x14,2
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	.dbline -1
	.dbline 50
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 53
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,5
	.dbline 55
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L11
L8:
	.dbline 56
;  {
	.dbline 57
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L12
X1:
	.dbline 58
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x2,6
	xjmp L13
L12:
	.dbline 60
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,6
L13:
	.dbline 62
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 64
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,5
	.dbline 65
;   ALTERA_CLOCK_LOW;
	cbi 0x5,5
	.dbline 66
;  }
L9:
	.dbline 55
	inc R20
L11:
	.dbline 55
	cpi R20,8
	brlo L8
X2:
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20,R21
	.even
_ALTERA_read_write::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 149
; }
; #ifdef ALTERA1_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
;  data_in = 0;			  	 // reset the data register
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
;  {
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
;   
;   data_in = data_in << 1;	 // left shift 1 place
;   
;   if ((DATA_READ) == 0) 
;   	 data_in &= ~BIT0;	  	 // read 0 for data
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
;  }
;  return data_in;
; }
; #endif
; #ifdef ALTERA2_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
;  data_in = 0;			  	 // reset the data register
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
;  {
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
;   
;   data_in = data_in << 1;	 // left shift 1 place
;   
;   if ((DATA_READ1) == 0) 
;   	 data_in &= ~BIT0;	  	 // read 0 for data
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
;  }
;  return data_in;
; }
; #endif
; #ifdef ALTERA3_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
;  data_in = 0;			  	 // reset the data register
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
;  {
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
;   
;   data_in = data_in << 1;	 // left shift 1 place
;   
;   if ((DATA_READ2) == 0) 
;   	 data_in &= ~BIT0;	  	 // read 0 for data
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
;  }
;  return data_in;
; }
; #endif
; //#ifdef METADATA_DETECTION
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 150
;  unsigned int index = 0;
	clr R20
	clr R21
	.dbline 151
;  CLI();
	cli
	.dbline 153
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x5,4
	.dbline 154
;  NOP();
	nop
	.dbline 155
;  ALTERA_FSYNCH_LOW;
	cbi 0x5,4
	xjmp L16
L15:
	.dbline 157
;  
;  while (index < ALTERA_BUFFER){
	.dbline 159
;  //while (index < altera_buffer_constant){
;  	   WDR();
	wdr
	.dbline 160
;  	   ALTERA_BUFFER_in[ALTERA_BUFFER-index-1] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R30,16
	ldi R31,0
	sub R30,R20
	sbc R31,R21
	sbiw R30,1
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 161
;  	   index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 162
; 	   }
L16:
	.dbline 157
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlo L15
X3:
	.dbline 164
;  
;  NOP();
	nop
	.dbline 165
;  SEI();
	sei
	.dbline -2
L14:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r index 20 i
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 264
;  
; }
; //#endif
; //#ifndef METADATA_DETECTION
; /*****************************************************************
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
;  unsigned char index = 0;
;  
;  while (index < ALTERA_BUFFER){
;  	   WDR();
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
;  	   index++;
; 	   }
;  
;  ALTERA_FSYNCH_HIGH;
;  
;  
; }
; #endif
; /******************************************************************
;  // call this routine to reads the ALTERA data
;  // 18 BYTES of data
;  // ALTERA 1-6 are for the first group of audio
;  
;  // ALTERA 1-4 are audio sample counts
;  // ALTERA 5 
;  // ALTERA 6 is alignment check
;  
;  // ALTERA 7-12 are for the second group of audio
;  
;  // ALTERA 7-10 are audio sample counts
;  // ALTERA 11 
;  // ALTERA 12 is alignment check
;  
;  // ALTERA 13-18 aux
;  
;  // ALTERA 13 is the DIP SWITCH settings
;  // ALTERA 14-16 
;  // ALTERA 17 
;  // ALTERA 18 is alignment check
;  
;  
; void ALTERA_read(void)
; {
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
;  STROBE_READ_HIGH;
;  STROBE_READ_LOW;
;  
;  ALTERA1 = read_data();
;  ALTERA2 = read_data();
;  ALTERA3 = read_data();
;  ALTERA4 = read_data();
;  ALTERA5 = read_data();
;  ALTERA6 = read_data();
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
;  STROBE_READ_HIGH;
;  STROBE_READ_LOW;
;  
;  ALTERA7 = read_data1();
;  ALTERA8 = read_data1();
;  ALTERA9 = read_data1();
;  ALTERA10 = read_data1();
;  ALTERA11 = read_data1();
;  ALTERA12 = read_data1();
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
;  STROBE_READ_HIGH;
;  STROBE_READ_LOW;
;  
;  ALTERA13 = read_data2();
;  ALTERA14 = read_data2();
;  ALTERA15 = read_data2();
;  ALTERA16 = read_data2();
;  ALTERA17 = read_data2();
;  ALTERA18 = read_data2();
; #endif
;  
; }*/
; //#ifdef METADATA_DETECTION
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 265
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 270
;  
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock low
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L22
L19:
	.dbline 271
;  {
	.dbline 272
;   NOP();
	nop
	.dbline 273
;   NOP();
	nop
	.dbline 274
;   ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,5
	.dbline 276
;   
;   if ((data_out & BIT0) == 0)
	sbrc R16,0
	rjmp L23
X4:
	.dbline 277
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x5,6
	xjmp L24
L23:
	.dbline 279
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,6
L24:
	.dbline 281
;   
;   data_out = data_out >> 1;	 	  // left shift 1 place
	lsr R16
	.dbline 285
;   
;   //ALTERA_CLOCK_HIGH;
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 287
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x3,7
	rjmp L25
X5:
	.dbline 288
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L26
L25:
	.dbline 290
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L26:
	.dbline 293
;   
;   //ALTERA_CLOCK_LOW;
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,5
	.dbline 296
;    
;   
;    }
L20:
	.dbline 270
	inc R22
L22:
	.dbline 270
	cpi R22,8
	brlo L19
X6:
	.dbline 298
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v100\altera.c
_altera_buffer_constant::
	.blkb 2
	.dbsym e altera_buffer_constant _altera_buffer_constant i
_ALTERA_BUFFER_in::
	.blkb 16
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[16:16]c
_ALTERA_BUFFER_out::
	.blkb 16
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[16:16]c
; }
; //#endif
; /*#ifndef METADATA_DETECTION
; /*****************************************************************
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
;  unsigned char i, data_in = 0;
;  
;  ALTERA_FSYNCH_LOW;
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
;  {
;   if ((data_out & BIT7) == 0)
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
;   
;   ALTERA_CLOCK_HIGH;
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
;   
;   if ((ALTERA_DATA_READ) != 0)
;   	 data_in |= BIT0;  	 		  // received 1 for data
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
;   
;   ALTERA_CLOCK_LOW;
;   
;   
;    }
; 
;  return data_in;
; }
; #endif*/
