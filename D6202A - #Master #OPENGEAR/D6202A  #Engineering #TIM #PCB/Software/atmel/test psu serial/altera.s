	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\altera.c
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 19
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "D6201A.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; 
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; void write_data(unsigned char data_out);
; 
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 22
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,7
	.dbline 24
;  
;  for (i=0;i<8;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L7
L4:
	.dbline 25
;  {
	.dbline 26
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L8
X0:
	.dbline 27
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L9
L8:
	.dbline 29
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L9:
	.dbline 31
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 33
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,7
	.dbline 34
;   ALTERA_CLOCK_LOW;
	cbi 0x5,7
	.dbline 35
;  }
L5:
	.dbline 24
	inc R20
L7:
	.dbline 24
	cpi R20,8
	brlo L4
X1:
	.dbline -2
L3:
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
	.dbline 40
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 43
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 44
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 46
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L14
L11:
	.dbline 47
;  {
	.dbline 48
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 49
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 51
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 53
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L15
X2:
	.dbline 54
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L16
L15:
	.dbline 56
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L16:
	.dbline 57
;  }
L12:
	.dbline 46
	inc R18
L14:
	.dbline 46
	cpi R18,8
	brlo L11
X3:
	.dbline 58
;  return data_in;
	.dbline -2
L10:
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
	.dbline 63
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 66
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 67
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 69
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L21
L18:
	.dbline 70
;  {
	.dbline 71
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 72
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 74
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 76
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x6,4
	rjmp L22
X4:
	.dbline 77
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L23
L22:
	.dbline 79
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L23:
	.dbline 80
;  }
L19:
	.dbline 69
	inc R18
L21:
	.dbline 69
	cpi R18,8
	brlo L18
X5:
	.dbline 81
;  return data_in;
	.dbline -2
L17:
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
	.dbline 86
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 89
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 90
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 92
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L28
L25:
	.dbline 93
;  {
	.dbline 94
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 95
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 97
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 99
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x6,3
	rjmp L29
X6:
	.dbline 100
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L30
L29:
	.dbline 102
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L30:
	.dbline 103
;  }
L26:
	.dbline 92
	inc R18
L28:
	.dbline 92
	cpi R18,8
	brlo L25
X7:
	.dbline 104
;  return data_in;
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
; }
; 
