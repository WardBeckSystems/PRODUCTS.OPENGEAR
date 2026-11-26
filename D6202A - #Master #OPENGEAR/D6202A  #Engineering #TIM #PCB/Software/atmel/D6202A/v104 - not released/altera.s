	.module altera.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\altera.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 20
; #include "common.h"
; 
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; unsigned char write_data(unsigned char data_out);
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
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 22
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x8,0
	xjmp L5
L4:
	.dbline 24
;  
;  while (delay != 0){
	.dbline 25
;   WDR();
	wdr
	.dbline 26
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 27
;   }
L5:
	.dbline 24
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline 29
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
	cbi 0x8,0
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e write_data _write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 35
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; unsigned char write_data(unsigned char data_out)
; {
	.dbline 38
;  unsigned char i, data_in;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 40
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R22
	xjmp L11
L8:
	.dbline 41
;  {
	.dbline 42
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 44
;   
;   if ((DATA_READ) == 0) 
	sbic 0x3,7
	rjmp L12
X1:
	.dbline 45
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L13
L12:
	.dbline 47
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L13:
	.dbline 50
; 	
;   
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L14
X2:
	.dbline 51
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L15
L14:
	.dbline 53
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L15:
	.dbline 55
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 57
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 58
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 59
;  }
L9:
	.dbline 40
	inc R22
L11:
	.dbline 40
	cpi R22,8
	brlo L8
X3:
	.dbline 61
;  
;  return data_in;
	mov R16,R20
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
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
	.dbline 75
;   
;    ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 76
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 78
; 
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 80
;   
;   if ((DATA_READ) == 0) 
	sbic 0x3,7
	rjmp L21
X4:
	.dbline 81
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L22
L21:
	.dbline 83
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L22:
	.dbline 86
; 	 
;   
;  }
L18:
	.dbline 72
	inc R18
L20:
	.dbline 72
	cpi R18,8
	brlo L17
X5:
	.dbline 87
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
	.dbline 92
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 95
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 96
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 98
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L27
L24:
	.dbline 99
;  {
	.dbline 100
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 101
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 103
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 105
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x0,4
	rjmp L28
X6:
	.dbline 106
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L29
L28:
	.dbline 108
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L29:
	.dbline 109
;  }
L25:
	.dbline 98
	inc R18
L27:
	.dbline 98
	cpi R18,8
	brlo L24
X7:
	.dbline 110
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
	.dbline 115
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 118
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 119
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 121
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L34
L31:
	.dbline 122
;  {
	.dbline 123
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 124
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 126
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 128
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x0,3
	rjmp L35
X8:
	.dbline 129
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L36
L35:
	.dbline 131
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L36:
	.dbline 132
;  }
L32:
	.dbline 121
	inc R18
L34:
	.dbline 121
	cpi R18,8
	brlo L31
X9:
	.dbline 133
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
	.dbline 140
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 141
;  unsigned char index = 0;
	clr R20
	xjmp L39
L38:
	.dbline 148
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
	.dbline 149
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
	.dbline 150
;  	   index++;
	inc R20
	.dbline 151
; 	   }
L39:
	.dbline 148
	cpi R20,24
	brlo L38
X10:
	.dbline 153
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x14,0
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
	.dbline 180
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
	.dbline 183
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 184
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 185
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 187
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 188
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 189
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 190
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 191
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 192
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline 197
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 198
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 199
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 201
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA7,R10
	.dbline 202
;  ALTERA8 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA8,R10
	.dbline 203
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 204
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 205
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 206
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline 210
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 211
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 212
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 214
;  
;  ALTERA13 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 215
;  ALTERA14 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA14,R10
	.dbline 216
;  ALTERA15 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA15,R10
	.dbline 217
;  ALTERA16 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA16,R10
	.dbline 218
;  ALTERA17 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA17,R10
	.dbline 219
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
	.dbline 230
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
	.dbline 231
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 233
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x14,0
	.dbline 234
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 236
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L46
L43:
	.dbline 237
;  {
	.dbline 238
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L47
X11:
	.dbline 239
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x14,2
	xjmp L48
L47:
	.dbline 241
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x14,2
L48:
	.dbline 243
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 245
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 247
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 249
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x12,1
	rjmp L49
X12:
	.dbline 250
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L50
L49:
	.dbline 252
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L50:
	.dbline 254
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 257
;   
;   
;    }
L44:
	.dbline 236
	inc R22
L46:
	.dbline 236
	cpi R22,8
	brlo L43
X13:
	.dbline 259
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\altera.c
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
	.blkb 24
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[24:24]c
_ALTERA_BUFFER_out::
	.blkb 24
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[24:24]c
; }
; 
