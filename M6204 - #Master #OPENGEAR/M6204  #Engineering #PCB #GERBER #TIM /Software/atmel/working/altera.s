	.module altera.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 26
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "M6204.h"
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
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 28
;  
;  ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
	sbi 0x14,2
	xjmp L5
L4:
	.dbline 30
;  
;  while (delay != 0){
	.dbline 31
;   WDR();
	wdr
	.dbline 32
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 33
;   }
L5:
	.dbline 30
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline 35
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
	.dbline 41
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 44
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x2,2
	.dbline 46
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L11
L8:
	.dbline 47
;  {
	.dbline 48
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L12
X1:
	.dbline 49
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x2,7
	xjmp L13
L12:
	.dbline 51
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L13:
	.dbline 53
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 55
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x2,2
	.dbline 56
;   ALTERA_CLOCK_LOW;
	cbi 0x2,2
	.dbline 57
;  }
L9:
	.dbline 46
	inc R20
L11:
	.dbline 46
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
	.dbline 62
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 65
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 66
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 68
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L18
L15:
	.dbline 69
;  {
	.dbline 70
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 71
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 73
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 75
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L19
X3:
	.dbline 76
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L20
L19:
	.dbline 78
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L20:
	.dbline 79
;  }
L16:
	.dbline 68
	inc R18
L18:
	.dbline 68
	cpi R18,8
	brlo L15
X4:
	.dbline 80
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
	.dbline 85
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 88
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 89
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 91
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L25
L22:
	.dbline 92
;  {
	.dbline 93
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 94
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 96
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 98
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x0,4
	rjmp L26
X5:
	.dbline 99
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L27
L26:
	.dbline 101
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L27:
	.dbline 102
;  }
L23:
	.dbline 91
	inc R18
L25:
	.dbline 91
	cpi R18,8
	brlo L22
X6:
	.dbline 103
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
	.dbline 108
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 111
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x2,2
	.dbline 112
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 114
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L32
L29:
	.dbline 115
;  {
	.dbline 116
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x2,2
	.dbline 117
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x2,2
	.dbline 119
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 121
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x0,3
	rjmp L33
X7:
	.dbline 122
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L34
L33:
	.dbline 124
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L34:
	.dbline 125
;  }
L30:
	.dbline 114
	inc R18
L32:
	.dbline 114
	cpi R18,8
	brlo L29
X8:
	.dbline 126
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
	.dbline -1
	.dbline 133
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 134
;  unsigned char index = 0;
	clr R20
	xjmp L37
L36:
	.dbline 141
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
	.dbline 142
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
	.dbline 143
;  	   index++;
	inc R20
	.dbline 144
; 	   }
L37:
	.dbline 141
	cpi R20,80
	brlo L36
X9:
	.dbline 146
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x2,0
	.dbline -2
L35:
	.dbline 0 ; func end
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
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 156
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
	.dbline 157
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 159
;  
;  ALTERA_FSYNCH_LOW;
	cbi 0x2,0
	.dbline 160
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x2,2
	.dbline 162
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L43
L40:
	.dbline 163
;  {
	.dbline 164
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L44
X10:
	.dbline 165
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x2,7
	xjmp L45
L44:
	.dbline 167
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x2,7
L45:
	.dbline 169
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 171
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x2,2
	.dbline 173
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 175
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x0,5
	rjmp L46
X11:
	.dbline 176
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L47
L46:
	.dbline 178
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L47:
	.dbline 180
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x2,2
	.dbline 183
;   
;   
;    }
L41:
	.dbline 162
	inc R22
L43:
	.dbline 162
	cpi R22,8
	brlo L40
X12:
	.dbline 185
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\altera.c
_ALTERA_BUFFER_in::
	.blkb 80
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[80:80]c
_ALTERA_BUFFER_out::
	.blkb 80
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[80:80]c
; }
; 
