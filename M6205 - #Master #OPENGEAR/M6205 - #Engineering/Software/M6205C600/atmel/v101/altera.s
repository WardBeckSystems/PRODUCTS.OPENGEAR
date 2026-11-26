	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
_alteraMemoryProgrammed::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
	.dbsym e alteraMemoryProgrammed _alteraMemoryProgrammed c
_data_sync_verified::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
	.dbsym e data_sync_verified _data_sync_verified c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 34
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
; unsigned char alteraMemoryProgrammed = YES;
; 
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER_METADATA], ALTERA_BUFFER_in[ALTERA_BUFFER_METADATA];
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
	.dbline 36
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x14,2
	xjmp L6
L5:
	.dbline 38
;  
;  while (delay != 0){
	.dbline 39
;   WDR();
	wdr
	.dbline 40
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 41
;   }
L6:
	.dbline 38
	cpi R16,0
	cpc R16,R17
	brne L5
X0:
	.dbline 43
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
	cbi 0x14,2
	.dbline -2
L4:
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
	.dbline 49
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 52
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 54
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L12
L9:
	.dbline 55
;  {
	.dbline 56
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L13
X1:
	.dbline 57
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x2,7
	xjmp L14
L13:
	.dbline 59
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L14:
	.dbline 61
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 63
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 64
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 65
;  }
L10:
	.dbline 54
	inc R20
L12:
	.dbline 54
	cpi R20,8
	brlo L9
X2:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e read_data _read_data fc
;              i -> R18
;        data_in -> R16
	.even
_read_data::
	.dbline -1
	.dbline 71
; }
; #ifdef ALTERA1_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 74
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 75
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 77
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L19
L16:
	.dbline 78
;  {
	.dbline 79
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 80
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 82
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 84
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L20
X3:
	.dbline 85
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L21
L20:
	.dbline 87
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L21:
	.dbline 88
;  }
L17:
	.dbline 77
	inc R18
L19:
	.dbline 77
	cpi R18,8
	brlo L16
X4:
	.dbline 89
;  return data_in;
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data1 _read_data1 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data1::
	.dbline -1
	.dbline 96
; }
; #endif
; #ifdef ALTERA2_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 99
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 100
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 102
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L26
L23:
	.dbline 103
;  {
	.dbline 104
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 105
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 107
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 109
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x0,4
	rjmp L27
X5:
	.dbline 110
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L28
L27:
	.dbline 112
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L28:
	.dbline 113
;  }
L24:
	.dbline 102
	inc R18
L26:
	.dbline 102
	cpi R18,8
	brlo L23
X6:
	.dbline 114
;  return data_in;
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data2 _read_data2 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data2::
	.dbline -1
	.dbline 121
; }
; #endif
; #ifdef ALTERA3_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 124
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 125
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 127
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L33
L30:
	.dbline 128
;  {
	.dbline 129
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 130
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 132
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 134
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x0,3
	rjmp L34
X7:
	.dbline 135
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L35
L34:
	.dbline 137
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L35:
	.dbline 138
;  }
L31:
	.dbline 127
	inc R18
L33:
	.dbline 127
	cpi R18,8
	brlo L30
X8:
	.dbline 139
;  return data_in;
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20,R21
	.even
_ALTERA_read_write::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 148
; }
; #endif
; #ifdef METADATA_DETECTION
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 149
;  unsigned int index = 0;
	clr R20
	clr R21
	.dbline 150
;  CLI();
	cli
	.dbline 152
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x11,3
	.dbline 153
;  NOP();
	nop
	.dbline 154
;  ALTERA_FSYNCH_LOW;
	cbi 0x11,3
	xjmp L38
L37:
	.dbline 157
;  
;  //while (index < ALTERA_BUFFER){
;  while (index < altera_buffer_constant){
	.dbline 158
;  	   WDR();
	wdr
	.dbline 159
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 160
;  	   index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 161
; 	   }
L38:
	.dbline 157
	lds R2,_altera_buffer_constant
	lds R3,_altera_buffer_constant+1
	cp R20,R2
	cpc R21,R3
	brlo L37
X9:
	.dbline 163
;  
;  NOP();
	nop
	.dbline 164
;  SEI();
	sei
	.dbline -2
L36:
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
	.dbline 263
;  
; }
; #endif
; #ifndef METADATA_DETECTION
; /*****************************************************************/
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
; #ifdef METADATA_DETECTION
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 264
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 267
;  
;  //ALTERA_FSYNCH_LOW;
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 269
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L44
L41:
	.dbline 270
;  {
	.dbline 271
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L45
X10:
	.dbline 272
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x5,5
	xjmp L46
L45:
	.dbline 274
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L46:
	.dbline 276
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 278
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 280
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 282
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x3,6
	rjmp L47
X11:
	.dbline 283
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L48
L47:
	.dbline 285
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L48:
	.dbline 287
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 290
;   
;   
;    }
L42:
	.dbline 269
	inc R22
L44:
	.dbline 269
	cpi R22,8
	brlo L41
X12:
	.dbline 292
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\altera.c
_altera_buffer_constant::
	.blkb 2
	.dbsym e altera_buffer_constant _altera_buffer_constant i
_ALTERA_BUFFER_in::
	.blkb 440
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[440:440]c
_ALTERA_BUFFER_out::
	.blkb 440
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[440:440]c
; }
; #endif
; #ifndef METADATA_DETECTION
; /*****************************************************************/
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
; #endif
