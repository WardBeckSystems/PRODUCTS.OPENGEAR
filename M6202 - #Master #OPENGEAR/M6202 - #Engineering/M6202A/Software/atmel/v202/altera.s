	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
_data_sync_verified::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
	.dbsym e data_sync_verified _data_sync_verified c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 31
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
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; //unsigned int error_checker = 0;
; //unsigned char error0 = 1;
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; 
; unsigned char pALTERA13 = 0x00;
; unsigned char data_sync_verified = NO;
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 33
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x14,2
	xjmp L5
L4:
	.dbline 35
;  
;  while (delay != 0){
	.dbline 36
;   WDR();
	wdr
	.dbline 37
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 38
;   }
L5:
	.dbline 35
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline 40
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
	.dbline 46
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 49
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x2,2
	.dbline 51
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L11
L8:
	.dbline 52
;  {
	.dbline 53
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L12
X1:
	.dbline 54
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x2,7
	xjmp L13
L12:
	.dbline 56
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L13:
	.dbline 58
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 60
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x2,2
	.dbline 61
;   ALTERA_CLOCK_LOW;
	cbi 0x2,2
	.dbline 62
;  }
L9:
	.dbline 51
	inc R20
L11:
	.dbline 51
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
	.dbfunc e read_data _read_data fc
;              i -> R18
;        data_in -> R16
	.even
_read_data::
	.dbline -1
	.dbline 67
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 70
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 71
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 73
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L18
L15:
	.dbline 74
;  {
	.dbline 75
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 76
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 78
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 80
;   
;   if ((DATA_READ) == 0) 
	sbic 0x6,3
	rjmp L19
X3:
	.dbline 81
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L20
L19:
	.dbline 83
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L20:
	.dbline 84
;  }
L16:
	.dbline 73
	inc R18
L18:
	.dbline 73
	cpi R18,8
	brlo L15
X4:
	.dbline 85
;  return data_in;
	.dbline -2
L14:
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
	.dbline 90
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 93
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 94
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 96
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L25
L22:
	.dbline 97
;  {
	.dbline 98
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 99
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 101
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 103
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x6,5
	rjmp L26
X5:
	.dbline 104
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L27
L26:
	.dbline 106
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L27:
	.dbline 107
;  }
L23:
	.dbline 96
	inc R18
L25:
	.dbline 96
	cpi R18,8
	brlo L22
X6:
	.dbline 108
;  return data_in;
	.dbline -2
L21:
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
	.dbline 113
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 116
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 117
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 119
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L32
L29:
	.dbline 120
;  {
	.dbline 121
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 122
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 124
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 126
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x6,4
	rjmp L33
X7:
	.dbline 127
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L34
L33:
	.dbline 129
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L34:
	.dbline 130
;  }
L30:
	.dbline 119
	inc R18
L32:
	.dbline 119
	cpi R18,8
	brlo L29
X8:
	.dbline 131
;  return data_in;
	.dbline -2
L28:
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
	.dbline 139
; }
; /*****************************************************************/
; //*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 140
;  unsigned int index = 0;
	clr R20
	clr R21
	.dbline 141
;  CLI();
	cli
	.dbline 143
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x2,0
	.dbline 144
;  NOP();
	nop
	.dbline 145
;  ALTERA_FSYNCH_LOW;
	cbi 0x2,0
	xjmp L37
L36:
	.dbline 147
;  
;  while (index < ALTERA_BUFFER){
	.dbline 149
;  //while (index < altera_buffer_constant){
;  	   WDR();
	wdr
	.dbline 150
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
	.dbline 151
;  	   index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 152
; 	   }
L37:
	.dbline 147
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brlo L36
X9:
	.dbline 154
;  
;  NOP();
	nop
	.dbline 155
;  SEI();
	sei
	.dbline -2
L35:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r index 20 i
	.dbend
	.dbfunc e ALTERA_read _ALTERA_read fV
	.even
_ALTERA_read::
	st -y,R10
	.dbline -1
	.dbline 182
;  
; }
; /******************************************************************/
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
	.dbline 185
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 186
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 187
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 189
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 190
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 191
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 192
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 193
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 194
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline 199
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 200
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 201
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 203
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA7,R10
	.dbline 204
;  ALTERA8 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA8,R10
	.dbline 205
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 206
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 207
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 208
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline 212
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 213
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 214
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 216
;  
;  ALTERA13 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 217
;  ALTERA14 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA14,R10
	.dbline 218
;  ALTERA15 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA15,R10
	.dbline 219
;  ALTERA16 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA16,R10
	.dbline 220
;  ALTERA17 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA17,R10
	.dbline 221
;  ALTERA18 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA18,R10
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R10,y+
	ret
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
	.dbline 232
; #endif
;  
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 233
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 235
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x2,0
	.dbline 236
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x2,2
	.dbline 238
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L44
L41:
	.dbline 239
;  {
	.dbline 240
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L45
X10:
	.dbline 241
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x2,7
	xjmp L46
L45:
	.dbline 243
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L46:
	.dbline 245
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 247
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x2,2
	.dbline 249
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 251
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x6,3
	rjmp L47
X11:
	.dbline 252
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L48
L47:
	.dbline 254
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L48:
	.dbline 256
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x2,2
	.dbline 259
;   
;   
;    }
L42:
	.dbline 238
	inc R22
L44:
	.dbline 238
	cpi R22,8
	brlo L41
X12:
	.dbline 261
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
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
_ALTERA18::
	.blkb 1
	.dbsym e ALTERA18 _ALTERA18 c
_ALTERA17::
	.blkb 1
	.dbsym e ALTERA17 _ALTERA17 c
_ALTERA16::
	.blkb 1
	.dbsym e ALTERA16 _ALTERA16 c
_ALTERA15::
	.blkb 1
	.dbsym e ALTERA15 _ALTERA15 c
_ALTERA14::
	.blkb 1
	.dbsym e ALTERA14 _ALTERA14 c
_ALTERA13::
	.blkb 1
	.dbsym e ALTERA13 _ALTERA13 c
_ALTERA12::
	.blkb 1
	.dbsym e ALTERA12 _ALTERA12 c
_ALTERA11::
	.blkb 1
	.dbsym e ALTERA11 _ALTERA11 c
_ALTERA10::
	.blkb 1
	.dbsym e ALTERA10 _ALTERA10 c
_ALTERA9::
	.blkb 1
	.dbsym e ALTERA9 _ALTERA9 c
_ALTERA8::
	.blkb 1
	.dbsym e ALTERA8 _ALTERA8 c
_ALTERA7::
	.blkb 1
	.dbsym e ALTERA7 _ALTERA7 c
_ALTERA6::
	.blkb 1
	.dbsym e ALTERA6 _ALTERA6 c
_ALTERA5::
	.blkb 1
	.dbsym e ALTERA5 _ALTERA5 c
_ALTERA4::
	.blkb 1
	.dbsym e ALTERA4 _ALTERA4 c
_ALTERA3::
	.blkb 1
	.dbsym e ALTERA3 _ALTERA3 c
_ALTERA2::
	.blkb 1
	.dbsym e ALTERA2 _ALTERA2 c
_ALTERA1::
	.blkb 1
	.dbsym e ALTERA1 _ALTERA1 c
_ALTERA_BUFFER_in::
	.blkb 6
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[6:6]c
_ALTERA_BUFFER_out::
	.blkb 6
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[6:6]c
; }
; 
