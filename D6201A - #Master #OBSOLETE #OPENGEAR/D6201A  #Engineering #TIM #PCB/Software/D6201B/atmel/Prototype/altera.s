	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 24
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "D6201A.h"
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
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 26
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x8,0
	xjmp L5
L4:
	.dbline 28
;  
;  while (delay != 0){
	.dbline 29
;   WDR();
	wdr
	.dbline 30
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 31
;   }
L5:
	.dbline 28
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline 33
;  
;   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
	cbi 0x8,0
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
	st -y,R21
	.dbline -1
	.dbline 38
; }
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 41
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,7
	.dbline 43
;  
;  for (i=0;i<8;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L11
L8:
	.dbline 44
;  {
	.dbline 45
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L12
X1:
	.dbline 46
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L13
L12:
	.dbline 48
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L13:
	.dbline 50
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 52
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,7
	.dbline 53
;   ALTERA_CLOCK_LOW;
	cbi 0x5,7
	.dbline 54
;  }
L9:
	.dbline 43
	inc R20
L11:
	.dbline 43
	cpi R20,8
	brlo L8
X2:
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R21,y+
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
	.dbline 59
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 62
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 63
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 65
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L18
L15:
	.dbline 66
;  {
	.dbline 67
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 68
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 70
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 72
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L19
X3:
	.dbline 73
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L20
L19:
	.dbline 75
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L20:
	.dbline 76
;  }
L16:
	.dbline 65
	inc R18
L18:
	.dbline 65
	cpi R18,8
	brlo L15
X4:
	.dbline 77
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
	.dbline 82
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 85
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 86
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 88
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L25
L22:
	.dbline 89
;  {
	.dbline 90
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 91
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 93
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 95
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x6,4
	rjmp L26
X5:
	.dbline 96
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L27
L26:
	.dbline 98
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L27:
	.dbline 99
;  }
L23:
	.dbline 88
	inc R18
L25:
	.dbline 88
	cpi R18,8
	brlo L22
X6:
	.dbline 100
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
	.dbline 105
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 108
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 109
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 111
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L32
L29:
	.dbline 112
;  {
	.dbline 113
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 114
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 116
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 118
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x6,3
	rjmp L33
X7:
	.dbline 119
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L34
L33:
	.dbline 121
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L34:
	.dbline 122
;  }
L30:
	.dbline 111
	inc R18
L32:
	.dbline 111
	cpi R18,8
	brlo L29
X8:
	.dbline 123
;  return data_in;
	.dbline -2
L28:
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
	st -y,R21
	.dbline -1
	.dbline 131
; }
; 
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 132
;  unsigned char index = 0;
	clr R20
	xjmp L37
L36:
	.dbline 139
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
	.dbline 140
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
	.dbline 141
;  	   index++;
	inc R20
	.dbline 142
; 	   }
L37:
	.dbline 139
	cpi R20,80
	brlo L36
X9:
	.dbline 144
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x2,0
	.dbline -2
L35:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	xcall push_xgsetF000
	.dbline -1
	.dbline 154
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
	.dbline 155
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 157
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x2,0
	.dbline 158
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,7
	.dbline 160
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L43
L40:
	.dbline 161
;  {
	.dbline 162
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L44
X10:
	.dbline 163
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x2,7
	xjmp L45
L44:
	.dbline 165
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L45:
	.dbline 167
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 169
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,7
	.dbline 171
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 173
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x0,5
	rjmp L46
X11:
	.dbline 174
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L47
L46:
	.dbline 176
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L47:
	.dbline 178
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x5,7
	.dbline 181
;   
;   
;    }
L41:
	.dbline 160
	inc R22
L43:
	.dbline 160
	cpi R22,8
	brlo L40
X12:
	.dbline 183
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L39:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\altera.c
_ALTERA_BUFFER_in::
	.blkb 80
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[80:80]c
_ALTERA_BUFFER_out::
	.blkb 80
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[80:80]c
; }
