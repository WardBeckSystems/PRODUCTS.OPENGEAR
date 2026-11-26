	.module gennum.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 83
; #include "common.h"
; #include "gennum.h"
; #include "altera.h"
; 
; //unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;
; unsigned int gs1531_video_standard;
; unsigned char gs1559_video_standard;
; unsigned char gs1559_interlace_progressive;
; unsigned char gs1559_locked;
; unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;
; unsigned char lock31;
; 
; void READ_GS1560_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void READ_GS1559_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void GS1531_WRITE(unsigned int address, unsigned int data);
; void GS1559_WRITE(unsigned int address, unsigned int data);
; unsigned char GS1559_READ(unsigned int address);
; unsigned char GS1531_READ(unsigned int address);
; void GS1531_READ_REGISTER(void);
; void GS1559_READ_REGISTER(void);
; void GS1559_WRITE_REGISTER(void);
; 
; #ifdef GS1560
; /******************************************************************/
; void READ_GS1560_STATUS(void)
; {
;  rc_byp = RC_BYP_mask & PINE;		
;  lock60 = lock60_mask & PIND;		
;  smpte =  SMPTE_mask & PING;		
;  sd_hd =  SD_HD_mask & PIND;		
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
;  if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	ERROR_LED_OFF;
; 	CD = 1;
; 	SD_LED_ON;
; 	if (sd_hd != 0){
; 	 	HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
; 		}
; 	else{
; 	 	HD_LED_ON;
; 		sdi_format = HD_FORMAT;
; 		}
; 	}	 	  	 	   	  	  
;  else{
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	ERROR_LED_ON;
; 	SD_LED_OFF;
; 	HD_LED_OFF;
; 	CD = 0;
; 	sdi_format = NO_LOCK;
; 	}	 
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
; 	PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	PORTG &= ~BIT20_10_mask;		//10 bit mode
; 	}
;  else{
; 	PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	}	
; }
; /******************************************************************/
; #endif
; 
; #ifdef GS1559
; /******************************************************************/
; void READ_GS1559_STATUS(void)
; {
	.dbline 84
;  rc_byp = (ALTERA_BUFFER_in[0] & BIT3) >> 3;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _rc_byp,R24
	.dbline 85
;  lock59 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock59,R24
	.dbline 86
;  smpte =  (ALTERA_BUFFER_in[0] & BIT2) >> 2;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,4
	lsr R24
	lsr R24
	sts _smpte,R24
	.dbline 87
;  sd_hd =  (ALTERA_BUFFER_in[0] & BIT7) >> 7;	
	lds R24,_ALTERA_BUFFER_in
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _sd_hd,R24
	.dbline 88
;  dvb_asi = (ALTERA_BUFFER_in[0] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _dvb_asi,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 92
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 93
;  if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
	lds R2,_rc_byp
	tst R2
	breq L5
X0:
	lds R2,_lock59
	tst R2
	breq L5
X1:
	lds R2,_smpte
	tst R2
	breq L5
X2:
	.dbline 93
	.dbline 100
;  //if (lock59 != NO_LOCK){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	//CD = 1;
; 	//SD_LED_ON;
; 	if (sd_hd != 0){
	lds R2,_sd_hd
	tst R2
	breq L7
X3:
	.dbline 100
	.dbline 102
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	ldi R24,1
	sts _sdi_format,R24
	.dbline 103
; 		}
	xjmp L6
L7:
	.dbline 104
; 	else{
	.dbline 106
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 107
; 		}
	.dbline 108
; 	}	 	  	 	   	  	  
	xjmp L6
L5:
	.dbline 109
;  else{
	.dbline 116
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	//CD = 0;
; 	sdi_format = NO_LOCK;
	clr R2
	sts _sdi_format,R2
	.dbline 117
; 	}	 
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 121
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
	.dbline 123
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	lds R2,_sd_hd
	tst R2
	breq L10
X4:
	.dbline 123
	.dbline 126
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 127
; 	}
	xjmp L11
L10:
	.dbline 128
;  else{
	.dbline 131
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
	nop
	.dbline 132
; 	}	
L11:
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1559_WRITE _GS1559_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1559_WRITE::
	st -y,R20
	.dbline -1
	.dbline 136
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 139
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 141
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L16
L13:
	.dbline 141
	.dbline 142
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L17
X5:
	.dbline 143
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L18
L17:
	.dbline 145
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L18:
	.dbline 147
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 149
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 150
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 151
;  	 }
L14:
	.dbline 141
	inc R20
L16:
	.dbline 141
	cpi R20,16
	brlo L13
X6:
	.dbline 153
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L22
L19:
	.dbline 153
	.dbline 154
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L23
X7:
	.dbline 155
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L24
L23:
	.dbline 157
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L24:
	.dbline 159
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 161
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 162
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 163
;  	 }
L20:
	.dbline 153
	inc R20
L22:
	.dbline 153
	cpi R20,16
	brlo L19
X8:
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ _GS1559_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1559_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 167
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 170
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 172
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 174
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 176
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L29
L26:
	.dbline 176
	.dbline 177
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L30
X9:
	.dbline 178
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L31
L30:
	.dbline 180
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L31:
	.dbline 182
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 184
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 185
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 186
;  	 }
L27:
	.dbline 176
	inc R22
L29:
	.dbline 176
	cpi R22,16
	brlo L26
X10:
	.dbline 188
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L35
L32:
	.dbline 188
	.dbline 189
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 191
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 193
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	sbic 0x6,6
	rjmp L36
X11:
	.dbline 194
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L37
L36:
	.dbline 196
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L37:
	.dbline 198
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 200
;   
; 	 }
L33:
	.dbline 188
	inc R22
L35:
	.dbline 188
	cpi R22,16
	brlo L32
X12:
	.dbline 202
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ_REGISTER _GS1559_READ_REGISTER fV
;           temp -> R20,R21
	.even
_GS1559_READ_REGISTER::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 206
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 209
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 211
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 213
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline 227
;  
; /* GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000C);
;  
;  GS1559_CS_HIGH;
; 
;  GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000D);
;  
;  GS1559_CS_HIGH;
; */
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 229
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 230
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 231
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 232
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 234
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L38:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r temp 20 i
	.dbend
	.dbfunc e GS1559_WRITE_REGISTER _GS1559_WRITE_REGISTER fV
	.even
_GS1559_WRITE_REGISTER::
	.dbline -1
	.dbline 239
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 240
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 242
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 244
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1531_WRITE _GS1531_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1531_WRITE::
	st -y,R20
	.dbline -1
	.dbline 252
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 255
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 257
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L44
L41:
	.dbline 257
	.dbline 258
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L45
X13:
	.dbline 259
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L46
L45:
	.dbline 261
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L46:
	.dbline 263
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 265
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 266
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 267
;  	 }
L42:
	.dbline 257
	inc R20
L44:
	.dbline 257
	cpi R20,16
	brlo L41
X14:
	.dbline 269
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L50
L47:
	.dbline 269
	.dbline 270
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L51
X15:
	.dbline 271
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L52
L51:
	.dbline 273
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L52:
	.dbline 275
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 277
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 278
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 279
;  	 }
L48:
	.dbline 269
	inc R20
L50:
	.dbline 269
	cpi R20,16
	brlo L47
X16:
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ _GS1531_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1531_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 283
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 286
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 288
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 290
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 292
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L57
L54:
	.dbline 292
	.dbline 293
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L58
X17:
	.dbline 294
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L59
L58:
	.dbline 296
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L59:
	.dbline 298
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 300
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 301
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 302
;  	 }
L55:
	.dbline 292
	inc R22
L57:
	.dbline 292
	cpi R22,16
	brlo L54
X18:
	.dbline 304
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L63
L60:
	.dbline 304
	.dbline 305
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 307
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 309
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	sbic 0x3,6
	rjmp L64
X19:
	.dbline 310
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L65
L64:
	.dbline 312
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L65:
	.dbline 314
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 316
;   
; 	 }
L61:
	.dbline 304
	inc R22
L63:
	.dbline 304
	cpi R22,16
	brlo L60
X20:
	.dbline 318
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L53:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ_REGISTER _GS1531_READ_REGISTER fV
	.even
_GS1531_READ_REGISTER::
	.dbline -1
	.dbline 323
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 324
;  GS1531_CS_LOW;
	cbi 0x5,5
	.dbline 326
;  
;  gs1531_video_standard = (GS1531_READ(4) & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R16,4
	ldi R17,0
	xcall _GS1531_READ
	ldi R18,10
	ldi R19,0
	clr R17
	andi R16,0
	andi R17,124
	xcall asr16
	sts _gs1531_video_standard+1,R17
	sts _gs1531_video_standard,R16
	.dbline 328
;  
;  GS1531_CS_HIGH;
	sbi 0x5,5
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\gennum.c
_dvb_asi::
	.blkb 1
	.dbsym e dvb_asi _dvb_asi c
_lock31::
	.blkb 1
	.dbsym e lock31 _lock31 c
_gs1559_locked::
	.blkb 1
	.dbsym e gs1559_locked _gs1559_locked c
_gs1559_interlace_progressive::
	.blkb 1
	.dbsym e gs1559_interlace_progressive _gs1559_interlace_progressive c
_gs1559_video_standard::
	.blkb 1
	.dbsym e gs1559_video_standard _gs1559_video_standard c
_gs1531_video_standard::
	.blkb 2
	.dbsym e gs1531_video_standard _gs1531_video_standard i
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_lock59::
	.blkb 1
	.dbsym e lock59 _lock59 c
_sd_hd::
	.blkb 1
	.dbsym e sd_hd _sd_hd c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
_rc_byp::
	.blkb 1
	.dbsym e rc_byp _rc_byp c
; }
; 
; #endif
;  
