	.module altera.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
_data_sync_verified::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
	.dbsym e data_sync_verified _data_sync_verified c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 29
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
	.dbline 31
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x14,2
	xjmp L7
L6:
	.dbline 33
;  
;  while (delay != 0){
	.dbline 34
;   WDR();
	wdr
	.dbline 35
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 36
;   }
L7:
	.dbline 33
	cpi R16,0
	cpc R16,R17
	brne L6
X0:
	.dbline 38
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
	cbi 0x14,2
	.dbline -2
L5:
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
	.dbline 44
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 47
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 49
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L13
L10:
	.dbline 50
;  {
	.dbline 51
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L14
X1:
	.dbline 52
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x2,7
	xjmp L15
L14:
	.dbline 54
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L15:
	.dbline 56
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 58
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 59
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 60
;  }
L11:
	.dbline 49
	inc R20
L13:
	.dbline 49
	cpi R20,8
	brlo L10
X2:
	.dbline -2
L9:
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
	.dbline 66
; }
; #ifdef ALTERA1_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 69
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 70
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 72
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L20
L17:
	.dbline 73
;  {
	.dbline 74
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 75
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 77
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 79
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L21
X3:
	.dbline 80
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L22
L21:
	.dbline 82
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L22:
	.dbline 83
;  }
L18:
	.dbline 72
	inc R18
L20:
	.dbline 72
	cpi R18,8
	brlo L17
X4:
	.dbline 84
;  return data_in;
	.dbline -2
L16:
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
	.dbline 91
; }
; #endif
; #ifdef ALTERA2_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 94
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 95
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 97
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L27
L24:
	.dbline 98
;  {
	.dbline 99
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 100
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 102
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 104
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x0,4
	rjmp L28
X5:
	.dbline 105
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L29
L28:
	.dbline 107
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L29:
	.dbline 108
;  }
L25:
	.dbline 97
	inc R18
L27:
	.dbline 97
	cpi R18,8
	brlo L24
X6:
	.dbline 109
;  return data_in;
	.dbline -2
L23:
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
	.dbline 116
; }
; #endif
; #ifdef ALTERA3_read
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 119
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 120
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 122
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L34
L31:
	.dbline 123
;  {
	.dbline 124
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 125
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 127
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 129
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x0,3
	rjmp L35
X7:
	.dbline 130
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L36
L35:
	.dbline 132
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L36:
	.dbline 133
;  }
L32:
	.dbline 122
	inc R18
L34:
	.dbline 122
	cpi R18,8
	brlo L31
X8:
	.dbline 134
;  return data_in;
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	st -y,R20
	.dbline -1
	.dbline 142
; }
; #endif
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 143
;  unsigned char index = 0;
	clr R20
	xjmp L39
L38:
	.dbline 145
;  
;  while (index < ALTERA_BUFFER){
	.dbline 146
;  	   WDR();
	wdr
	.dbline 147
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 148
;  	   index++;
	inc R20
	.dbline 149
; 	   }
L39:
	.dbline 145
	cpi R20,84
	brlo L38
X9:
	.dbline 151
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x11,3
	.dbline -2
L37:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read _ALTERA_read fV
	.even
_ALTERA_read::
	st -y,R10
	.dbline -1
	.dbline 178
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
	.dbline 181
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 182
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 183
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 185
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 186
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 187
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 188
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 189
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 190
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline 195
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 196
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 197
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 199
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA7,R10
	.dbline 200
;  ALTERA8 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA8,R10
	.dbline 201
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 202
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 203
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 204
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline 208
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 209
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 210
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 212
;  
;  ALTERA13 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 213
;  ALTERA14 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA14,R10
	.dbline 214
;  ALTERA15 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA15,R10
	.dbline 215
;  ALTERA16 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA16,R10
	.dbline 216
;  ALTERA17 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA17,R10
	.dbline 217
;  ALTERA18 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA18,R10
	.dbline -2
L41:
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
	.dbline 228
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
	.dbline 229
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 231
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x11,3
	.dbline 232
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 234
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L46
L43:
	.dbline 235
;  {
	.dbline 236
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L47
X10:
	.dbline 237
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x5,5
	xjmp L48
L47:
	.dbline 239
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L48:
	.dbline 241
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 243
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 245
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 247
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x3,6
	rjmp L49
X11:
	.dbline 248
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L50
L49:
	.dbline 250
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L50:
	.dbline 252
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 255
;   
;   
;    }
L44:
	.dbline 234
	inc R22
L46:
	.dbline 234
	cpi R22,8
	brlo L43
X12:
	.dbline 257
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L42:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\altera.c
_ALTERA_BUFFER_in::
	.blkb 84
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[84:84]c
_ALTERA_BUFFER_out::
	.blkb 84
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[84:84]c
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
; }
