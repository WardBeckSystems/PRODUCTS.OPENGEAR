	.module altera.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\altera.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\altera.c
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
; //void write_data(unsigned char data_out);
; void ALTERA_RESET(unsigned int delay);
; void ALTERA_read_write(void);
; unsigned char ALTERA_read_write_data(unsigned char data_out);
; unsigned char write_data(unsigned char data_out);
; 
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; //unsigned int error_checker = 0;
; //unsigned char error0 = 1;
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; 
; unsigned char pALTERA13 = 0x00;
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 33
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x8,0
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
	.dbline 47
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; //void write_data(unsigned char data_out)
; unsigned char write_data(unsigned char data_out)
; {
	.dbline 48
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 50
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 52
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R22
	xjmp L11
L8:
	.dbline 53
;  {
	.dbline 54
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L12
X1:
	.dbline 55
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L13
L12:
	.dbline 57
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L13:
	.dbline 59
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 62
; 
;   //data_in = data_in << 1;	 	  // left shift 1 place
;   data_in = data_in >> 1;	 	  // right shift 1 place
	lsr R20
	.dbline 64
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x12,1
	rjmp L14
X2:
	.dbline 65
;   	 data_in |= BIT7;  	 		  // received 1 for data
	ori R20,128
	xjmp L15
L14:
	.dbline 68
; 	 //data_in |= BIT0;  	 		  // received 1 for data
;   else
;   	 data_in &= ~BIT7;			  // received 0 for data
	andi R20,127
L15:
	.dbline 71
; 	 //data_in &= ~BIT0;			  // received 0 for data
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 72
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 73
;  }
L9:
	.dbline 52
	inc R22
L11:
	.dbline 52
	cpi R22,8
	brlo L8
X3:
	.dbline 74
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
	.dbfunc e write_data_read_firmware _write_data_read_firmware fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_write_data_read_firmware::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 80
; }
; /*****************************************************************/
; // call this routine to write data  
; //void write_data(unsigned char data_out)
; unsigned char write_data_read_firmware(unsigned char data_out)
; {
	.dbline 81
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 83
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 85
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R22
	xjmp L20
L17:
	.dbline 86
;  {
	.dbline 87
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L21
X4:
	.dbline 88
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L22
L21:
	.dbline 90
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L22:
	.dbline 92
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 94
; 
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 97
;   //data_in = data_in >> 1;	 	  // right shift 1 place
;   
;   if ((ALTERA_DATA_READ1) != 0)
	sbis 0x12,2
	rjmp L23
X5:
	.dbline 99
;   	 //data_in |= BIT7;  	 		  // received 1 for data
; 	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L24
L23:
	.dbline 102
;   else
;   	 //data_in &= ~BIT7;			  // received 0 for data
; 	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L24:
	.dbline 104
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 105
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 106
;  }
L18:
	.dbline 85
	inc R22
L20:
	.dbline 85
	cpi R22,8
	brlo L17
X6:
	.dbline 107
;  return data_in;
	mov R16,R20
	.dbline -2
L16:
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
	.dbline 112
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 115
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 116
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 118
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L29
L26:
	.dbline 119
;  {
	.dbline 120
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 121
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 123
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 125
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L30
X7:
	.dbline 126
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L31
L30:
	.dbline 128
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L31:
	.dbline 129
;  }
L27:
	.dbline 118
	inc R18
L29:
	.dbline 118
	cpi R18,8
	brlo L26
X8:
	.dbline 130
;  return data_in;
	.dbline -2
L25:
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
	.dbline 135
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 138
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 139
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 141
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L36
L33:
	.dbline 142
;  {
	.dbline 143
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 144
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 146
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 148
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x0,4
	rjmp L37
X9:
	.dbline 149
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L38
L37:
	.dbline 151
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L38:
	.dbline 152
;  }
L34:
	.dbline 141
	inc R18
L36:
	.dbline 141
	cpi R18,8
	brlo L33
X10:
	.dbline 153
;  return data_in;
	.dbline -2
L32:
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
	.dbline 158
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 161
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,4
	.dbline 162
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 164
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L43
L40:
	.dbline 165
;  {
	.dbline 166
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,4
	.dbline 167
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,4
	.dbline 169
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 171
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x0,3
	rjmp L44
X11:
	.dbline 172
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L45
L44:
	.dbline 174
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L45:
	.dbline 175
;  }
L41:
	.dbline 164
	inc R18
L43:
	.dbline 164
	cpi R18,8
	brlo L40
X12:
	.dbline 176
;  return data_in;
	.dbline -2
L39:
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
	.dbline 183
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 184
;  unsigned char index = 0;
	clr R20
	xjmp L48
L47:
	.dbline 191
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
	.dbline 192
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
	.dbline 193
;  	   index++;
	inc R20
	.dbline 194
; 	   }
L48:
	.dbline 191
	cpi R20,2
	brlo L47
X13:
	.dbline 196
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x14,0
	.dbline -2
L46:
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
	.dbline 223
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
	.dbline 226
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 227
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 228
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 230
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 231
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 232
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 233
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 234
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 235
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline -2
L50:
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
	.dbline 273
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
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 274
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 276
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x14,0
	.dbline 277
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,4
	.dbline 279
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L55
L52:
	.dbline 280
;  {
	.dbline 281
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L56
X14:
	.dbline 282
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x14,2
	xjmp L57
L56:
	.dbline 284
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x14,2
L57:
	.dbline 286
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 288
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 290
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 292
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x12,1
	rjmp L58
X15:
	.dbline 293
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L59
L58:
	.dbline 295
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L59:
	.dbline 297
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 300
;   
;   
;    }
L53:
	.dbline 279
	inc R22
L55:
	.dbline 279
	cpi R22,8
	brlo L52
X16:
	.dbline 302
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L51:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\altera.c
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
	.blkb 2
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[2:2]c
_ALTERA_BUFFER_out::
	.blkb 2
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[2:2]c
; }
; 
