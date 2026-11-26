	.module AK4396.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
_AK4396_left_ch_attenuation::
	.blkb 1
	.area idata
	.byte 127
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
	.dbsym e AK4396_left_ch_attenuation _AK4396_left_ch_attenuation c
_AK4396_right_ch_attenuation::
	.blkb 1
	.area idata
	.byte 127
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
	.dbsym e AK4396_right_ch_attenuation _AK4396_right_ch_attenuation c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
	.dbfunc e AK4396_RESET _AK4396_RESET fV
;           time -> R10,R11
	.even
_AK4396_RESET::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 20
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "AK4396.h"
; 
; unsigned char AK4396_left_ch_attenuation = 127;
; unsigned char AK4396_right_ch_attenuation = 127;
; 
; void init_AK4396(void);
; void AK4396_write(unsigned char address, unsigned char data);
; void AK4396_write_data(unsigned char data_out);
; void REFRESH_AK4396(void);
; void AK4396_RESET(unsigned int time);
; unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels);
; 
; /****************************************************/
; //  AK4396 SUBROUTINES
; /****************************************************/
; void AK4396_RESET(unsigned int time)
; {
	.dbline 21
;  AK4396_RS_LOW;		  	  // reset the AK4396
	cbi 0x5,0
	.dbline 22
;  wait(time);
	movw R16,R10
	xcall _wait
	.dbline 23
;  AK4396_RS_HIGH;		  // take AK4396 out of reset
	sbi 0x5,0
	.dbline 24
;  wait(time);
	movw R16,R10
	xcall _wait
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r time 10 i
	.dbend
	.dbfunc e REFRESH_AK4396 _REFRESH_AK4396 fV
	.even
_REFRESH_AK4396::
	.dbline -1
	.dbline 28
; }
; /***************************************************/
; void REFRESH_AK4396(void)
; {
	.dbline 29
;  AK4396_left_ch_attenuation = AK4396_attenuation_table(0);
	clr R16
	xcall _AK4396_attenuation_table
	sts _AK4396_left_ch_attenuation,R16
	.dbline 30
;  AK4396_right_ch_attenuation = AK4396_attenuation_table(0);
	clr R16
	xcall _AK4396_attenuation_table
	sts _AK4396_right_ch_attenuation,R16
	.dbline 32
;   
;  AK4396_write(0x00,0x07); // send to address 0
	ldi R18,7
	clr R16
	xcall _AK4396_write
	.dbline 33
;  AK4396_write(0x01,0x1A); // send to address 1
	ldi R18,26
	ldi R16,1
	xcall _AK4396_write
	.dbline 34
;  AK4396_write(0x02,0x00); // send to address 2
	clr R18
	ldi R16,2
	xcall _AK4396_write
	.dbline 35
;  AK4396_write(0x03,AK4396_left_ch_attenuation); // send to address 3
	lds R18,_AK4396_left_ch_attenuation
	ldi R16,3
	xcall _AK4396_write
	.dbline 36
;  AK4396_write(0x04,AK4396_right_ch_attenuation); // send to address 4
	lds R18,_AK4396_right_ch_attenuation
	ldi R16,4
	xcall _AK4396_write
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AK4396_write _AK4396_write fV
;         header -> R20
;           data -> R10
;        address -> R22
	.even
_AK4396_write::
	xcall push_xgsetF00C
	mov R10,R18
	mov R22,R16
	.dbline -1
	.dbline 41
; }
; /******************************************************/
; // call this routine to write to the audio reciever
; void AK4396_write(unsigned char address, unsigned char data)
; {
	.dbline 42
;  unsigned char header = 0;
	.dbline 44
;  
;  AK4396_CS_LOW;		  			//CS LOW
	cbi 0x5,3
	.dbline 47
;  
;  // this (CAD0)(CAD1)(1)A4 A3A2A1A0 to write data
;  header = (CAD1 << 7) | (CAD0 << 6) | (BIT5) | address;	
	mov R20,R22
	ori R20,32
	.dbline 49
;  
;  AK4396_write_data(header);
	mov R16,R20
	xcall _AK4396_write_data
	.dbline 50
;  AK4396_write_data(data);
	mov R16,R10
	xcall _AK4396_write_data
	.dbline 52
;  
;  AK4396_CS_HIGH;				// CS HIGH
	sbi 0x5,3
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e AK4396_write_data _AK4396_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_AK4396_write_data::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 57
; }
; /*****************************************************************/
; // call this routine to write data  lsb first
; void AK4396_write_data(unsigned char data_out)
; {
	.dbline 60
;  unsigned char i;
;  
;  AK4396_CLK_LOW;		  		// HAVE CLOCK LOW
	cbi 0x5,2
	.dbline 62
;  
;  for (i=0;i<BIT_COUNTER;i++){
	clr R20
	xjmp L8
L5:
	.dbline 62
	.dbline 64
;   
;   if ((data_out & BIT7) == 0) 
	sbrc R16,7
	rjmp L9
X0:
	.dbline 65
; 	 AK4396_DATA_LOW;		   	// SEND 0 FOR DATA
	cbi 0x5,1
	xjmp L10
L9:
	.dbline 67
;   else
; 	 AK4396_DATA_HIGH;		   	// SEND 1 FOR DATA
	sbi 0x5,1
L10:
	.dbline 69
;   
;   data_out = data_out << 1;	 	// left shift 1 place
	lsl R16
	.dbline 71
; 
;   AK4396_CLK_HIGH;				// CLOCK HIGH
	sbi 0x5,2
	.dbline 72
;   AK4396_CLK_LOW;		    	// CLOCK LOW
	cbi 0x5,2
	.dbline 73
;   }
L6:
	.dbline 62
	inc R20
L8:
	.dbline 62
	cpi R20,8
	brlo L5
X1:
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e AK4396_attenuation_table _AK4396_attenuation_table fc
;         result -> R20
; raw_data_decibels -> R16
	.even
_AK4396_attenuation_table::
	xcall push_xgsetF000
	.dbline -1
	.dbline 77
; }
; /*****************************************************************/
; unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels)
; {
	.dbline 78
;  unsigned char result = 0;
	clr R20
	.dbline 80
;  
;  switch(raw_data_decibels){
	mov R22,R16
	clr R23
	cpi R22,10
	ldi R30,0
	cpc R23,R30
	breq L19
X2:
	ldi R24,10
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L22
X3:
L21:
	cpi R22,0
	cpc R22,R23
	breq L15
X4:
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	breq L16
X5:
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	breq L17
X6:
	cpi R22,6
	ldi R30,0
	cpc R23,R30
	breq L18
X7:
	xjmp L12
L22:
	cpi R22,20
	ldi R30,0
	cpc R23,R30
	breq L20
X8:
	xjmp L12
L15:
	.dbline 82
;   case 0:
;   	   result = 255;
	ldi R20,255
	.dbline 83
; 	   break;
	xjmp L13
L16:
	.dbline 85
;   case 3:
;   	   result = 180;
	ldi R20,180
	.dbline 86
; 	   break;
	xjmp L13
L17:
	.dbline 88
;   case 4:
;   	   result = 160;
	ldi R20,160
	.dbline 89
; 	   break;
	xjmp L13
L18:
	.dbline 91
;   case 6:
;   	   result = 127;
	ldi R20,127
	.dbline 92
; 	   break;
	xjmp L13
L19:
	.dbline 94
;   case 10:
;   	   result = 80;
	ldi R20,80
	.dbline 95
; 	   break;
	xjmp L13
L20:
	.dbline 97
;   case 20:
;   	   result = 25;
	ldi R20,25
	.dbline 98
; 	   break;
	xjmp L13
L12:
	.dbline 100
;   default:	 //off
;   	   result = 0;
	clr R20
	.dbline 101
; 	   }
L13:
	.dbline 103
; 
;   return result;
	mov R16,R20
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r result 20 c
	.dbsym r raw_data_decibels 16 c
	.dbend
; }
; 
; 	   
; 	   
